package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.SimpleTextLog;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import models.vo.PetUserVO;
   import models.vo.pet.PetFacadeVo;
   import prefabs.scripts.MonsterEntity;
   
   public class E171721201 extends MonsterEntity
   {
      
      private var _wuShenTime:Number;
      
      private var _currBuffId:int;
      
      public function E171721201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:DragonBoneAnimator = _animator as DragonBoneAnimator;
         if(_loc1_)
         {
            exitWs();
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(_wuShenTime > 0)
         {
            _wuShenTime -= param1 / this.gameObject.timeScale;
            if(_wuShenTime <= 0)
            {
               exitWs();
            }
         }
      }
      
      private function enterWs() : void
      {
         var _loc1_:Object = this.manConfig.custom.skillPassive[0];
         showBones(_loc1_.showBones,true);
         this.gameObject.timeScale = _loc1_.timeScale;
      }
      
      private function exitWs() : void
      {
         var _loc1_:Object = this.manConfig.custom.skillPassive[0];
         showBones(_loc1_.showBones,false);
         this.gameObject.timeScale = 1;
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc5_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:SkillConfigVO = null;
         super.toAttack(param1,param2);
         if(this.manConfig.custom.skillPassive)
         {
            releaseSkillPassive();
            _loc5_ = this.manConfig.custom.skillPassive[0];
            if(_wuShenTime > 0)
            {
               _loc3_ = int(_loc5_.wsRleaseSkillId[CurrentState]);
               if(_loc3_ > 0)
               {
                  _loc4_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc3_,false);
                  releaseSKillByBuff(_loc4_);
               }
            }
         }
      }
      
      private function showBones(param1:Array, param2:Boolean) : void
      {
         var _loc6_:int = 0;
         var _loc5_:String = null;
         var _loc3_:Bone = null;
         var _loc4_:Armature = null;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc5_ = param1[_loc6_];
            _loc3_ = DragonBoneAnimator(_animator).armature.getBone(_loc5_);
            _loc3_.visible = param2;
            _loc4_ = _loc3_.childArmature;
            if(_loc4_)
            {
               _loc4_.animation.gotoAndPlay(param2 ? "awake" : "hide",-1,-1,0);
            }
            _loc6_++;
         }
      }
      
      private function releaseSkillPassive() : void
      {
         var _loc5_:PetFacadeVo = null;
         var _loc4_:BuffVO = null;
         if(_wuShenTime > 0)
         {
            return;
         }
         var _loc8_:PetUserVO = this.userVo as PetUserVO;
         var _loc7_:Object = this.manConfig.custom.skillPassive[0];
         var _loc6_:int = int(_loc7_.buffId);
         if(_loc8_ && _loc8_.getFacadeVo())
         {
            _loc5_ = _loc8_.getFacadeVo();
            for(var _loc2_:int in this.manConfig.custom.facadeId)
            {
               if(_loc5_.id == _loc2_)
               {
                  _loc6_ = int(this.manConfig.custom.facadeId[_loc2_].buffId);
                  break;
               }
            }
         }
         if(_currBuffId != _loc6_ && _currBuffId != 0)
         {
            _loc4_ = BuffManager.getIns().getEntityBuffByBuffConfigId(this,_currBuffId);
            BuffManager.getIns().delBuff(_loc4_);
         }
         _currBuffId = _loc6_;
         var _loc1_:int = int(_loc7_.buffCount || 10);
         var _loc3_:int = int(_loc7_.addBuffCountBySkill[this.CurrentState] || 1);
         addBuffBySkill1([_loc6_],_loc3_,this);
         _loc4_ = BuffManager.getIns().getEntityBuffByBuffConfigId(this,_loc6_);
         SimpleTextLog.getIns().log2("当前添加武神能量数量=" + this.CurrentState,_loc3_);
         if(CurrentState == "aoyiSkill")
         {
            CurrentState;
         }
         if(_loc4_ && _loc4_.childrens)
         {
            SimpleTextLog.getIns().log2("武神能量数量=",_loc4_.childrens.length + 1);
         }
         if(_loc4_ && _loc4_.childrens && _loc4_.childrens.length + 1 >= _loc1_)
         {
            BuffManager.getIns().delBuff(_loc4_);
            _wuShenTime = _loc7_.wsTime;
            enterWs();
         }
      }
      
      private function addBuffBySkill1(param1:Array, param2:int, param3:CharEntity) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = int(param1[_loc5_]);
            while(param2 > 0)
            {
               BuffManager.getIns().createBuffs(_loc4_,this.gameObject,param3);
               param2--;
            }
            _loc5_++;
         }
      }
   }
}

