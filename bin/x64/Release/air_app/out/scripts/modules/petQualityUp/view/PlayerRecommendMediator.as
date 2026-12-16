package modules.petQualityUp.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petQualityUp.controller.SelectPetCmd;
   import modules.petQualityUp.model.PetQualityUpProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PlayerRecommendMediator extends EventMediator
   {
      
      private var viewer:PlayerRecommendView = new PlayerRecommendView();
      
      private var proxy:PetQualityUpProxy;
      
      public function PlayerRecommendMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetQualityUpProxy") as PetQualityUpProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:SimpleButton = null;
         if(param1 == "btn_change")
         {
            proxy.getRecommend({"key":SelectPetCmd.playerRecommendId});
         }
         else if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btn_find")
         {
            _loc2_ = viewer.getBtn(param1);
            viewer.buttonChangeGrayTime(_loc2_);
            proxy.getFindFrend({"rid":viewer.txtInput.value});
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("CMD_SELECT_PET",param1.data,"FROM_PLAYER");
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PLAYER_RECOMMEND","UPDATE_FIND_PET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PLAYER_RECOMMEND":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_FIND_PET":
               viewer.setData(param1.getBody());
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

