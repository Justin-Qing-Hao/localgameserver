import java.io.*;
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.tags.Tag;
import com.jpexs.decompiler.flash.abc.types.traits.TraitMethodGetterSetter;

// 单机资源缺少幸运洗练面板。仅让 showLuckBtn 返回，保留同脚本的文本组件和普通洗练。
class WashCompat {
    public static void main(String[] args) throws Exception {
        SWF.initPlayer();
        SWF swf;
        try (var in = new FileInputStream(args[0])) {
            swf = new SWF(in, false);
        }
        int changes = 0;
        for (var tag : swf.getAbcList()) {
            var abc = tag.getABC();
            int id = abc.findClassByName("modules.refineEquip.view.REWashView");
            if (id < 0) continue;
            for (var trait : abc.instance_info.get(id).instance_traits.traits) {
                if (!(trait instanceof TraitMethodGetterSetter method)) continue;
                if (!abc.constants.getString(trait.getName(abc).name_index).equals("showLuckBtn")) continue;
                abc.findBody(method.method_info).setCodeBytes(new byte[]{0x47});
                ((Tag)tag).setModified(true);
                changes++;
            }
        }
        if (changes != 1) throw new IOException("未找到唯一的幸运洗练按钮方法");
        try (var out = new FileOutputStream(args[1])) {
            swf.saveTo(out);
        }
        System.exit(0);
    }
}
