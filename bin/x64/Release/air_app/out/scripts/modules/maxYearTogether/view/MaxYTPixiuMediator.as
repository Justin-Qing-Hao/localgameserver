package modules.maxYearTogether.view
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.display.Sprite;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import modules.EventMediator;
   import modules.maxYearTogether.model.MaxYTProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MaxYTPixiuMediator extends EventMediator
   {
      
      private static var _levelId:int;
      
      private var viewer:MaxYTPixiuView = new MaxYTPixiuView();
      
      private var proxy:MaxYTProxy;
      
      private var data:Object;
      
      public function MaxYTPixiuMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MaxYTProxy") as MaxYTProxy;
         viewer.newAddEventListener("event-click",goFightHandler);
         EventManager.on("evt_buyComplete",evt_buyComplete);
      }
      
      public static function gotoBattle(param1:int) : void
      {
         _levelId = param1;
         ModelManager.getCanIn(param1,onGetCanIn);
      }
      
      private static function onGetCanIn(param1:Object) : void
      {
         if(param1.code == 200)
         {
            CommandModelManager.goToBattle(_levelId,1,false,1,{"message":{"playerInfos":[param1.petInfo]}});
         }
      }
      
      protected function goFightHandler(param1:MoonEvent) : void
      {
         this.data = param1.data;
         if(JudgmentManager.getIns().hasEmptyBagNumByLevelId(data.id))
         {
            toEnter();
         }
      }
      
      private function toEnter() : void
      {
         if(FightPowerManager.getIns().checkFightPowerById(data.id))
         {
            if(data.remain > 0)
            {
               gotoBattle(data.id);
            }
            else
            {
               facade.sendNotification("CMD_AGAIN_FIGHT",data.id,"fromGMRePlay");
            }
         }
      }
      
      private function evt_buyComplete(param1:Object) : void
      {
         var _loc2_:LevelConfigVO = param1.levelCfg;
         EventManager.off("evt_buyComplete",evt_buyComplete);
         if(_loc2_.id == data.id)
         {
            gotoBattle(_loc2_.id);
         }
      }
      
      private function test() : void
      {
         data.id = 998;
         var _loc1_:Object = {
            "code":200,
            "petInfo":{
               "type":1,
               "roost":2,
               "switchAble":1,
               "capacity":8,
               "character":6,
               "hpMax":89079,
               "showFace":1,
               "fightPower":126267,
               "critical":0,
               "userName":"没吃早餐",
               "reHP":153,
               "quality":3,
               "atk":3283,
               "hpQualification":1056,
               "phyDef":616,
               "part":"pet",
               "level":143,
               "hit":0,
               "physicalProgress":{
                  "exp":0,
                  "level":3
               },
               "petEXP":17569531,
               "reHpQualification":1010,
               "entityId":"pjVvNayrsO13415",
               "boneProgress":{
                  "exp":0,
                  "level":3
               },
               "facadeId":239010141,
               "dodge":0,
               "capacityProgress":{
                  "exp":0,
                  "level":3
               },
               "sex":1,
               "skill":{
                  "horse":{
                     "5114120":1,
                     "5114320":1,
                     "5114220":1
                  },
                  "passivity":{
                     "8201510":1,
                     "8200210":1,
                     "8200610":1,
                     "8200310":1,
                     "8200110":1
                  },
                  "pet":{
                     "4114320":1,
                     "4114130":1,
                     "4114230":1
                  }
               },
               "lucky":0,
               "guardian":0,
               "defQualification":1098,
               "equipments":{},
               "toughness":117,
               "physical":5,
               "atkQualification":1170,
               "id":171532301,
               "name":"苍穹蒲牢",
               "bone":5,
               "facades":{"239010141":{"createTime":1715668811367}},
               "nickName":"",
               "aoyiSkill":{
                  "pet":{"4114410":1},
                  "horse":{"5114410":1}
               }
            }
         };
         MaxYTPixiuMediator.onGetCanIn(_loc1_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PIXIU","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_PIXIU":
               container.addChild(viewer);
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
         EventManager.off("evt_buyComplete",evt_buyComplete);
      }
   }
}

