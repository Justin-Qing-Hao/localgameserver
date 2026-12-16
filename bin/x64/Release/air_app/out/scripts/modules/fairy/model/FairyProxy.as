package modules.fairy.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.FairyManager;
   import controllers.ClickRoleHead;
   import flash.utils.setTimeout;
   import models.proxys.RequestProxy;
   
   public class FairyProxy extends RequestProxy
   {
      
      public static const NAME:String = "FairyProxy";
      
      public function FairyProxy(param1:String = null, param2:Object = null)
      {
         super("FairyProxy",param2);
      }
      
      public function unActivite() : void
      {
         alert(0,"请先激活");
      }
      
      public function activite(param1:Object) : void
      {
         sendMessage("scene.fairyHandler.activeFairy",activiteBack,param1);
      }
      
      private function activiteBack(param1:Object) : void
      {
         alert(0,"成功激活");
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("UPDATE_FAIRY");
      }
      
      public function upgrade(param1:Object) : void
      {
         sendMessage("scene.fairyHandler.upgrade",upgradeBack,param1);
      }
      
      private function upgradeBack(param1:Object) : void
      {
         var data:Object = param1;
         if(data.critRate)
         {
            this.playEffect("fairy","t" + data.addExp);
         }
         else
         {
            this.playEffect("fairy","s" + data.addExp);
         }
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               EveryDaySetting.getIns().initData(data);
               FairyManager.getIns().updateFairyItemVo(data.fairy);
               facade.sendNotification("CMD_CONSUME_ITEM",data);
               facade.sendNotification("UPDATE_FAIRY");
            };
         })(),600);
      }
      
      public function evolve(param1:Object) : void
      {
         sendMessage("scene.fairyHandler.evolve",evolveBack,param1);
      }
      
      private function evolveBack(param1:Object) : void
      {
         alert(0,"成功进阶");
         var _loc3_:Boolean = false;
         var _loc2_:int = ClickRoleHead.index;
         if(ClickRoleHead.userVo.equipments.fairy)
         {
            this.equipPutDown({
               "itemVo":ClickRoleHead.userVo.equipments.fairy,
               "index":_loc2_
            });
            _loc3_ = true;
         }
         facade.sendNotification("CLOSE_EVOLVE");
         FairyManager.getIns().updateFairyItemVo(param1.fairy);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_FAIRY");
         if(_loc3_)
         {
            this.equipPutOn({
               "itemVo":ClickRoleHead.userVo.equipments.fairy,
               "index":_loc2_
            });
            _loc3_ = true;
         }
      }
      
      public function equipPutOn(param1:Object) : void
      {
         facade.sendNotification("CMD_PUT_ON_ITEM",param1,"backpack");
      }
      
      public function equipPutDown(param1:Object) : void
      {
         facade.sendNotification("CMD_PUT_DOWN_ITEM",param1,"backpack");
      }
      
      public function trainRandom(param1:Object) : void
      {
         sendMessage("scene.fairyHandler.fairyRandomTrain",trainBack,param1);
      }
      
      public function trainFix(param1:Object) : void
      {
         sendMessage("scene.fairyHandler.fairyFixTrain",trainBack,param1);
      }
      
      private function trainBack(param1:Object) : void
      {
         FairyManager.getIns().updateFairyItemVo(param1.fairy);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_TRAIN",param1);
         alert(455);
      }
      
      public function upgradeHalo(param1:Object) : void
      {
         sendMessage("scene.fairyHandler.upgradeHalo",upgradeHaloBack,param1);
      }
      
      private function upgradeHaloBack(param1:Object) : void
      {
         alert(0,"升级成功");
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         FairyManager.getIns().updateFairyItemVo(param1.fairy);
         FairyManager.getIns().addBasicValue(param1.fairy);
         facade.sendNotification("UPDATE_HALO");
      }
   }
}

