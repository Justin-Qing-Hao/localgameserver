package modules.utils
{
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import org.moon.TextManager;
   import org.moon.utils.Scale9Image;
   
   public class TipView extends BasicView
   {
      
      protected var background:Scale9Image;
      
      protected var items:Array = [];
      
      public function TipView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         background = MaterialManager.getIns().getScale9Image("tips_background");
         background.scale9Grid = new Rectangle(45,30,1,1);
         this.addChild(background);
      }
      
      public function addDataItem(param1:Object) : void
      {
         var _loc3_:IconLoad = null;
         var _loc6_:TextField = TextManager.createTextField(0,0,100,20,"left",15);
         _loc6_.multiline = true;
         _loc6_.text = param1.str;
         var _loc2_:int = 15;
         var _loc7_:Number = Number(param1.x || 0);
         var _loc5_:Number = 0;
         if(items.length > 0)
         {
            _loc5_ = (items[items.length - 1].height + 10) * items.length;
         }
         _loc6_.x = _loc2_ + _loc7_;
         _loc6_.y = _loc2_ + _loc5_;
         this.addChild(_loc6_);
         items.push(_loc6_);
         if(param1.hasOwnProperty("url"))
         {
            _loc3_ = new IconLoad();
            _loc3_.load(param1.url);
            _loc3_.x = _loc2_;
            _loc3_.y = _loc6_.y;
            this.addChild(_loc3_);
         }
         var _loc4_:Number = _loc6_.x + _loc6_.width + _loc2_;
         background.width = _loc4_ > background.width ? _loc4_ : background.width;
         background.height = _loc6_.y + _loc6_.height + _loc2_;
      }
      
      public function setBgSize(param1:Number, param2:Number) : void
      {
         background.width = param1;
         background.height = param2;
      }
   }
}

