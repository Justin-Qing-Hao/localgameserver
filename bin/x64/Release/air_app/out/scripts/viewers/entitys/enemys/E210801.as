package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import dragonBones.Bone;
   import dragonBones.events.FrameEvent;
   import prefabs.scripts.BuffTriggerEntity;
   import prefabs.scripts.Keytrigger21_2bEntity;
   import prefabs.scripts.MonsterEntity;
   import viewers.container.BattleMapBase;
   
   public class E210801 extends MonsterEntity
   {
      
      private var yinjian:Bone;
      
      private var currRangeGa:GameObject;
      
      private var skill4_4:GameObject;
      
      private var _currChangeAc:String;
      
      private var addBuff1700_mans:Array = [];
      
      private var keyTrigger:Keytrigger21_2bEntity;
      
      public function E210801(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:DragonBoneAnimator = _animator as DragonBoneAnimator;
         if(_loc1_)
         {
            yinjian = _loc1_.armature.getBone("yinjian");
         }
         DragonBoneAnimator(this._animator).armature.addEventListener("animationFrameEvent",aniFrameEvent);
         var _loc2_:GameObject = GameObject.FindGameObjectByName("按住蓄力切换");
         keyTrigger = _loc2_.getComponent(Keytrigger21_2bEntity) as Keytrigger21_2bEntity;
         keyTrigger;
      }
      
      private function test1() : void
      {
         ToAttack("skill1");
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         _currChangeAc = null;
         if(skill4_4 && skill4_4.deleted)
         {
            param1 = "attack4";
            _currChangeAc = param1;
            skill4_4 = null;
         }
         super.ToAttack(param1,param2);
         if(CurrentState == "skill4")
         {
            if(yinjian)
            {
               yinjian.visible = false;
            }
         }
         else if(CurrentState == "attack4")
         {
            if(yinjian)
            {
               yinjian.visible = true;
            }
         }
         else if(CurrentState == "skill5" || CurrentState == "protect")
         {
            this.keyTrigger.bossSetCd();
         }
      }
      
      protected function aniFrameEvent(param1:FrameEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.frameLabel == "addBuff1700")
         {
            _loc2_ = 0;
            while(_loc2_ < this.addBuff1700_mans.length)
            {
               BuffManager.getIns().createBuffs(17003901,this,this.addBuff1700_mans[_loc2_]);
               _loc2_++;
            }
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
         if(param1.skillConfig.id == getSkillByAc("skill2").id)
         {
            if(this.addBuff1700_mans.indexOf(param2) == -1)
            {
               this.addBuff1700_mans.push(param2);
            }
         }
      }
      
      private function showRangeGa() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc2_:Array = this.currRangeGa.objectVo.properties.replaceBuffIds.split(";");
         var _loc1_:BuffTriggerEntity = this.currRangeGa.getComponent(BuffTriggerEntity) as BuffTriggerEntity;
         _loc1_.reSetRangeBuffIds(_loc2_);
         this.currRangeGa.active = true;
         GameFrame.juggler.delayCall(this.hideRangeGa1,this.currRangeGa.objectVo.properties.replaceTime - 0.2);
         GameFrame.juggler.delayCall(this.hideRangeGa2,this.currRangeGa.objectVo.properties.replaceTime);
      }
      
      private function hideRangeGa1() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         this.currRangeGa.active = false;
         BattleMapBase.Ins.map.GetLayerByName(this.currRangeGa.objectVo.properties.showLayers.split(";")[0]).visible = true;
         BattleMapBase.Ins.map.GetLayerByName(this.currRangeGa.objectVo.properties.showLayers.split(";")[1]).visible = false;
      }
      
      private function hideRangeGa2() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         var _loc2_:Array = this.currRangeGa.objectVo.properties.rangeBuffIds.split(";");
         var _loc1_:BuffTriggerEntity = this.currRangeGa.getComponent(BuffTriggerEntity) as BuffTriggerEntity;
         _loc1_.reSetRangeBuffIds(_loc2_);
         this.currRangeGa.active = true;
      }
      
      override public function isChangeActionState() : String
      {
         return this._currChangeAc;
      }
      
      override protected function onAddSkillEntity(param1:SkillEntity) : void
      {
         super.onAddSkillEntity(param1);
         if(param1.effLink == "skill4_4")
         {
            this.skill4_4 = param1.ga;
         }
      }
   }
}

