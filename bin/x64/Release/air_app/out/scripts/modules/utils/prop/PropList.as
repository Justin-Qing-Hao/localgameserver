package modules.utils.prop
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   
   public class PropList
   {
      
      public static var data:Object = {};
      
      public static var dataIcon:Object = {};
      
      public function PropList()
      {
         super();
      }
      
      public static function getClone(param1:Object) : Bitmap
      {
         var _loc2_:BitmapData = null;
         var _loc4_:BitmapData = data[param1];
         var _loc3_:Bitmap = new Bitmap();
         if(_loc4_)
         {
            _loc3_.bitmapData = _loc4_;
         }
         else
         {
            _loc2_ = new BitmapData(50,50);
            _loc3_.bitmapData = _loc2_;
         }
         return _loc3_;
      }
      
      public static function getCloneIcon(param1:Object) : Bitmap
      {
         var _loc2_:BitmapData = null;
         var _loc4_:BitmapData = dataIcon[param1];
         var _loc3_:Bitmap = new Bitmap();
         if(_loc4_)
         {
            _loc3_.bitmapData = _loc4_.clone();
         }
         else
         {
            _loc2_ = new BitmapData(50,50);
            _loc3_.bitmapData = _loc2_;
         }
         return _loc3_;
      }
      
      public static function dispose() : void
      {
         var _loc2_:BitmapData = null;
         for(var _loc1_:String in data)
         {
            if(data[_loc1_] is BitmapData)
            {
               _loc2_ = data[_loc1_];
               if(_loc2_)
               {
                  _loc2_.dispose();
               }
               _loc2_ = null;
            }
            data[_loc1_] = null;
         }
         data = {};
         for(_loc1_ in dataIcon)
         {
            if(dataIcon[_loc1_] is BitmapData)
            {
               _loc2_ = dataIcon[_loc1_];
               if(_loc2_)
               {
                  _loc2_.dispose();
               }
               _loc2_ = null;
            }
            dataIcon[_loc1_] = null;
         }
         dataIcon = {};
      }
   }
}

