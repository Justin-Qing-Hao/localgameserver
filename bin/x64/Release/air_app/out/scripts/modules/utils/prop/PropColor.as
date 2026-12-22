package modules.utils.prop
{
   import com.ywxgame.utils.ColorConst;
   import models.vo.module.ItemVoManager;
   import models.vo.module.QualityColorVo;
   
   public class PropColor
   {
      
      public static const WHITE:uint = 16777215;
      
      public static const GREEN:uint = 65280;
      
      public static const BLUE:uint = 1991679;
      
      public static const PURPLE:uint = 12320978;
      
      public static const YELLOW:uint = 16187136;
      
      public static const RED:uint = 15335424;
      
      public static const ORANGE:uint = 16741120;
      
      public static const PINK:uint = 15944573;
      
      public static const BLACK:uint = 6579300;
      
      public static const BLACK_RED:uint = 9830412;
      
      public static const GREEN_BLUE:uint = 3404785;

      public static const COLORS:Array = new Array(16777215,65280,1991679,12320978,16187136,15335424,16741120,15944573,6579300,9830412,3404785);

      public static const TYPES:Array = new Array("普通","优秀","精良","史诗","传说","神器","上古","圣器","邪灵","深渊","玄天");

      public function PropColor()
      {
         super();
      }
      
      public static function getColorType(param1:int) : Object
      {
         var _loc2_:Object = null;
         if(param1 >= 0 && param1 < COLORS.length)
         {
            _loc2_ = {
               "color":COLORS[param1],
               "text":TYPES[param1]
            };
         }
         else
         {
            _loc2_ = {
               "color":0,
               "type":"null"
            };
         }
         return _loc2_;
      }
      
      public static function getColorByValue(param1:String, param2:Number) : String
      {
         var _loc3_:int = getColorByQuality(param1,param2);
         return ColorConst.string(COLORS[_loc3_]);
      }
      
      public static function getColorByQuality(param1:String, param2:Number) : int
      {
         var _loc3_:int = 0;
         var _loc4_:QualityColorVo = ItemVoManager.getIns().getConfigVoById(param1,"QualityColor") as QualityColorVo;
         if(param2 >= 0 && param2 < _loc4_.v1)
         {
            _loc3_ = 0;
         }
         else if(param2 >= _loc4_.v1 && param2 < _loc4_.v2)
         {
            _loc3_ = 1;
         }
         else if(param2 >= _loc4_.v2 && param2 < _loc4_.v3)
         {
            _loc3_ = 2;
         }
         else if(param2 >= _loc4_.v3 && param2 < _loc4_.v4)
         {
            _loc3_ = 3;
         }
         else if(param2 >= _loc4_.v4 && param2 < _loc4_.v5)
         {
            _loc3_ = 4;
         }
         else if(param2 >= _loc4_.v5 && param2 < _loc4_.v6)
         {
            _loc3_ = 5;
         }
         else
         {
            _loc3_ = 6;
         }
         return _loc3_;
      }
   }
}

