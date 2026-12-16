package modules.petWorldCup.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petWorldCup.model.PetWorldCupProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PwcLayoutMediator extends EventMediator
   {
      
      protected var viewer:PwcLayoutView = new PwcLayoutView();
      
      protected var proxy:PetWorldCupProxy;
      
      public function PwcLayoutMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetWorldCupProxy") as PetWorldCupProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(viewer.isDo && param1 != "btn_close")
         {
            viewer.isDo = false;
            if(viewer.param.length != 3)
            {
               viewer.alert(0,"必须上阵3只");
               return;
            }
            proxy.saveTeam({"pets":viewer.param});
         }
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_LAYOUT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_LAYOUT" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         viewer.removeFromParent(true);
      }
   }
}

