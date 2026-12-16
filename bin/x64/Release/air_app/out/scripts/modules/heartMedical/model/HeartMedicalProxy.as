package modules.heartMedical.model
{
   import com.ywxgame.models.manager.HeartMedicalManager;
   import controllers.ClickRoleHead;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.UserVO;
   import modules.utils.CreateComponent;
   
   public class HeartMedicalProxy extends RequestProxy
   {
      
      public static const NAME:String = "HeartMedicalProxy";
      
      public function HeartMedicalProxy(param1:String = null, param2:Object = null)
      {
         super("HeartMedicalProxy",param2);
      }
      
      public function heartUpgrade(param1:Object) : void
      {
         sendMessage("scene.characterHandler.heartUpgrade",backHeartUpgrade,param1);
         facade.sendNotification(Const.NEXT_GUIDE);
      }
      
      private function backHeartUpgrade(param1:Object) : void
      {
         backFun(param1,1);
      }
      
      public function useMedical(param1:Object) : void
      {
         var _loc2_:int = int(param1.medicalId);
         fastBuyAndUse(_loc2_,"scene.characterHandler.useMedical",backUseMedical,param1);
      }
      
      private function backUseMedical(param1:Object) : void
      {
         backFun(param1,2);
      }
      
      private function backFun(param1:Object, param2:int) : void
      {
         if(param1 == null || !param1.hasOwnProperty("index"))
         {
            CreateComponent.createAutoWarnBar("心法结果缺少角色信息，请重新进入存档");
            return;
         }
         var targetIndex:int = int(param1.index);
         if(targetIndex != 0 && targetIndex != 1)
         {
            return;
         }
         var target:UserVO = targetIndex == 0 ? UserModelManager.getIns().playerUserVo1 : UserModelManager.getIns().playerUserVo2;
         if(target == null)
         {
            return;
         }
         var manager:HeartMedicalManager = HeartMedicalManager.getIns();
         var restoreIndex:int = ClickRoleHead.index;
         var previousData:Object = manager.data;
         manager.setType(restoreIndex,1);
         var restoreType:int = manager.data === previousData ? 1 : 2;
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         if(param1.give && param1.give.length > 0 && param1.give[0])
         {
            target.addBasicValue(param1.give[0]);
         }
         if(param1.heart != null)
         {
            manager.setType(targetIndex,1);
            var data:Object = manager.data;
            for(var key:String in data)
            {
               delete data[key];
            }
            for(key in param1.heart)
            {
               data[key] = int(param1.heart[key]);
            }
         }
         else if(param2 == 1 && param1.hasOwnProperty("level"))
         {
            manager.setType(targetIndex,1);
            manager.data[param1.heartId] = int(param1.level);
         }
         if(param1.medical != null)
         {
            manager.setType(targetIndex,2);
            data = manager.data;
            for(key in data)
            {
               delete data[key];
            }
            for(key in param1.medical)
            {
               data[key] = int(param1.medical[key]);
            }
         }
         manager.setType(targetIndex,param2);
         if(param2 == 1)
         {
            CreateComponent.createAutoWarnBar(manager.getHeartUpgradeTips(param1.heartId));
         }
         else
         {
            CreateComponent.createAutoWarnBar("服用成功");
         }
         manager.setType(restoreIndex,restoreType);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function check() : void
      {
         facade.sendNotification("OPEN_HEART_MEDIATOR");
      }
      
      private function backCheck(param1:Object) : void
      {
         trace(param1);
      }
   }
}

