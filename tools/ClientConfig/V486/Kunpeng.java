import java.io.*;
import java.nio.file.*;
import java.util.*;
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.tags.Tag;
import com.jpexs.decompiler.flash.abc.avm2.instructions.AVM2Instruction;
import com.jpexs.decompiler.flash.abc.avm2.parser.script.ActionScript3Parser;
import com.jpexs.decompiler.flash.abc.types.traits.*;

// 参数为原 game.swf、E970221.as、输出 game.swf。保留 GameObject 其余方法的原始字节码。
class Kunpeng {
    private static AVM2Instruction op(int code, int... args) {
        return new AVM2Instruction(0, code, args);
    }

    public static void main(String[] args) throws Exception {
        SWF.initPlayer();
        SWF swf;
        try (var in = new FileInputStream(args[0])) {
            swf = new SWF(in, false);
        }
        int changed = 0;
        for (var tag : swf.getAbcList()) {
            var abc = tag.getABC();
            if (abc.findClassByName("viewers.entitys.enemys.E970221") >= 0)
                throw new IOException("客户端已经包含鲲鹏");
            int id = abc.findClassByName("com.wdcgame.engine.display.GameObject");
            if (id < 0) continue;
            var cp = abc.constants;
            var traits = abc.instance_info.get(id).instance_traits.traits;
            var slot = new TraitSlotConst();
            slot.kindType = Trait.TRAIT_SLOT;
            slot.name_index = cp.getPublicQnameId("lockPosition", true);
            slot.type_index = cp.getPublicQnameId("Boolean", true);
            var needed = new HashSet<>(List.of("Position", "setPosition", "setPositionXY"));
            for (var trait : traits) {
                String name = cp.getString(trait.getName(abc).name_index);
                if (name.equals("lockPosition")) throw new IOException("位置锁已存在");
                if (!(trait instanceof TraitMethodGetterSetter method)) continue;
                if (name.equals("Position") && trait.kindType != Trait.TRAIT_SETTER) continue;
                if (!needed.remove(name)) continue;
                var body = abc.findBody(method.method_info);
                // 方法入口处如果 this.lockPosition 为真则直接返回，iffalse 跳过 returnvoid。
                var guard = List.of(op(0xd0), op(0x66, slot.name_index), op(0x12, 1), op(0x47));
                for (int i = guard.size() - 1; i >= 0; i--)
                    body.insertInstruction(0, guard.get(i), false);
                body.markOffsets();
                body.setCode(body.getCode());
            }
            if (!needed.isEmpty()) throw new IOException("缺少位置更新方法 " + needed);
            traits.add(slot);
            ((Tag)tag).setModified(true);
            changed++;
        }
        if (changed != 1) throw new IOException("未找到唯一的 GameObject");
        var last = swf.getAbcList().getLast();
        var abc = last.getABC();
        var index = swf.getAbcIndex();
        index.selectAbc(abc);
        ActionScript3Parser.compile(Files.readString(Path.of(args[1])), abc, index,
            "E970221.as", abc.script_info.size(), abc.class_info.size(), false, swf.getDocumentClass());
        ((Tag)last).setModified(true);
        try (var out = new FileOutputStream(args[2])) {
            swf.saveTo(out);
        }
        System.exit(0);
    }
}
