import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.avm2.instructions.AVM2Instruction;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.util.*;

// 先在 V486 单机主包上用 FFDec -replace 导入 Equ2RefineExpVo、ItemPart、ItemVo 和 PropVo。
// TipsManager 包含多个文件内类，FFDec 不能整体重编译。此处只更新 BackpackTips.render。
class SpiritTooltip {
    static AVM2Instruction op(int code, int... args) {
        return new AVM2Instruction(0, code, args);
    }

    public static void main(String[] args) throws Exception {
        SWF.initPlayer();
        SWF swf;
        try (var input = new FileInputStream(args[0])) {
            swf = new SWF(input, false);
        }
        int done = 0;
        for (var tag : swf.getAbcList()) {
            var abc = tag.getABC();
            var pool = abc.constants;
            for (var body : abc.bodies) {
                if (body.getCodeBytes().length < 2500) continue;
                var code = body.getCode().code;
                var names = new HashMap<String,Integer>();
                var first = new HashMap<String,Integer>();
                for (int i=0; i<code.size(); i++) {
                    var ins = code.get(i);
                    if (!Set.of(0x46,0x4f,0x60,0x66,0x61,0x5d).contains(ins.getBytes()[0] & 255)) continue;
                    String name = pool.getMultiname(ins.operands[0]).getName(null,abc,pool,null,true,true);
                    names.put(name,ins.operands[0]);
                    first.putIfAbsent(name,i);
                }
                if (!names.containsKey("tooltipGear") || !names.containsKey("appendSeal")) continue;
                if (names.containsKey("tooltipDescription")) throw new IllegalStateException("已应用灵玉提示");
                // 原有灵装提示已接入的客户端只需修改道具说明。
                if (!names.containsKey("refineLabel")) {
                    int jewel = first.get("inlayInfo"), level = first.get("refineName");
                    if (code.get(jewel-1).operands[0]!=27 || code.get(level-1).operands[0]!=16 ||
                        code.get(jewel).getBytes()[0]!=0x66 || code.get(level).getBytes()[0]!=0x66)
                        throw new IllegalStateException("BackpackTips 局部变量或访问顺序变化");

                    // 从后向前修改，保留普通宝石、封魂、重铸的布局与分支。
                    body.replaceInstruction(jewel,op(0x46,pool.getPublicQnameId("hasGemTooltip",true),0));
                    var orbs = List.of(op(0x62,27),op(0x60,names.get("setTextField")),op(0x62,55),op(0x62,12),
                        op(0x46,pool.getPublicQnameId("appendSpiritOrbs",true),3),op(0x73),op(0x63,12));
                    for (int i=orbs.size()-1; i>=0; i--) body.insertInstruction(jewel-1,orbs.get(i),false);
                    body.replaceInstruction(level,op(0x46,pool.getPublicQnameId("refineLabel",true),1));
                    body.insertInstruction(level-1,op(0x62,27),false);
                }

                // prop.propVo.describe 改为 prop.propVo.tooltipDescription(prop.data)。
                // 只替换最初的道具说明，后续经验草和经验药水仍使用原有模板。
                int desc = first.get("describe");
                if (code.get(desc).getBytes()[0]!=0x66 || code.get(desc-1).getBytes()[0]!=0x66 ||
                    code.get(desc-1).operands[0]!=names.get("propVo") ||
                    code.get(desc-2).getBytes()[0]!=0x60 || code.get(desc-2).operands[0]!=names.get("prop"))
                    throw new IllegalStateException("道具描述读取位置变化");
                body.replaceInstruction(desc,op(0x46,pool.getPublicQnameId("tooltipDescription",true),1));
                body.insertInstruction(desc,op(0x66,pool.getPublicQnameId("data",true)),false);
                body.insertInstruction(desc,op(0x60,names.get("prop")),false);
                body.markOffsets();
                body.setCode(body.getCode());
                ((Tag)tag).setModified(true);
                done++;
            }
        }
        if (done!=1) throw new IllegalStateException("期望唯一的背包提示，实际匹配 " + done);
        try (var out = new FileOutputStream(args[1])) {
            swf.saveTo(out);
        }
    }
}
