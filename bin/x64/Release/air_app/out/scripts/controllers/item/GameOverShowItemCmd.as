package controllers.item
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.utils.MaterialManager;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GameOverShowItemCmd extends ShowItemCmd
   {
      
      private var btn:SimpleButton;
      
      public function GameOverShowItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         this.createBtn();
         this.addPropEvent();
      }
      
      private function createBtn() : void
      {
         btn = MaterialManager.getIns().getSimpleButton("btn_return_map");
         this.addChild(btn);
         btn.x = 408;
         btn.y = bottomY - 40;
         btn.addEventListener("click",onClick);
      }
      
      private function addPropEvent() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(propMessage)
         {
            _loc1_ = int(propMessage.propBodys.length);
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               if(propMessage.propBodys[_loc2_].prop)
               {
                  propMessage.propBodys[_loc2_].addEvent();
                  propMessage.propBodys[_loc2_].newAddEventListener("mouseOver",onMousePropHandler);
               }
               _loc2_++;
            }
         }
      }
      
      protected function removePropBodyAll() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         if(propMessage)
         {
            _loc2_ = int(propMessage.propBodys.length);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc1_ = propMessage.propBodys[_loc3_];
               _loc1_.removeEvent();
               _loc1_.newRemoveEventListener("mouseOver",onMousePropHandler);
               _loc3_++;
            }
            propMessage.removePropAll();
         }
      }
      
      protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_);
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         btn.removeEventListener("click",onClick);
         this.removeChild(btn);
         btn = null;
         this.removePropBodyAll();
         TipsManager.getIns().removeTips();
         this.remove();
      }
      
      override protected function createTimeEvent() : void
      {
      }
   }
}

