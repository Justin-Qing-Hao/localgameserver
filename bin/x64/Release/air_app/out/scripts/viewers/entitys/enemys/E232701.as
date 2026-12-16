package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E232701 extends MonsterEntity
   {
      
      private var _rs:Array = [];
      
      private var rotationSpeed:Number;
      
      private var _skill3ToalTime:Number;
      
      private var _skill3Time:Number;
      
      private var _skill3OtherMid:int;
      
      private var otherBoss:CharEntity;
      
      private var _check:Boolean;
      
      private var lastState:String;
      
      private var otherChar:CharEntity;
      
      public function E232701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(this.manConfig.custom.skill3)
         {
            _skill3ToalTime = this.manConfig.custom.skill3.cd;
            _skill3OtherMid = this.manConfig.custom.skill3.otherMid;
            _skill3Time = _skill3ToalTime;
         }
         _check = true;
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:GameObject = null;
         var _loc4_:int = 0;
         var _loc2_:Vector.<GameObject> = undefined;
         var _loc3_:int = 0;
         super.doIn1Second();
         try
         {
            _loc4_ = 0;
            while(_loc4_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc1_ = GameFrame.battleModelManager.getEntityByUservoUId(GameFrame.battleModelManager.levelInfo.users[_loc4_].userId);
               if(_loc1_ && _loc1_.campId != this.gameObject.campId)
               {
                  GameFrame.battleModelManager.addHatredEntity(gameObject,_loc1_,_loc4_ + 1);
               }
               _loc4_++;
            }
            _loc2_ = GameFrame.battleModelManager.getCamp1();
            if(_loc2_ && _loc2_.length > 0)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc2_.length)
               {
                  _loc1_ = _loc2_[_loc3_];
                  if(_loc1_ && _loc1_.campId != this.gameObject.campId)
                  {
                     GameFrame.battleModelManager.addHatredEntity(gameObject,_loc1_,_loc4_ + 1);
                  }
                  _loc3_++;
               }
            }
         }
         catch(error:Error)
         {
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:GameObject = null;
         var _loc2_:CharEntity = null;
         super.doInAdvance(param1);
         if(lastState == "skill3" && this.CurrentState != "skill3")
         {
            lastState = null;
            this.CanAI = true;
            this.StartCurrentAI();
         }
         if(this.otherChar)
         {
            if(this.otherChar.CurrentState != "skill3")
            {
               this.otherChar.CanAI = true;
               this.otherChar.StartCurrentAI();
               this.otherChar = null;
            }
            if(this.isDie)
            {
               if(this.otherChar)
               {
                  this.otherChar.CanAI = true;
               }
            }
         }
         if(_skill3Time > 0)
         {
            _skill3Time -= param1;
            if(_skill3Time <= 0)
            {
               _skill3Time = _skill3ToalTime;
               _loc3_ = BattleModelManager.getIns().getEntityByCharId(_skill3OtherMid);
               if(_loc3_)
               {
                  this.CanAI = false;
                  clearStiffTimer();
                  this.PauseCurrentAI();
                  this.ClearCurrentAI();
                  this.ToIdle();
                  ToAttack("skill3");
                  _loc2_ = _loc3_.getComponent(CharEntity) as CharEntity;
                  if(_loc2_)
                  {
                     _loc2_.CanAI = false;
                     _loc2_.clearStiffTimer();
                     _loc2_.PauseCurrentAI();
                     _loc2_.ClearCurrentAI();
                     _loc2_.ToIdle();
                     _loc2_.ToAttack("skill3");
                     this.otherChar = _loc2_;
                  }
                  this.lastState = "skill3";
               }
            }
         }
         check();
      }
      
      private function check() : void
      {
         var _loc4_:GameObject = null;
         var _loc6_:int = 0;
         var _loc1_:GameObject = null;
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc5_:Object = this.manConfig.custom.logic;
         if(!_loc5_ || !_check)
         {
            return;
         }
         if(!otherBoss)
         {
            _loc4_ = BattleModelManager.getIns().getEntityByCharId(_loc5_.otherMid);
            if(_loc4_)
            {
               otherBoss = _loc4_.getComponent(CharEntity) as CharEntity;
            }
         }
         if(otherBoss)
         {
            if(otherBoss.isDie || this.isDie)
            {
               _loc6_ = 0;
               while(_loc6_ < _loc5_.removeWalls.length)
               {
                  _loc1_ = GameObject.FindGameObjectByName(_loc5_.removeWalls[_loc6_]);
                  _loc1_.Destroy();
                  _loc6_++;
               }
               _check = false;
            }
            else
            {
               if(!_loc5_.rangeRects)
               {
                  _loc5_.rangeRects = [];
                  _loc3_ = 0;
                  while(_loc3_ < _loc5_.ranges.length)
                  {
                     _loc2_ = _loc5_.ranges[_loc3_];
                     _loc5_.rangeRects.push(new Rectangle(_loc2_[0],_loc2_[1],_loc2_[2],_loc2_[3]));
                     _loc3_++;
                  }
               }
               checkRange([this,otherBoss],_loc5_.rangeRects);
            }
         }
      }
      
      private function checkRange(param1:Array, param2:Array) : void
      {
         var _loc5_:int = 0;
         var _loc3_:CharEntity = null;
         var _loc4_:Rectangle = null;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc3_ = param1[_loc5_];
            _loc4_ = param2[_loc5_];
            if(_loc3_.GetIsInAttackIng() == false)
            {
               if(_loc4_.contains(_loc3_.GetPosition().x,_loc3_.GetPosition().y) == false)
               {
                  _loc3_.gameObject.setPositionXY(_loc4_.x + _loc4_.width / 2,_loc4_.y + _loc4_.height / 2);
               }
            }
            _loc5_++;
         }
      }
      
      override public function GetChildNum() : int
      {
         var _loc2_:Array = getChildArr();
         return int(_loc2_[0]);
      }
      
      private function getChildArr() : Array
      {
         var _loc6_:int = 0;
         var _loc1_:GameObject = null;
         var _loc5_:ManEntity = null;
         var _loc3_:int = 0;
         var _loc4_:Array = [];
         var _loc2_:Vector.<GameObject> = GameFrame.battleModelManager.getCamp2();
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc6_];
            if(_loc1_)
            {
               _loc5_ = _loc1_.getComponent(ManEntity) as ManEntity;
               if(_loc5_ && _loc5_.isDie == false)
               {
                  if(this.manConfig.custom.getChildNumMids.indexOf(_loc5_.userVo && _loc5_.userVo.configVo.id) > -1)
                  {
                     _loc3_++;
                     _loc4_.push(_loc5_);
                  }
               }
            }
            _loc6_++;
         }
         return [_loc3_,_loc4_];
      }
   }
}

