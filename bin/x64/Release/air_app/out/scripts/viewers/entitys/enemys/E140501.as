package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.Vector2D;
   import models.managers.BattleModelManager;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E140501 extends MonsterEntity
   {
      
      private var birthArr:Array;
      
      private var tempBirthArr:Array;
      
      private var _hided:Boolean;
      
      private var nohurtAc:String;
      
      private var hurtAc:String;
      
      private var childs:Array = [];
      
      private var _isHurted:Boolean;
      
      public function E140501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ManEntity = null;
         super.doInAdvance(param1);
         var _loc3_:Boolean = false;
         if(childs.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < childs.length)
            {
               _loc2_ = childs[_loc4_];
               if(_loc2_.isDie)
               {
                  _loc3_ = true;
                  break;
               }
               _loc4_++;
            }
            if(_loc3_)
            {
               this.killAllChild();
               childs.length = 0;
            }
         }
         if(this._isHurted)
         {
            this._isHurted = false;
            this.killAllChild();
            this.childs.length = 0;
            this.show(this.hurtAc);
         }
         else if(_loc3_)
         {
            this.show(this.nohurtAc);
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
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc3_:int = 0;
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
            _loc3_ = 0;
            while(_loc3_ < birthArr.length)
            {
               tempBirthArr.push(birthArr[_loc3_]);
               _loc3_++;
            }
            tempBirthArr = ArrayUtils.randArray(tempBirthArr);
            this.userVo.nowProScore = 0;
            this.userVo.passiveProScore = 0;
         }
         super.toAttack(param1,param2);
      }
      
      private function hide(param1:GameObject, param2:Array) : void
      {
         _hided = true;
         this.CanAI = false;
         this.PauseCurrentAI();
         this.needWudiEffect = false;
         this.wudiObjec.push(1);
         param1.setPosition(Vector2D.weak(param2[0],param2[1]));
      }
      
      private function show(param1:String) : void
      {
         this.CanAI = true;
         this.StartCurrentAI();
         this.ClearCurrentAI();
         this.ToIdle();
         this.ToAttack(param1);
         this.wudiObjec.length = 0;
         _hided = false;
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc7_:ManEntity = null;
         var _loc8_:Vector.<GameObject> = undefined;
         var _loc5_:int = 0;
         var _loc2_:GameObject = null;
         var _loc4_:ManEntity = null;
         var _loc6_:String = null;
         var _loc3_:GameObject = null;
         super.OnSummon(param1);
         if(param1)
         {
            _loc7_ = param1.getComponent(E140901) as E140901;
            if(_loc7_)
            {
               childs.push(_loc7_);
               if(tempBirthArr.length == 3)
               {
                  this.hide(this.gameObject,tempBirthArr.shift());
                  _loc8_ = BattleModelManager.getIns().getManNoMeCamp(this.userVo.campId,hasNoHideEffect());
                  _loc5_ = 0;
                  while(_loc5_ < _loc8_.length)
                  {
                     _loc2_ = _loc8_[_loc5_];
                     if(_loc2_)
                     {
                        BattleModelManager.getIns().removeHatredEntity(_loc2_,this.gameObject);
                        _loc4_ = _loc2_.getComponent(ManEntity) as ManEntity;
                        if(_loc4_ && _loc4_.userVo.type == "role")
                        {
                           _loc6_ = "fairy_" + _loc4_.userVo.userId + "_" + _loc4_.userVo.ps;
                           _loc3_ = GameObject.FindGameObjectByName(_loc6_);
                           if(_loc3_)
                           {
                              BattleModelManager.getIns().removeHatredEntity(_loc3_,this.gameObject);
                              BattleModelManager.getIns().addHatredEntity(_loc3_,param1,2000);
                           }
                        }
                     }
                     _loc5_++;
                  }
               }
               this.hide(param1,tempBirthArr.shift());
               if(this.childs.length >= 2)
               {
                  this._currentState = "idle";
                  this.wudiObjec.length = 0;
               }
            }
         }
      }
   }
}

