package modules.abc
{
   import com.peachpit.aas3wdp.iterators.ArrayIterator;
   import com.peachpit.aas3wdp.iterators.IIterator;
   
   public class AttrManager
   {
      
      public static const hpMax:String = "hpMax";
      
      public static const mpMax:String = "mpMax";
      
      public static const atk:String = "atk";
      
      public static const phyDef:String = "phyDef";
      
      public static const magRes:String = "magRes";
      
      public static const reduceMagDef:String = "reduceMagDef";
      
      public static const hit:String = "hit";
      
      public static const dodge:String = "dodge";
      
      public static const critical:String = "critical";
      
      public static const toughness:String = "toughness";
      
      public static const lucky:String = "lucky";
      
      public static const guardian:String = "guardian";
      
      public static const reHP:String = "reHP";
      
      public static const reMP:String = "reMP";
      
      public static const soar:String = "soar";
      
      public static const sprint:String = "sprint";
      
      public static const xMove:String = "xMove";
      
      public static const fatigueMax:String = "fatigueMax";
      
      public static const reFatigue:String = "reFatigue";
      
      public static const lightResist:String = "lightResist";
      
      public static const darkResist:String = "darkResist";
      
      public static const waterResist:String = "waterResist";
      
      public static const fireResist:String = "fireResist";
      
      public static const woodResist:String = "woodResist";
      
      public static const soilResist:String = "soilResist";
      
      public static const windResist:String = "windResist";
      
      public static const rayResist:String = "rayResist";
      
      private static var _iterator:IIterator;
      
      public function AttrManager()
      {
         super();
      }
      
      public static function init() : void
      {
         var _loc1_:Array = ["hpMax","mpMax","atk","phyDef","magRes","reduceMagDef","hit","dodge","critical","toughness","lucky","guardian","reHP","reMP","soar","sprint","xMove","fatigueMax","reFatigue","lightResist","darkResist","waterResist","fireResist","woodResist","soilResist","windResist","rayResist"];
         _iterator = new ArrayIterator(_loc1_);
      }
      
      public static function attributeToName(param1:String) : String
      {
         if(param1 == "hpMax")
         {
            return "生命";
         }
         if(param1 == "mpMax")
         {
            return "魔法";
         }
         if(param1 == "atk")
         {
            return "攻击";
         }
         if(param1 == "phyDef")
         {
            return "防御";
         }
         if(param1 == "magRes")
         {
            return "魔抗";
         }
         if(param1 == "reduceMagDef")
         {
            return "破魔";
         }
         if(param1 == "hit")
         {
            return "命中";
         }
         if(param1 == "dodge")
         {
            return "闪避";
         }
         if(param1 == "critical")
         {
            return "暴击";
         }
         if(param1 == "toughness")
         {
            return "韧性";
         }
         if(param1 == "lucky")
         {
            return "幸运";
         }
         if(param1 == "guardian")
         {
            return "守护";
         }
         if(param1 == "reHP")
         {
            return "回血";
         }
         if(param1 == "reMP")
         {
            return "回魔";
         }
         if(param1 == "soar")
         {
            return "腾空";
         }
         if(param1 == "sprint")
         {
            return "疾行";
         }
         if(param1 == "xMove")
         {
            return "速度";
         }
         if(param1 == "fatigueMax")
         {
            return "疲劳";
         }
         if(param1 == "reFatigue")
         {
            return "恢复";
         }
         if(param1 == "lightResist")
         {
            return "光抗";
         }
         if(param1 == "darkResist")
         {
            return "暗抗";
         }
         if(param1 == "waterResist")
         {
            return "水抗";
         }
         if(param1 == "fireResist")
         {
            return "火抗";
         }
         if(param1 == "woodResist")
         {
            return "木抗";
         }
         if(param1 == "soilResist")
         {
            return "土抗";
         }
         if(param1 == "windResist")
         {
            return "风抗";
         }
         if(param1 == "rayResist")
         {
            return "雷抗";
         }
         return "";
      }
      
      public static function get iterator() : IIterator
      {
         if(_iterator == null)
         {
            init();
         }
         return _iterator;
      }
      
      public static function isResist(param1:String) : Boolean
      {
         if(param1 == "fatigueMax")
         {
            return true;
         }
         if(param1 == "reFatigue")
         {
            return true;
         }
         if(param1 == "lightResist")
         {
            return true;
         }
         if(param1 == "darkResist")
         {
            return true;
         }
         if(param1 == "waterResist")
         {
            return true;
         }
         if(param1 == "fireResist")
         {
            return true;
         }
         if(param1 == "woodResist")
         {
            return true;
         }
         if(param1 == "soilResist")
         {
            return true;
         }
         if(param1 == "windResist")
         {
            return true;
         }
         if(param1 == "rayResist")
         {
            return true;
         }
         return false;
      }
   }
}

