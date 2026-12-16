package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Debug;
   import com.ywxgame.models.manager.BagModelManager;
   import models.vo.players.ItemVo;
   import prefabs.scripts.ManEntity;
   
   public class E20003 extends ManEntity
   {
      
      private var _skillcontrol:SkillControl;
      
      private var _sended:Boolean;
      
      public function E20003(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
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
         super.OnSensorEnterBySkill10(param1,param2);
         Debug.Log("OnSensorEnterBySkill10.otherGameObject.name=" + param2.name);
         if(param2.campId != this.gameObject.campId)
         {
            _loc4_ = param2.getComponent(CharEntity) as CharEntity;
            _loc3_ = _loc4_.userVo.configVo.id;
            _loc3_ = 170110001;
            ApplicationFacade.getInstance().sendNotification("cmdCatchPet",{
               "itemId":summonSkill.skillid,
               "petId":_loc3_
            });
            _sended = true;
         }
      }
      
      override public function OnSkill10DestroyOnAnimationComplete() : void
      {
         super.OnSkill10DestroyOnAnimationComplete();
         if(_sended)
         {
            return;
         }
         var _loc2_:int = this.summonSkill.skillid;
         var _loc1_:ItemVo = BagModelManager.getIns().getUseItemVoById(_loc2_);
         ApplicationFacade.getInstance().sendNotification("CMD_USE_ITEM",{
            "itemVo":_loc1_,
            "count":1
         });
      }
   }
}

