package
{
   import flash.display.Sprite;
   import flash.utils.ByteArray;
   import flash.utils.getDefinitionByName;

   // 独立 AIR 构建工具。应用目录的 old.swf / new.swf 为两个版本的 cg1 资源。
   // 输出放在应用存储目录。保持单机版的主城、活动、商城和未变更表的压缩数据。
   public class zmair extends Sprite
   {
      private var files:Object = getDefinitionByName("flash.filesystem.File");
      private var streamClass:Class = getDefinitionByName("flash.filesystem.FileStream") as Class;
      private var tables:Object = {};
      private var copied:Array = ["Monster","Skill","Drop","DropSvr","TaskType","Compose","Equipment",
         "Equ2Refine","Equ2RefineExp","SpiritOrbAtt","PropWarning","MAi"];
      private var selected:Object = {
         "Common":[1],
         "Dungeon":[80,81,1096,1097],
         "Reward":[10081],
         "Prop":[101213001,101214001,101215001,101057001,101057002],
         "EntranceEffect":[300003001,300004001],
         "WardRobe":[300003001,300004001],
         "Resource":[22093,22094,300003001,300004001],
         "Tips":[1295,1296,1297,1298,1299,1300,1301,1302,1303]
      };

      private function load(name:String) : ByteArray
      {
         var file:Object = new streamClass();
         var bytes:ByteArray = new ByteArray();
         file.open(files.applicationDirectory.resolvePath(name),"read");
         file.readBytes(bytes);
         file.close();
         return bytes;
      }

      private function decode(block:ByteArray) : Object
      {
         var copy:ByteArray = new ByteArray();
         copy.writeBytes(block);
         copy.inflate();
         return copy.readObject();
      }

      private function merge(current:Object, next:Object, ids:Array) : ByteArray
      {
         if(current.ver != 2 || next.ver != 2) throw new Error("需要 AMF3 表");
         var oldBytes:ByteArray = current.data;
         oldBytes.uncompress("lzma");
         var rows:Object = oldBytes.readObject();
         var newBytes:ByteArray = next.data;
         newBytes.uncompress("lzma");
         var updates:Object = newBytes.readObject();
         for each(var id:int in ids)
         {
            if(!updates[id]) throw new Error("缺少 "+current.prefixName+" "+id);
            // 等级上限跟随新版本，其余单机参数保留原值。
            if(current.prefixName == "Common")
            {
               if(!rows[id] || !(updates[id].levelMax > 0)) throw new Error("缺少等级上限");
               rows[id].levelMax = updates[id].levelMax;
            }
            else rows[id] = updates[id];
         }
         oldBytes.clear();
         oldBytes.writeObject(rows);
         oldBytes.compress("lzma");
         var result:ByteArray = new ByteArray();
         result.writeObject(current);
         result.deflate();
         return result;
      }

      private function build() : void
      {
         var source:ByteArray = load("new.swf");
         var header:Object = source.readObject();
         var i:int;
         var key:String;
         var block:ByteArray;
         for(i = 0; i < header.fn; ++i)
         {
            block = source.readObject();
            key = decode(block).prefixName;
            if(copied.indexOf(key) >= 0 || selected[key]) tables[key] = block;
         }
         var previous:ByteArray = load("old.swf");
         var output:ByteArray = new ByteArray();
         header = previous.readObject();
         output.writeObject(header);
         var count:int = 0;
         for(i = 0; i < header.fn; ++i)
         {
            block = previous.readObject();
            var row:Object = decode(block);
            key = row.prefixName;
            if(tables[key])
            {
               block = selected[key] ? merge(row,decode(tables[key]),selected[key]) : tables[key];
               ++count;
            }
            output.writeObject(block);
         }
         var expected:int = copied.length;
         for(key in selected) ++expected;
         if(count != expected) throw new Error("合并表数量异常 "+count);
         var file:Object = new streamClass();
         file.open(files.applicationStorageDirectory.resolvePath("cg1_20261221_1_local.swf"),"write");
         file.writeBytes(output);
         file.close();
      }

      public function zmair()
      {
         super();
         var result:String = "PASS";
         try { build(); } catch(error:Error) { result = error.toString(); }
         var file:Object = new streamClass();
         file.open(files.applicationStorageDirectory.resolvePath("result.txt"),"write");
         file.writeUTFBytes(result);
         file.close();
         var app:Object = getDefinitionByName("flash.desktop.NativeApplication");
         app.nativeApplication.exit();
      }
   }
}
