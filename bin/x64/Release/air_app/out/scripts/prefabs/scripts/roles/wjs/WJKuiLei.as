package prefabs.scripts.roles.wjs
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.geom.Rectangle;
   import models.configs.CommonConfig;
   import models.constants.ResistType;
   import models.managers.CommandModelManager;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class WJKuiLei extends MonsterEntity
   {
      
      private var parChar:ManEntity;
      
      private var _damageRotio:Number;
      
      private var _parentUservo:UserVOBase;
      
      private var _lastHurChar:CharEntity;
      
      private var protectScoreRatio:Number;
      
      public function WJKuiLei(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function setSummon(param1:SkillParam) : void
      {
         var _loc3_:UserVO = null;
         var _loc5_:int = 0;
         var _loc4_:String = null;
         super.setSummon(param1);
         var _loc2_:GameObject = param1.lastHurtGameObject;
         if(_loc2_)
         {
            parChar = _loc2_.getComponent(ManEntity) as ManEntity;
            if(parChar)
            {
               _loc3_ = parChar.userVo as UserVO;
               this.userVo.CloneUvoProperty(_loc3_);
               _loc5_ = 0;
               while(_loc5_ < ResistType.Types.length)
               {
                  _loc4_ = ResistType.Types[_loc5_];
                  if(_loc4_)
                  {
                     this.userVo[_loc4_] = _loc3_[_loc4_];
                  }
                  _loc5_++;
               }
            }
         }
      }
      
      override public function OnSummonAfter() : void
      {
         super.OnSummonAfter();
         try
         {
            this._parentUservo = ManEntity(this.gameObject.parentGameObject.getComponent(ManEntity)).userVo;
         }
         catch(error:Error)
         {
         }
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         var _loc4_:* = undefined;
         super.onHurted(param1,param2,param3);
         SimpleTextLog.getIns().log2("wjkuilei.onHurted",this._lastHurChar);
         if(this._lastHurChar)
         {
            this._lastHurChar.CheckProtect(null);
            _loc4_ = GameFrame.battleModelManager.calProtectPoint(this._lastHurChar.userVo,param2.skillConfig,0.33,true);
            this._lastHurChar.userVo.lastHurtedTime = GameFrame.time;
            this._lastHurChar.CheckProtect(null);
         }
         this._lastHurChar = null;
      }
      
      override public function onDamage(param1:Number) : void
      {
         var _loc6_:SkillConfigVO = null;
         var _loc9_:int = 0;
         var _loc7_:GameObject = null;
         var _loc8_:int = 0;
         var _loc5_:CharEntity = null;
         var _loc4_:Number = NaN;
         super.onDamage(param1);
         if(isNaN(_damageRotio))
         {
            _loc6_ = getSkillByAc("appear");
            _loc9_ = _loc6_.getRealLevel();
            if(_loc9_ >= CommonConfig.maxSkillLevel)
            {
               _loc9_ = CommonConfig.maxSkillLevel;
            }
            this._damageRotio = _loc6_.custom.damageRotio[_loc9_];
            this.protectScoreRatio = _loc6_.custom.ProScoreRotio;
         }
         SimpleTextLog.getIns().log2("this._damageRotio=" + this._damageRotio);
         if(isNaN(this._damageRotio))
         {
            this._damageRotio = 1;
         }
         if(isNaN(this.protectScoreRatio))
         {
            protectScoreRatio = 1;
         }
         var _loc2_:Rectangle = this.userVo.configVo.viewRangePatorl.clone();
         _loc2_.y += this.GetPosition().y;
         if(this.GetDirection().x == -1)
         {
            _loc2_.x = this.GetPosition().x - _loc2_.right;
         }
         else
         {
            _loc2_.x = _loc2_.left + this.GetPosition().x;
         }
         var _loc3_:Vector.<GameObject> = GameFrame.battleModelManager.getMansInRectMeCamp(_loc2_,this.userVo.campId);
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc7_ = _loc3_[_loc8_];
            if(_loc7_ != this.gameObject)
            {
               if(_loc7_)
               {
                  _loc5_ = _loc7_.getComponent(CharEntity) as CharEntity;
                  if(_loc5_ && _loc5_.userVo.charId != this.userVo.charId)
                  {
                     if(GameFrame.battleModelManager.levelInfo)
                     {
                        if(GameFrame.battleModelManager.levelInfo.Config.isTeamThree() || GameFrame.battleModelManager.levelInfo.Config.difficult == 2)
                        {
                           if(_loc5_.userVo.charId == 8998)
                           {
                              return;
                           }
                        }
                     }
                     _loc4_ = param1 * this._damageRotio;
                     _loc5_.onDamage(_loc4_);
                     CommandModelManager.showAddHpNumber(_loc5_,_loc4_,_loc5_.userVo.configVo.bleedOffset);
                     _lastHurChar = _loc5_;
                     if(this._parentUservo.isPvP || this._parentUservo.isQc)
                     {
                        _loc5_.userVo.nowProScore += int(Math.abs(_loc4_ / _loc5_.userVo.hpMax * CommonConfig.PvpHpProtect * protectScoreRatio));
                        this._lastHurChar.CheckProtect(null);
                     }
                  }
               }
            }
            _loc8_++;
         }
      }
      
      override public function GoToDie() : void
      {
         var _loc2_:Array = null;
         var _loc8_:int = 0;
         var _loc4_:ManEntity = null;
         var _loc6_:Vector.<GameObject> = undefined;
         var _loc7_:int = 0;
         var _loc3_:GameObject = null;
         var _loc1_:ManEntity = null;
         var _loc5_:PetUserVO = null;
         super.GoToDie();
         if(dieSkillConfig)
         {
            _loc2_ = dieSkillConfig.getOtherBuff();
            if(_loc2_)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc2_.length)
               {
                  _loc4_ = this.gameObject.parentGameObject.getComponent(CharEntity) as ManEntity;
                  if(!_loc4_)
                  {
                     _loc6_ = GameObject.FindGameObjectsWithTag("horse");
                     if(_loc6_.length > 0)
                     {
                        _loc7_ = 0;
                        while(_loc7_ < _loc6_.length)
                        {
                           _loc3_ = _loc6_[_loc7_];
                           if(_loc3_)
                           {
                              _loc1_ = _loc3_.getComponent(CharEntity) as ManEntity;
                              if(_loc1_)
                              {
                                 _loc5_ = _loc1_.userVo as PetUserVO;
                                 if(_loc5_ && _loc5_.playerUserVo && _loc5_.playerUserVo == this._parentUservo)
                                 {
                                    BuffManager.getIns().createBuffs(_loc2_[_loc8_],this,_loc1_);
                                    break;
                                 }
                              }
                           }
                           _loc7_++;
                        }
                     }
                  }
                  else
                  {
                     BuffManager.getIns().createBuffs(_loc2_[_loc8_],this,_loc4_);
                  }
                  _loc8_++;
               }
            }
         }
      }
      
      override protected function getSkillByAc(param1:String) : SkillConfigVO
      {
         if(this.userVo.isDie == false && param1 == "dead")
         {
            return null;
         }
         return super.getSkillByAc(param1);
      }
   }
}

