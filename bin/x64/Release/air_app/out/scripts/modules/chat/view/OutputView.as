package modules.chat.view
{
   import flash.events.MouseEvent;
   import models.proxys.RequestProxy;
   import modules.chat.utils.RTF.RichTextField;
   import modules.utils.CreateComponent;
   import modules.utils.MenuManager;
   import org.moon.ScrollBar;
   import org.moon.utils.Scale9Image;
   
   public class OutputView extends InputView
   {
      
      private var report:Object;
      
      private var scrollBar:ScrollBar;
      
      private var isClick:Boolean;
      
      public function OutputView()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      override protected function initialization() : void
      {
         _text = new RichTextField();
         _text.setSize(217,180);
         this.addChild(_text);
         _text.x = 20;
         _text.y = 2;
         _text.autoScroll = true;
         _text.html = true;
         _text.callBack = callBack;
         setTextFormat();
         createScroll();
         this.addEventListener("click",onClickMenu);
      }
      
      private function onClickMenu(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         if(isClick)
         {
            MenuManager.getIns().lookPersonMenu(this,["举报"]);
            MenuManager.getIns().backFunction = (function():*
            {
               var callBack:Function;
               return callBack = function(param1:Object):void
               {
                  var _loc2_:RequestProxy = new RequestProxy();
                  _loc2_.openModule("reportMessage",{
                     "type":2,
                     "data":report
                  });
               };
            })();
            isClick = false;
         }
      }
      
      private function callBack(param1:Object) : void
      {
         report = param1;
         isClick = true;
      }
      
      private function createScroll() : void
      {
         scrollBar = CreateComponent.createScroll(null,40,241,217,185,_text.textfield);
         scrollBar.y = 2;
         scrollBar.x = 248;
         this.addChild(scrollBar);
      }
      
      public function updateScrollBar() : void
      {
         scrollBar.updateBottom();
      }
      
      private function getScale9Image(param1:String) : Scale9Image
      {
         return new Scale9Image(getBitmap(param1));
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

