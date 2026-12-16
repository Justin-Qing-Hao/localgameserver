package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Debug;
   import com.ywxgame.models.manager.BagModelManager;
   import models.vo.players.ItemVo;
   import prefabs.scripts.ManEntity;
   
   public class E9003 extends ManEntity
   {
      
      private static const DIST:Number = 200;
      
      private var _skillcontrol:SkillControl;
      
      private var _sended:Boolean;
      
      private var _used:Boolean;
      
      public function E9003(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _skillcontrol = this.gameObject.getComponent(SkillControl) as SkillControl;
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
      }
      
      override public function OnSensorEnterBySkill10(param1:SkillParam, param2:GameObject) : void
      {
         var _loc3_:int = 0;
         var _loc4_:CharEntity = null;
         if(_sended)
         {
            return;
         }
         super.OnSensorEnterBySkill10(param1,param2);
         Debug.Log("OnSensorEnterBySkill10.otherGameObject.name=" + param2.name);
         if(param2.campId == 3)
         {
            _loc4_ = param2.getComponent(CharEntity) as CharEntity;
            _loc3_ = int(RoleConfigVO(_loc4_.userVo.configVo).petId);
            ApplicationFacade.getInstance().sendNotification("cmdCatchPet",{
               "itemId":summonSkill.skillid,
               "petId":_loc3_,
               "callBack":callBackFunc,
               "petMonster":_loc4_
            });
            _sended = true;
            _used = true;
         }
      }
      
      private function callBackFunc(param1:Object, param2:Object) : void
      {
         var _loc3_:GameObject = null;
         param1;
         if(param1.code == 200)
         {
            if(param1.success == 1)
            {
               _loc3_ = param2.gameObject;
               _loc3_.Destroy();
            }
         }
      }
      
      override public function OnSkill10DestroyOnAnimationComplete() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemVo = null;
         super.OnSkill10DestroyOnAnimationComplete();
         if(_used)
         {
            _loc2_ = this.summonSkill.skillid;
            _loc1_ = BagModelManager.getIns().getUseItemVoById(_loc2_);
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      private function showTip() : void
      {
      }
   }
}

