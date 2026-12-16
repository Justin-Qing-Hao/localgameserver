package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.prefabs.scripts.OnOffGroundEntity2;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.Vector2D;
   import models.managers.BattleModelManager;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E180601 extends MonsterEntity
   {
      
      private var birthArr:Array;
      
      private var tempBirthArr:Array;
      
      private var _hided:Boolean;
      
      private var nohurtAc:String;
      
      private var hurtAc:String;
      
      private var childs:Array = [];
      
      private var _isHurted:Boolean;
      
      private var maxBirthLen:uint;
      
      private var totalTime:Number;
      
      private var currTime:Number;
      
      private var _floors:Vector.<OnOffGroundEntity2> = new Vector.<OnOffGroundEntity2>();
      
      public function E180601(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ManEntity = null;
         super.doInAdvance(param1);
         if(this.currTime > 0)
         {
            this.currTime -= param1;
         }
         var _loc3_:Boolean = false;
         if(this._isHurted)
         {
            this._isHurted = false;
            this.killAllChild();
            this.childs.length = 0;
            this.show("attack3");
            this.currTime = NaN;
         }
         else if(this.currTime <= 0)
         {
            this.currTime = NaN;
            this.show(this.nohurtAc);
            if(childs.length > 0)
            {
               _loc4_ = 0;
               while(_loc4_ < childs.length)
               {
                  _loc2_ = childs[_loc4_];
                  if(_loc2_ && !_loc2_.isDie)
                  {
                     _loc2_.userVo.SetHp(0);
                  }
                  _loc4_++;
               }
            }
            childs.length = 0;
         }
      }
      
      private function killAllChild() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ManEntity = null;
         _loc2_ = 0;
         while(_loc2_ < childs.length)
         {
            _loc1_ = childs[_loc2_];
            if(_loc1_)
            {
               _loc1_.userVo.isKillBySelf = true;
               _loc1_.userVo.SetHp(0);
            }
            _loc2_++;
         }
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:Object = this.getSkillByAc("skill4").custom;
         birthArr = _loc1_.birth;
         hurtAc = _loc1_.hurtAc;
         nohurtAc = _loc1_.nohurtAc;
         totalTime = _loc1_.time;
         birthArr;
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         super.onHurted(param1,param2,param3);
         if(this._hided)
         {
            this._isHurted = true;
         }
      }
      
      override public function isCanHurtBy(param1:SkillParam, param2:EntityBase, param3:EntityBase) : Boolean
      {
         var _loc4_:Boolean = false;
         if(this._hided)
         {
            _loc4_ = false;
            if(param2 && param2.userVo && (param2.userVo.type == "role" || param2.userVo.type == "horse" || param2.userVo.isMonsterTransforming))
            {
               _loc4_ = true;
            }
            if(_loc4_ && ActionState.isAttack(param1.skillConfig.actionName) || ActionState.isAttack2(param1.skillConfig.actionName))
            {
               return true;
            }
            return false;
         }
         return super.isCanHurtBy(param1,param2,param3);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc7_:int = 0;
         var _loc3_:Vector.<GameObject> = undefined;
         var _loc6_:int = 0;
         var _loc5_:GameObject = null;
         var _loc4_:OnOffGroundEntity2 = null;
         if(param1 == "skill4")
         {
            if(!tempBirthArr)
            {
               tempBirthArr = [];
            }
            else
            {
               tempBirthArr.length = 0;
            }
            _loc7_ = 0;
            while(_loc7_ < birthArr.length)
            {
               tempBirthArr.push(birthArr[_loc7_]);
               _loc7_++;
            }
            tempBirthArr = ArrayUtils.randArray(tempBirthArr);
            this.maxBirthLen = tempBirthArr.length;
            this.userVo.nowProScore = 0;
            this.userVo.passiveProScore = 0;
            this.currTime = this.totalTime;
            this._floors.length = 0;
            _loc3_ = GameObject.FindGameObjectsByName("浮台");
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc5_ = _loc3_[_loc6_];
               if(_loc5_)
               {
                  _loc4_ = _loc5_.getComponent(OnOffGroundEntity2) as OnOffGroundEntity2;
                  if(_loc4_)
                  {
                     _loc4_.appear();
                     this._floors.push(_loc4_);
                  }
               }
               _loc6_++;
            }
         }
         super.toAttack(param1,param2);
      }
      
      private function hide(param1:GameObject, param2:Array) : void
      {
         if(param1 == this.gameObject)
         {
            _hided = true;
            this.CanAI = false;
            this.PauseCurrentAI();
            this.needWudiEffect = false;
            this.wudiObjec.push(1);
         }
         var _loc3_:Number = Number(this.gameObject.screenRangeConfigVo.x || 0);
         param1.setPosition(Vector2D.weak(param2[0] + _loc3_,param2[1]));
      }
      
      private function show(param1:String) : void
      {
         var _loc2_:int = 0;
         this._body.allowMovement = true;
         this.CanAI = true;
         this.StartCurrentAI();
         this.ClearCurrentAI();
         this.OnStiffComplete();
         this.ToIdle();
         if(param1)
         {
            this.ToAttack(param1);
         }
         this.wudiObjec.length = 0;
         _hided = false;
         _loc2_ = 0;
         while(_loc2_ < this._floors.length)
         {
            this._floors[_loc2_].dead();
            _loc2_++;
         }
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc8_:ManEntity = null;
         var _loc9_:Vector.<GameObject> = undefined;
         var _loc6_:int = 0;
         var _loc2_:GameObject = null;
         var _loc5_:ManEntity = null;
         var _loc7_:String = null;
         var _loc3_:GameObject = null;
         var _loc4_:SkillConfigVO = null;
         super.OnSummon(param1);
         if(param1)
         {
            _loc8_ = param1.getComponent(E181401) as E181401;
            if(_loc8_)
            {
               childs.push(_loc8_);
               if(tempBirthArr.length == this.maxBirthLen)
               {
                  this.hide(this.gameObject,tempBirthArr.shift());
                  _loc9_ = BattleModelManager.getIns().getManNoMeCamp(this.userVo.campId,hasNoHideEffect());
                  _loc6_ = 0;
                  while(_loc6_ < _loc9_.length)
                  {
                     _loc2_ = _loc9_[_loc6_];
                     if(_loc2_)
                     {
                        BattleModelManager.getIns().removeHatredEntity(_loc2_,this.gameObject);
                        _loc5_ = _loc2_.getComponent(ManEntity) as ManEntity;
                        if(_loc5_ && _loc5_.userVo.type == "role")
                        {
                           _loc7_ = "fairy_" + _loc5_.userVo.userId + "_" + _loc5_.userVo.ps;
                           _loc3_ = GameObject.FindGameObjectByName(_loc7_);
                           if(_loc3_)
                           {
                              BattleModelManager.getIns().removeHatredEntity(_loc3_,this.gameObject);
                              BattleModelManager.getIns().addHatredEntity(_loc3_,param1,2000);
                           }
                        }
                     }
                     _loc6_++;
                  }
               }
               this.hide(param1,tempBirthArr.shift());
               if(tempBirthArr.length == 0)
               {
                  this.ToIdle();
                  this._currentState = "idle";
                  if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.difficult == 2)
                  {
                     this._animator.Pause();
                  }
                  this.wudiObjec.length = 0;
                  this._body.allowMovement = false;
                  _loc4_ = this.manConfig.skills["skill5"];
                  this.removeskill51(_loc4_);
                  _loc4_ = this.manConfig.skills["protect"];
                  this.removeskill51(_loc4_);
                  BuffManager.getIns().removeEntityBuffs(this,null);
               }
            }
         }
      }
      
      private function removeskill51(param1:SkillConfigVO) : void
      {
         var _loc2_:String = null;
         var _loc3_:GameObject = null;
         if(param1)
         {
            _loc2_ = this.userVo.Id + "_" + 2 + "_+skillid=" + param1.id.toString() + "_skill5_1";
            _loc3_ = GameObject.FindGameObjectByName(_loc2_);
            if(_loc3_)
            {
               _loc3_.Destroy();
            }
            _loc2_ = this.userVo.Id + "_" + 2 + "_+skillid=" + param1.id.toString() + "_skill5_2";
            _loc3_ = GameObject.FindGameObjectByName(_loc2_);
            if(_loc3_)
            {
               _loc3_.Destroy();
            }
         }
      }
      
      override public function get isHide() : Boolean
      {
         if(_hided)
         {
            return true;
         }
         return super.isHide;
      }
   }
}

