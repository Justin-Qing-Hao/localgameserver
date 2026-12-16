package modules.utils.prop
{
   import flash.display.Bitmap;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   
   public class TipsGemStone extends BasicView
   {
      
      private var prop:Prop;
      
      public function TipsGemStone(param1:int = 0)
      {
         var _loc2_:Prop = null;
         super();
         var _loc3_:Bitmap = MaterialManager.getIns().getBitmap("tips_stone_bg");
         this.addChild(_loc3_);
         if(param1 > 0)
         {
            _loc2_ = new Prop(param1);
            _loc2_.isCenter = false;
            _loc2_.isSmoothing = true;
            _loc2_.scaleX = _loc2_.scaleY = 0.4;
            _loc2_.x = _loc2_.y = 1;
            _loc2_.getIcon().smoothing = true;
            this.addChild(_loc2_);
         }
      }
   }
}

