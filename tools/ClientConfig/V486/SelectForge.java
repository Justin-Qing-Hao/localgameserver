import java.io.*;
import java.util.*;
import java.nio.file.*;
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.tags.*;
import com.jpexs.decompiler.flash.abc.usages.simple.ABCCleaner;

// 按脚本保留原版玄铸台的公开类和同一脚本内的辅助类，避免替换单机入口和其他模块。
class SelectForge {
    private static SWF load(String path) throws IOException, InterruptedException {
        try (var in = new FileInputStream(path)) {
            return new SWF(in, false);
        }
    }

    public static void main(String[] args) throws Exception {
        SWF.initPlayer();
        var from = load(args[0]);
        var wanted = new TreeSet<>(Files.readAllLines(Path.of(args[1])));
        var dest = load(args[2]);
        for (var old : dest.getAbcList()) {
            if (old.getABC().findClassByName("modules.refineEquip.RefineEquipModule") >= 0)
                throw new IOException("目标已包含玄铸台");
        }
        int pos = dest.indexOfTag((Tag)dest.getAbcList().getLast());
        var list = from.getAbcList().stream().map(t -> t.getABC()).toList();
        for (var abc : list) {
            var keep = new HashSet<Integer>();
            for (var pack : abc.getScriptPacks(null, list)) {
                if (wanted.remove(pack.getClassPath().toString())) keep.add(pack.scriptIndex);
            }
            if (keep.isEmpty()) continue;
            for (int i = abc.script_info.size() - 1; i >= 0; i--)
                if (!keep.contains(i)) abc.script_info.remove(i);
            new ABCCleaner().clean(abc);
            var tag = new DoABC2Tag(dest);
            tag.name = "localForge";
            tag.flags = 1;
            tag.setABC(abc);
            tag.setModified(true);
            dest.addTag(pos++, tag);
        }
        if (!wanted.isEmpty()) throw new IOException("缺少脚本 " + wanted);
        try (var out = new FileOutputStream(args[3])) {
            dest.saveTo(out);
        }
        System.exit(0);
    }
}
