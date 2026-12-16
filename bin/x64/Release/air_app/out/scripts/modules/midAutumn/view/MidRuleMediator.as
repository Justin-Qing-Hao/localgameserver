package modules.midAutumn.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.midAutumn.model.MidAutumnProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MidRuleMediator extends EventMediator
   {
      
      private var viewer:MidRuleView = new MidRuleView();
      
      private var proxy:MidAutumnProxy;
      
      public function MidRuleMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MidAutumnProxy") as MidAutumnProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MID_RULE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_MID_RULE" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

