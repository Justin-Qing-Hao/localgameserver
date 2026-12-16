package modules.wing.view
{
   import com.ywxgame.models.manager.WingManager;
   import flash.display.Sprite;
   import models.GameData;
   import models.vo.players.ItemVo;
   import modules.EventMediator;
   import modules.utils.Unify;
   import modules.wing.model.WingProxy;
   import modules.wing.utils.WingConst;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WingSkillMediator extends EventMediator
   {
      
      private var viewer:WingSkillView = new WingSkillView();
      
      private var proxy:WingProxy;
      
      public function WingSkillMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WingProxy") as WingProxy;
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("change",onChange);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:ItemVo = WingManager.getIns().currWingItemVo;
         if(!_loc2_)
         {
            Unify.alert(82);
            return;
         }
         if(_loc2_.pos > 0)
         {
            if(GameData.playerPos == "battle")
            {
               return proxy.alert(930);
            }
         }
         proxy.willSkill({"wingId":param1.data});
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         proxy.setWillSkillWar(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WING_SKILL","CLOSE_VIEW","UPDATE_SELECT_WING","UPDATE_SKILL",WingConst.UPDATE_SKILL_UP_DOWN];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_WING_SKILL":
               container.addChild(viewer);
               break;
            case "UPDATE_SELECT_WING":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_SKILL":
               viewer.update();
               break;
            case WingConst.UPDATE_SKILL_UP_DOWN:
               viewer.updateBtnSkill();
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

