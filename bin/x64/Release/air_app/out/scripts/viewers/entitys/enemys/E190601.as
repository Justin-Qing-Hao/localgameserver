package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import models.managers.CommandModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E190601 extends MonsterEntity
   {
      
      private var time4:Number;
      
      private var skill4_s:Array = [];
      
      private var reHpPer:Number;
      
      private var skill4ParamId:int;
      
      public function E190601(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:GameObject = null;
         var _loc6_:GameObject = null;
         var _loc2_:UserVO = null;
         var _loc3_:Vector2D = null;
         super.doInAdvance(param1);
         if(this.time4 > 0)
         {
            this.time4 -= param1;
            if(this.time4 <= 0)
            {
               this.time4 = NaN;
               if(!isDie)
               {
                  this.addskill4_();
               }
            }
         }
         _loc7_ = skill4_s.length - 1;
         while(_loc7_ >= 0)
         {
            _loc4_ = skill4_s[_loc7_];
            _loc5_ = _loc4_[0];
            _loc6_ = _loc4_[1];
            _loc2_ = _loc4_[2];
            if(isDie)
            {
               _loc6_.Destroy();
            }
            else if(!_loc6_.deleted)
            {
               _loc3_ = _loc5_.Position.clone();
               if(_loc5_.deleted)
               {
                  if(_loc2_)
                  {
                     _loc5_ = GameFrame.battleModelManager.getEntityByUservoId(_loc2_.Id);
                     if(_loc5_)
                     {
                        _loc3_ = _loc5_.Position.clone();
                        _loc4_[0] = _loc5_;
                     }
                  }
               }
               _loc6_.setPosition(_loc5_.Position.clone());
            }
            else
            {
               skill4_s.splice(_loc7_,1);
            }
            _loc7_--;
         }
      }
      
      private function addskill4_() : void
      {
         var _loc9_:Vector2D = null;
         var _loc11_:GameObject = null;
         var _loc10_:int = 0;
         var _loc12_:Object = null;
         var _loc5_:SkillParam = null;
         var _loc4_:UserVO = null;
         var _loc3_:CharEntity = null;
         var _loc2_:Vector.<SkillEntity> = undefined;
         var _loc8_:int = 0;
         var _loc13_:SkillEntity = null;
         var _loc7_:GameObject = null;
         var _loc1_:Vector.<GameObject> = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
         var _loc6_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc1_.length)
         {
            _loc11_ = _loc1_[_loc6_];
            if(_loc11_)
            {
               _loc10_ = 10;
               _loc12_ = this.getSkillByAc("skill4").custom;
               if(_loc12_)
               {
                  _loc10_ = int(_loc12_.time || _loc10_);
               }
               skill4ParamId = skill4ParamId + 1;
               _loc5_ = new SkillParam();
               _loc5_.type = 2;
               _loc5_.shootAssetLink = "skill4_";
               _loc5_.shootTime = _loc10_;
               _loc5_.shootFrame = 0;
               _loc5_.skillConfig = this.getSkillByAc("skill4");
               _loc5_.followParent = false;
               _loc5_.followParentPostion = false;
               _loc5_.x = _loc5_.y = 0;
               _loc5_.shootThrough = 1;
               _loc5_.stiff = 0;
               _loc5_.atkInterval = 0;
               _loc5_.atkMax = 0;
               _loc5_.id = skill4ParamId;
               _loc9_ = _loc11_.Position.clone();
               GameFrame.battleModelManager.getCamp2();
               this.releaseSkillParam(_loc5_,_loc9_.clone(),_loc9_.clone());
               _loc3_ = _loc11_.getComponent(CharEntity) as CharEntity;
               if(_loc3_)
               {
                  _loc4_ = _loc3_.userVo as UserVO;
               }
               _loc2_ = SkillEntity.getByParents(this);
               _loc8_ = 0;
               while(_loc8_ < _loc2_.length)
               {
                  _loc13_ = _loc2_[_loc8_];
                  if(_loc13_.skillParam == _loc5_)
                  {
                     _loc7_ = _loc13_.ga;
                     if(_loc7_)
                     {
                        this.skill4_s.push([_loc11_,_loc7_,_loc4_]);
                     }
                     break;
                  }
                  _loc8_++;
               }
               break;
            }
            _loc6_++;
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
         if(this.CurrentState == "skill4")
         {
            this.time4 = 0.29700000000000004;
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc5_:Object = null;
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:GameObject = null;
         var _loc8_:GameObject = null;
         super.onAttacked(param1,param2,param3);
         if(param3 && param3.damageValue < 1)
         {
            return;
         }
         if(param2)
         {
            if(param1.skillConfig == this.getSkillByAc("attack3"))
            {
               if(isNaN(reHpPer))
               {
                  _loc5_ = this.getSkillByAc("attack3").custom;
                  reHpPer = 0.1;
                  if(_loc5_)
                  {
                     reHpPer = _loc5_.reHpRatio || 0.1;
                  }
               }
               _loc4_ = Math.ceil(param3.damageValue * this.reHpPer);
               this.userVo.updateHP(_loc4_,false,"");
               CommandModelManager.showAddHpNumber(this,_loc4_,this.userVo.configVo.bleedOffset);
               SimpleTextLog.getIns().log2("attinfo.attinfo",param3.damageValue,"reHpPer=" + reHpPer);
            }
            else
            {
               _loc9_ = 0;
               while(_loc9_ < skill4_s.length)
               {
                  _loc6_ = skill4_s[_loc9_];
                  _loc7_ = _loc6_[0];
                  _loc8_ = _loc6_[1];
                  if(_loc7_ == param2.gameObject)
                  {
                     _loc8_.Destroy();
                     this.RelaseSkill(this.getSkillByAc("attack3"),_loc7_.Position.clone(),this.GetDirection().clone());
                     break;
                  }
                  _loc9_++;
               }
            }
         }
      }
   }
}

