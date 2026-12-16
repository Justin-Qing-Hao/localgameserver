package modules.garden.view.item
{
   import flash.display.MovieClip;
   
   public class Fruit extends BasicGardenItem
   {
      
      private var items:Array = [];
      
      private var currItem:MovieClip;
      
      public function Fruit()
      {
         super();
      }
      
      public function setFruit(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         this.items = param1;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            if(_loc2_)
            {
               _loc2_.gotoAndStop("s1");
               _loc2_.addFrameScript(_loc2_.totalFrames - 1,onOver);
            }
            _loc3_++;
         }
         doData();
      }
      
      override public function setData(param1:Object) : void
      {
         super.setData(param1);
         doData();
      }
      
      protected function doData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = plantVo.fruiCount;
         while(_loc2_ < items.length)
         {
            items[_loc2_].visible = false;
            _loc2_++;
         }
         if(soilVo && items.length > 0)
         {
            if(soilVo.pickNum == 0)
            {
               items[0].gotoAndStop("s2");
            }
            _loc1_ = reapNumber;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               items[_loc2_].visible = false;
               _loc2_++;
            }
         }
      }
      
      protected function onOver() : void
      {
         currItem.stop();
      }
      
      protected function get reapNumber() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < soilVo.pickNum)
         {
            _loc1_++;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < soilVo.fertilizeNum)
         {
            _loc1_++;
            _loc2_++;
         }
         return _loc1_;
      }
      
      override public function playAction() : void
      {
         var _loc1_:int = reapNumber - 1;
         if(_loc1_ >= 0 && _loc1_ < items.length)
         {
            currItem = items[_loc1_];
            if(_loc1_ == 0)
            {
               currItem.gotoAndStop("s2");
            }
            currItem.play();
            currItem.visible = true;
            currItem.parent.setChildIndex(currItem,currItem.parent.numChildren - 1);
         }
      }
      
      override public function removeData() : void
      {
         super.removeData();
         items.length = 0;
      }
   }
}

