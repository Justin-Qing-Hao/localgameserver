package modules.wing.model
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.WingManager;
   import models.EquipmentParam;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import modules.backpack.model.BackpackProxy;
   import modules.utils.Unify;
   import modules.wing.utils.WingConst;
   
   public class WingProxy extends RequestProxy
   {
      
      public static const NAME:String = "WingProxy";
      
      private static var _pendingWingId:int = 0;
      
      private var backProxy:BackpackProxy;
      
      public function WingProxy(param1:String = null, param2:Object = null)
      {
         super("WingProxy",param2);
         backProxy = new BackpackProxy();
      }
      
      public function unActivite() : void
      {
         alert(0,"请先激活翅膀");
      }
      
      public function upgrade(param1:Object) : void
      {
         if(param1 != null)
         {
            _pendingWingId = int(param1.wingId > 0 ? param1.wingId : param1.id);
         }
         else
         {
            _pendingWingId = 0;
         }
         sendMessage("scene.wingHandler.upgrade",upgradeBack,param1);
      }
      
      private function upgradeBack(param1:Object) : void
      {
         var wing:Object = param1.wing;
         _pendingWingId = 0;
         if(!wing)
         {
            return;
         }
         var manager:WingManager = WingManager.getIns();
         if(manager.getWingItemVo(int(wing.id)) == null)
         {
            BagModelManager.getIns().addItemByObj(wing);
         }
         else
         {
            manager.updateWingItemVo(wing);
         }
         manager.currWingItemVo = manager.getWingItemVo(int(wing.id));
         manager.addBasicValue(wing);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_WING",wing);
         facade.sendNotification("UPDATE_ROLE_HEAD");
         alert(0,int(wing.level) == 1 ? "激活成功" : "进阶成功");
      }

      public function facadeActive(param1:Object) : void
      {
         sendMessage("scene.wingHandler.activeFacade",facadeActiveBack,param1);
      }
      
      private function facadeActiveBack(param1:Object) : void
      {
         alert(0,"激活成功");
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facadeChangeBack(param1);
      }
      
      public function facadeChange(param1:Object) : void
      {
         sendMessage("scene.wingHandler.changeFacade",facadeChangeBack,param1);
      }
      
      private function facadeChangeBack(param1:Object) : void
      {
         WingManager.getIns().updateWash(param1.wing);
         facade.sendNotification("UPDATE_FACADE");
         var _loc2_:ItemVo = WingManager.getIns().currWingItemVo;
         facade.sendNotification(Const.CMD_CHANGE_EQUIPMENT,_loc2_,"CMD_PUT_ON_ITEM");
      }
      
      public function featherInlay(param1:Object) : void
      {
         sendMessage("scene.wingHandler.inlay",featherInlayBack,param1);
      }
      
      private function featherInlayBack(param1:Object) : void
      {
         trace(param1);
         WingManager.getIns().updateWingItemVo(param1.wing);
         facade.sendNotification("CMD_CONSUME_ITEM",getFeatherData(param1.featherEntityId,"consume"));
         facade.sendNotification("UPDATE_INLAY",param1.wing);
      }
      
      private function getFeatherData(param1:String, param2:String, param3:int = 0) : Object
      {
         var _loc4_:Object = {};
         _loc4_[param2] = [{
            "entityId":param1,
            "count":1,
            "type":"feather",
            "subType":param3
         }];
         return _loc4_;
      }
      
      public function featherUninlay(param1:Object) : void
      {
         sendMessage("scene.wingHandler.uninlay",featherUninlayBack,param1);
      }
      
      private function featherUninlayBack(param1:Object) : void
      {
         WingManager.getIns().updateWingItemVo(param1.wing);
         facade.sendNotification("CMD_GIVE_ITEM",{"give":[{
            "entityId":param1.entityId,
            "count":1,
            "type":"feather",
            "subType":param1.id,
            "data":param1.feather
         }]});
         facade.sendNotification("UPDATE_INLAY",param1.wing);
      }
      
      public function featherRest(param1:Object) : void
      {
         var _loc2_:int = int(param1.index);
         if(_loc2_ == 0)
         {
            sendMessage("scene.wingHandler.featherVIPRest",featherRestVipBack,param1);
         }
         else if(_loc2_ == 1)
         {
            sendMessage("scene.wingHandler.featherRest",featherRestBack,param1);
         }
         else if(_loc2_ == 2)
         {
            sendMessage("scene.wingHandler.featherTicketRest",featherRestBack,param1);
         }
      }
      
      private function featherRestVipBack(param1:Object) : void
      {
         VipModelManager.getIns().setVipCount(param1);
         if(param1.needReplace)
         {
            featherRestBack(param1);
         }
         else
         {
            facade.sendNotification("UPDATE_FEATHER",param1.feather);
            facade.sendNotification("UPDATE_DISCARD");
         }
      }
      
      private function featherRestBack(param1:Object) : void
      {
         facade.sendNotification("OPEN_WING_SURE",param1.feather);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      public function featherSure(param1:Object) : void
      {
         sendMessage("scene.wingHandler.featherSureRest",null,param1);
      }
      
      public function featherDiscard(param1:Object) : void
      {
         sendMessage("scene.wingHandler.discard",featherDiscardBack,param1);
      }
      
      private function featherDiscardBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",getFeatherData(param1.featherEntityId,"consume"));
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("UPDATE_DISCARD");
      }
      
      public function setWingShow(param1:Object) : void
      {
         sendMessage("scene.characterHandler.setShowWing",setWingShowBack,param1);
      }
      
      private function setWingShowBack(param1:*) : void
      {
         var _loc3_:Number = Number(NaN);
         trace(param1);
         var _loc2_:int = param1.index + 1;
         var _loc5_:Boolean = param1.show == 1;
         if(param1.index == 0)
         {
            UserModelManager.getIns().playerUserVo1.showWing = param1.show;
            _loc3_ = UserModelManager.getIns().playerUserVo1.userId;
         }
         else
         {
            UserModelManager.getIns().playerUserVo2.showWing = param1.show;
            _loc3_ = UserModelManager.getIns().playerUserVo1.userId;
         }
         var _loc4_:EquipmentParam = new EquipmentParam();
         _loc4_.ChangeShowWing(_loc3_,_loc2_,_loc5_);
         facade.sendNotification("CMD_CHANGE_EQUIP",_loc4_);
      }
      
      public function bagExtend(param1:*) : void
      {
         backProxy.bagExtend(param1);
      }
      
      override public function onRemove() : void
      {
         backProxy.onRemove();
         backProxy = null;
         super.onRemove();
      }
      
      public function featherDiscardMore() : void
      {
         sendMessage("scene.wingHandler.oneKeyDiscard",featherDiscardMoreBack,data);
      }
      
      private function featherDiscardMoreBack(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc3_:Array = param1.ids;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            facade.sendNotification("CMD_CONSUME_ITEM",getFeatherData(_loc2_,"consume"));
            _loc4_++;
         }
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("UPDATE_DISCARD_MORE");
         alert(0,Unify.tip(592,param1.give[0].count));
      }
      
      public function advance(param1:Object) : void
      {
         sendMessage("scene.wingHandler.feathterAdvance",advanceBack,param1);
      }
      
      private function advanceBack(param1:Object) : void
      {
         this.alert(0,"进阶成功");
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_FEATHER",param1.feather);
         facade.sendNotification("UPDATE_ADVANCE",param1.feather);
      }
      
      public function willSkill(param1:Object) : void
      {
         sendMessage("scene.wingHandler.upgradeWingSkill",willSkillBack,param1);
      }
      
      private function willSkillBack(param1:Object) : void
      {
         if(param1.p1SkillId > 0)
         {
            Unify.u1.wingSkill = param1.p1SkillId;
         }
         else if(param1.p2SkillId > 0)
         {
            Unify.u2.wingSkill = param1.p2SkillId;
         }
         var _loc2_:Object = Unify.vo(param1.wing.wingSkillId,"WingSkill");
         if(_loc2_)
         {
            this.alert(0,_loc2_.lev == 1 ? "激活成功" : "升级成功");
         }
         this.updateSaveData(param1);
         WingManager.getIns().updateWingItemVo(param1.wing);
         facade.sendNotification("UPDATE_SKILL",param1.wing);
      }
      
      public function setWillSkillWar(param1:Object) : void
      {
         sendMessage("scene.characterHandler.setWingSkillInWar",setwillSkillWarBack,param1);
      }
      
      private function setwillSkillWarBack(param1:Object) : void
      {
         this.alert(0,param1.skillId > 0 ? "技能已出战" : "技能已卸下");
         if(param1.index == 0)
         {
            Unify.u1.wingSkill = param1.skillId;
         }
         else if(param1.index == 1)
         {
            Unify.u2.wingSkill = param1.skillId;
         }
         facade.sendNotification(WingConst.UPDATE_SKILL_UP_DOWN);
      }
   }
}

