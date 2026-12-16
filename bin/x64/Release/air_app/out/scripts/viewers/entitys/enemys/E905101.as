package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.AIControl;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.utils.Vector2D;
   import models.managers.BattleModelManager;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E905101 extends MonsterEntity
   {
      
      private var _hided:Boolean;
      
      private var _lasState:String;
      
      private var _dis:Vector2D;
      
      private var _dragMans:Array = [];
      
      private var _isFly:Boolean;
      
      private var _childMan:ManEntity;
      
      public function E905101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this._lasState == "skill5" && CurrentState != "skill5")
         {
            this.hide();
            this._lasState = null;
         }
         if(CurrentState == "skill5")
         {
            this._lasState = "skill5";
            this._isFly = true;
         }
         if(CurrentState == "attack3")
         {
            this._lasState = "attack3";
         }
         if(this._lasState == "attack3" && CurrentState != "attack3")
         {
            this._lasState = null;
            this._dragMans.length = 0;
         }
         if(this._childMan)
         {
            GameFrame.juggler.delayCall(hide,1);
            return;
         }
         if(this.userVo.hp / this.userVo.allhpMax <= 0.5 && this.CanSkill && this._isFly == false)
         {
            if(this.GetIsInAttackIng() == false)
            {
               this.ClearCurrentAI();
               this.wudiObjec.push(1);
               this.ToIdle();
               this.ToAttack("skill5");
               if(CurrentState == "skill5")
               {
                  this._isFly = true;
                  this._lasState = "skill5";
               }
            }
         }
      }
      
      private function hide() : void
      {
         _hided = true;
         this.CanAI = false;
         this.PauseCurrentAI();
         this.needWudiEffect = false;
         this.wudiObjec.push(1);
         this.gameObject.setPosition(Vector2D.weak(this.gameObject.screenRangeConfigVo.x + 600,2000));
         BattleModelManager.getIns().removeMeHatredEntity(this.gameObject);
      }
      
      override public function get isHide() : Boolean
      {
         if(_hided)
         {
            return true;
         }
         return super.isHide;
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
            _loc7_ = param1.getComponent(ManEntity) as ManEntity;
            if(_loc7_ && _loc7_.userVo.configVo.classType == 905102)
            {
               if(_childMan)
               {
                  BattleModelManager.getIns().removeMeHatredEntity(_loc7_.gameObject);
                  _loc7_.gameObject.Destroy();
                  return;
               }
               this._childMan = _loc7_;
               if(_loc7_.userVo.configVo.classType == 905102)
               {
                  _loc7_.userVo.SetHp(this.userVo.hp);
                  _loc7_.userVo.boss = 1;
                  this.userVo.currBoss = _loc7_.userVo;
                  _loc8_ = BattleModelManager.getIns().getManNoMeCampCotainFairy(this.userVo.campId,this.hasNoHideEffect());
                  _loc5_ = 0;
                  while(_loc5_ < _loc8_.length)
                  {
                     _loc2_ = _loc8_[_loc5_];
                     if(_loc2_)
                     {
                        BattleModelManager.getIns().removeHatredEntity(_loc2_,this.gameObject);
                        _loc4_ = _loc2_.getComponent(ManEntity) as ManEntity;
                        if(_loc4_ && _loc2_.getComponent(AIControl))
                        {
                           BattleModelManager.getIns().removeHatredEntity(_loc2_,this.gameObject);
                           BattleModelManager.getIns().addHatredEntity(_loc2_,param1,2000);
                        }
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
                        if(_loc4_ && _loc2_.tags.indexOf("magicWeapon") > -1)
                        {
                           BattleModelManager.getIns().removeHatredEntity(_loc2_,this.gameObject);
                           BattleModelManager.getIns().addHatredEntity(_loc2_,param1,2000);
                        }
                     }
                     _loc5_++;
                  }
               }
            }
         }
      }
   }
}

