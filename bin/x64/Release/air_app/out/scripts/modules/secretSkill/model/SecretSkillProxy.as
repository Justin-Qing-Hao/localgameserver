package modules.secretSkill.model
{
   import controllers.ClickRoleHead;
   import models.proxys.RequestProxy;
   
   public class SecretSkillProxy extends RequestProxy
   {
      
      public static const NAME:String = "SecretSkillProxy";
      
      private var skillId:int = 0;
      
      public function SecretSkillProxy(param1:String = null, param2:Object = null)
      {
         super("SecretSkillProxy",param2);
      }
      
      public function upgrade(param1:Object) : void
      {
         skillId = param1.secretId;
         sendMessage("scene.skillHandler.upgradeSecretSkill",callUpgrade,param1);
      }
      
      public function callUpgrade(param1:Object) : void
      {
         var _loc3_:Object = null;
         for(var _loc2_:String in param1.secretSkill)
         {
            _loc3_ = param1.secretSkill[_loc2_];
            if(_loc3_[skillId])
            {
               if(_loc3_[skillId].level == 1)
               {
                  alert(0,"激活成功");
               }
               else
               {
                  alert(0,"升级成功");
               }
            }
         }
         callBack(param1);
      }
      
      public function equip(param1:Object) : void
      {
         sendMessage("scene.skillHandler.equipSecretSill",callBack,param1);
      }
      
      private function callBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         ClickRoleHead.userVo.updateSecretSkill(param1.secretSkill);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_SECRET_SKILL");
      }
      
      public function reset(param1:Object) : void
      {
         sendMessage("scene.skillHandler.resetSecretSkill",callBack,param1);
      }
   }
}

