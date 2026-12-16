package viewers.component
{
   import com.wdcgame.engine.display.Image;
   import com.wdcgame.engine.textures.Texture;
   import models.managers.ModelManager;
   import models.managers.NumberManager;
   
   public class NewRealBaoJiNumber extends NewBleedNumber
   {
      
      private var _bj:Image;
      
      public function NewRealBaoJiNumber()
      {
         super();
         var _loc1_:Vector.<Texture> = ModelManager.getMission2Textures("real_baoji");
         _bj = new Image(_loc1_[0]);
         addChild(_bj);
      }
      
      override protected function initAsset(param1:String) : void
      {
         param1 = "real_baojiNumber";
         super.initAsset(param1);
      }
      
      override protected function rePos(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Image = null;
         param1 += _bj.width;
         param1 /= 2;
         _bj.x = -(param1 + _bj.width);
         _loc3_ = 0;
         while(_loc3_ < _items.length)
         {
            _loc2_ = _items[_loc3_];
            _loc2_.x -= param1;
            _loc3_++;
         }
      }
      
      override protected function put() : void
      {
         NumberManager.getIns().putRealBaoJINumber(this);
      }
   }
}

