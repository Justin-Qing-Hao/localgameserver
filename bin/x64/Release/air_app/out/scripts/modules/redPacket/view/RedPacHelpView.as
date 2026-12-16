package modules.redPacket.view
{
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.utils.Scale9Image;
   
   public class RedPacHelpView extends BasicView
   {
      
      private var background:Scale9Image;
      
      private var txts:Array = [];
      
      public function RedPacHelpView(param1:String = "redPacket")
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         if(background == null)
         {
            background = this.getScale9Image("tipView");
            this.createTitleText(20,11,74,"获得的物品",0,"center",14);
            this.createTitleText(140,11,74,"概率",0,"center",14);
            this.addChildAt(background,0);
         }
      }
      
      public function getScale9Image(param1:String) : Scale9Image
      {
         var _loc3_:MovieClip = getMovieClip(param1);
         var _loc2_:BitmapData = new BitmapData(_loc3_.width,_loc3_.height,true,0);
         _loc2_.draw(_loc3_);
         return new Scale9Image(_loc2_.clone());
      }
      
      public function setTips(param1:int) : void
      {
         setStr(Unify.tip(param1));
      }
      
      public function setStr(param1:String) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:TextField = null;
         var _loc3_:TextField = null;
         this.render();
         _loc6_ = 0;
         while(_loc6_ < txts.length)
         {
            this.removeChild(txts[_loc6_]);
            _loc6_++;
         }
         txts.length = 0;
         var _loc5_:Array = param1.split("\n");
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc4_ = String(_loc5_[_loc6_]).split(" ");
            _loc2_ = this.createTitleText(15,34 + _loc6_ * 22,130,_loc4_[0],0,"left",14,13185802);
            _loc3_ = this.createTitleText(160,34 + _loc6_ * 22,130,_loc4_[1],0,"left",14,13185802);
            txts.push(_loc2_);
            txts.push(_loc3_);
            _loc6_++;
         }
         background.height = 100;
         if(_loc2_.y + 30 > background.height)
         {
            background.height = _loc2_.y + 30;
         }
         background.width = 220;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

