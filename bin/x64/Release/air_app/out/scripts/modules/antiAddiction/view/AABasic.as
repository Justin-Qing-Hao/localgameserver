package modules.antiAddiction.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.basic.BasicView;
   
   public class AABasic extends BasicView
   {
      
      protected var btns:Vector.<SimpleButton>;
      
      public function AABasic()
      {
         this.moduleName = "antiAddiction";
         super();
      }
      
      public function initView(param1:String) : void
      {
         this.mainPanel = this.addMovieClip(param1);
         this.initButton();
      }
      
      protected function initButton() : void
      {
         btns = this.simpleteButtons;
         for each(var _loc1_:SimpleButton in btns)
         {
            this.addBtnEventByName(_loc1_.name);
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         this.newDispatchEvent("event-click",_loc2_.name);
      }
      
      public function update() : void
      {
      }
      
      public function setChange() : void
      {
      }
      
      public function get param() : Object
      {
         return {};
      }
      
      override public function dispose() : void
      {
         for each(var _loc1_:SimpleButton in btns)
         {
            this.removeBtnEventByName(_loc1_.name);
         }
         super.dispose();
      }
   }
}

