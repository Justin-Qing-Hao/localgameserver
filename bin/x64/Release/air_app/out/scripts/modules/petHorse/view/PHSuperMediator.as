package modules.petHorse.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petHorse.model.PetHorseProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PHSuperMediator extends EventMediator
   {
      
      private var viewer:PHSuperView = new PHSuperView();
      
      private var data:Object;
      
      protected var proxy:PetHorseProxy;
      
      public function PHSuperMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(viewer.tipStr == "")
         {
            viewer.removeFromParent();
            proxy.evolve(data);
         }
         else
         {
            viewer.alert(0,viewer.tipStr);
         }
      }
      
      override public function onRegister() : void
      {
         proxy = facade.retrieveProxy("PetHorseProxy") as PetHorseProxy;
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PH_SUPER_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_PH_SUPER_MEDIATOR" === _loc2_)
         {
            data = param1.getBody();
            container.addChild(viewer);
            viewer.setData(data);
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

