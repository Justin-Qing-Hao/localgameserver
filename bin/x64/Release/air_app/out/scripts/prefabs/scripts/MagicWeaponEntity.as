package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.steering.CarBase;
   import com.wdcgame.utils.Vector2D;
   import com.ywxgame.models.manager.MagicweaponManager;
   import models.managers.ModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponEffectVo;
   import models.vo.module.MagicweaponVo;
   import models.vo.players.ItemVo;
   import xingdou.MazePropVO;
   
   public class MagicWeaponEntity extends ManEntity
   {
      
      protected var _par:GameObject;
      
      protected var _car:CarBase;
      
      protected var _curCd:Number = 0;
      
      private var _totalCd:int = -1;
      
      public var parUserVo:UserVO;
      
      protected var magicItemVo:ItemVo;
      
      private var levp:LevelParam;
      
      private var distance:int;
      
      public var hided:Boolean = false;
      
      private var _currentDir:Vector2D;
      
      private var _isPause:Boolean;
      
      protected var _isInTown:Boolean;
      
      private var _mobj:Object;
      
      private var mweaponEffectVo:MagicweaponEffectVo;
      
      private var mweaponEffectConfigs:Object = ItemVoManager.getIns().getConfigJsonByName("MagicweaponEffect");
      
      public function MagicWeaponEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int, param7:ItemVo, param8:LevelParam = null)
      {
         this.levp = param8;
         this.magicItemVo = param7;
         var _loc9_:MagicweaponEffectVo = MagicweaponManager.getIns().getPassivityEffect(magicItemVo);
         this.mweaponEffectVo = _loc9_;
         super(param1,param2,param3,param4,param5,param6);
      }
      
      public function get isPause() : Boolean
      {
         return _isPause;
      }
      
      public function set isPause(param1:Boolean) : void
      {
         _isPause = param1;
      }
      
      public function get totalCd() : int
      {
         return _totalCd;
      }
      
      public function getFollowParentGameObject() : GameObject
      {
         return _par;
      }
      
      public function Follow(param1:UserVO) : void
      {
         this.parUserVo = param1;
         var _loc2_:GameObject = GameFrame.battleModelManager.getEntityByUservoId(param1.Id);
         distance = -100;
         if(!_loc2_)
         {
            _loc2_ = GameObject.FindGameObjectByName(param1.userId + "_" + param1.ps);
         }
         if(_loc2_)
         {
            distance = _loc2_.getComponent(RoleTownEntity) ? -50 : -100;
         }
         _par = _loc2_;
         this.gameObject.parentGameObject = _par;
      }
      
      public function setNewPos(param1:int, param2:int) : void
      {
         this.gameObject.setPosition(new Vector2D(param1,param2));
         this._car.Position.setXY(param1,param2);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc2_:Vector2D = null;
         super.doInAdvance(param1);
         if(_isPause)
         {
            return;
         }
         Follow(parUserVo);
         if(_par)
         {
            _loc3_ = Vector2D.getV2(_par.Position.x,_par.Position.y);
            _loc3_.x += _par.DirectionX * distance;
            _car.arrive(_loc3_);
            _car.advanceTime(param1);
            _loc4_ = this._body.Velocity;
            _loc2_ = GameFrame.normalToBodyVelocityWeak(_car.Velocity.x,_car.Velocity.y);
            _loc4_.setXY(_loc2_.x,_loc2_.y);
            this._body.Velocity = _loc4_;
            _loc2_.setXY(_par.DirectionX,_par.DirectionY);
            this.gameObject.SetDirection(_loc2_);
            _loc2_.dispose();
            _loc3_.dispose();
         }
         else
         {
            this.gameObject.visible = false;
            this._body.Velocity = Vector2D.zero;
         }
         _curCd -= param1;
         _curCd = Math.round(_curCd * 10000) / 10000;
         magicItemVo.cd -= param1;
         if(_curCd < 0)
         {
            _curCd = 0;
            magicItemVo.cd = 0;
            if(_par)
            {
               this.gameObject.visible = true;
            }
            onCdOK();
         }
         else
         {
            this.gameObject.visible = false;
         }
         if(hided || _par && _par.visible == false)
         {
            this.gameObject.visible = false;
         }
         this.checkPassive(param1);
      }
      
      protected function onCdOK() : void
      {
      }
      
      private function checkPassive(param1:Number) : void
      {
         var _loc4_:Object = null;
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         var _loc2_:int = 0;
         var _loc3_:MazePropVO = null;
         _loc3_ = null;
         if(mweaponEffectConfigs && mweaponEffectVo && mweaponEffectVo.triggerWay == 3 && !_isInTown)
         {
            if(!this._mobj)
            {
               _loc4_ = mweaponEffectConfigs[mweaponEffectVo.id];
               this._mobj = {};
               for(var _loc6_:String in _loc4_)
               {
                  this._mobj[_loc6_] = _loc4_[_loc6_];
               }
               this._mobj.param = JSON.parse(this._mobj.param);
            }
            if(this._mobj)
            {
               _loc7_ = 0;
               while(_loc7_ < this._mobj.param.triggers.length)
               {
                  _loc5_ = this._mobj.param.triggers[_loc7_];
                  if(!_loc5_.hasOwnProperty("curTrigger"))
                  {
                     _loc5_.curTrigger = 0;
                  }
                  _loc2_ = parUserVo.getMagicTriggerCount(mweaponEffectConfigs);
                  _loc5_.curTrigger = _loc2_;
                  if(!(_loc5_.curTrigger >= _loc5_.triggerMax && _loc5_.triggerMax > 0))
                  {
                     if(_loc5_.type == "lessthanHP")
                     {
                        if(this.parUserVo && this.parUserVo.isDie == false && this.parUserVo.hp / this.parUserVo.hpMax <= _loc5_.lessthanHPRatio)
                        {
                           _loc5_.curTrigger++;
                           parUserVo.addMagicTrigger(mweaponEffectConfigs);
                           _loc3_ = new MazePropVO();
                           _loc3_.type = "mazeProp";
                           _loc3_.useCount = 0;
                           _loc3_.totalCount = 0;
                           _loc3_.amount = 1;
                           _loc3_.config = mweaponEffectVo;
                           _loc3_.totalCount = 0;
                           MagicweaponManager.getIns().createMazeBattleItem(_loc3_,parUserVo);
                           MagicweaponManager.getIns().createMazeBattleBuff(_loc3_,parUserVo,_loc5_.type);
                        }
                     }
                     else if(_loc5_.type == "do1Second")
                     {
                        if(!_loc5_.hasOwnProperty("currCd"))
                        {
                           _loc5_.currCd = _loc5_.cd;
                        }
                        _loc5_.currCd -= param1;
                        if(_loc5_.currCd <= 0)
                        {
                           if(this.parUserVo && this.parUserVo.isDie == false)
                           {
                              _loc5_.curTrigger++;
                              _loc5_.currCd = _loc5_.cd;
                              parUserVo.addMagicTrigger(mweaponEffectConfigs);
                              _loc3_ = new MazePropVO();
                              _loc3_.type = "mazeProp";
                              _loc3_.useCount = 0;
                              _loc3_.totalCount = 0;
                              _loc3_.amount = 1;
                              _loc3_.config = mweaponEffectVo;
                              _loc3_.totalCount = 0;
                              MagicweaponManager.getIns().createMazeBattleItem(_loc3_,parUserVo);
                              MagicweaponManager.getIns().createMazeBattleBuff(_loc3_,parUserVo,_loc5_.type);
                           }
                        }
                     }
                  }
                  _loc7_++;
               }
            }
         }
      }
      
      override public function GetRunSpeed() : Number
      {
         return 0;
      }
      
      override public function GetWalkSpeed() : Number
      {
         return 0;
      }
      
      override public function Awake() : void
      {
         var _loc7_:Object = null;
         var _loc6_:MazePropVO = null;
         var _loc3_:Vector.<BuffConfigVO> = undefined;
         var _loc9_:int = 0;
         var _loc1_:Number = NaN;
         super.Awake();
         _car = new CarBase();
         _car.MaxSpeed = 300;
         _car.Position = this.gameObject.Position.clone();
         _car.Velocity = new Vector2D(10,0);
         _car.MaxForce = 20;
         _car.arrivalDistance = 100;
         var _loc8_:SkillConfigVO = this.getSkillConfigVo("skill1");
         if(_loc8_.cd.length < 2)
         {
            throw new NullError("找不到" + _loc8_.name + "CD[1]");
         }
         _totalCd = _loc8_.cd[1];
         var _loc5_:Number = 1;
         if(magicItemVo.fiveElements.indexOf("2") > -1)
         {
            _loc5_ = 0.67;
         }
         _totalCd *= _loc5_;
         if(this.levp && this.levp.Config.isTown)
         {
            this._animator.Display.scaleX = this._animator.Display.scaleY = 0.765;
            _isInTown = true;
         }
         this.levp = null;
         var _loc2_:MagicweaponEffectVo = MagicweaponManager.getIns().getPassivityEffect(magicItemVo);
         var _loc4_:Object = ItemVoManager.getIns().getConfigJsonByName("MagicweaponEffect");
         if(_loc4_ && _loc2_ && _loc2_.triggerWay == 0)
         {
            _loc7_ = _loc4_[_loc2_.id];
            if(_loc7_)
            {
               _loc6_ = new MazePropVO();
               _loc6_.type = "mazeProp";
               _loc6_.useCount = 0;
               _loc6_.totalCount = 0;
               _loc6_.amount = 1;
               _loc6_.config = _loc2_;
               _loc6_.totalCount = 0;
               MagicweaponManager.getIns().createMazeBattleItem(_loc6_,null);
               _loc3_ = MagicweaponManager.getIns().getBattleBuffs(_loc6_,-1,"appear",-1);
               _loc9_ = 0;
               while(_loc9_ < _loc3_.length)
               {
                  if(_loc3_[_loc9_].type == 97)
                  {
                     _loc1_ = _loc3_[_loc9_].id;
                     BuffManager.getIns().createBuffs(_loc1_,this,this,null,null);
                  }
                  _loc9_++;
               }
            }
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc3_:MagicweaponVo = null;
         var _loc10_:SkillConfigVO = null;
         var _loc4_:MagicweaponEffectVo = null;
         var _loc5_:Object = null;
         var _loc9_:Object = null;
         var _loc7_:MazePropVO = null;
         var _loc6_:* = null;
         var _loc8_:CharEntity = null;
         if(canRelease())
         {
            _loc3_ = ModelManager.getMagicWeaponConfigVO(magicItemVo.id);
            _currentDir = this.GetDirection().clone();
            if(_loc3_.toAttackUseRolePos == 1)
            {
               this.gameObject.setPosition(this._par.gameObject.Position.clone());
               _car.Position = this.gameObject.Position.clone();
            }
            _loc10_ = this.getSkillConfigVo("skill1");
            _loc10_.curCd = 0;
            super.ToAttack(param1,param2);
            _curCd = _totalCd;
            magicItemVo.cd = _curCd;
            onRleaseSkill(_loc10_);
            if(this.userVo.isMe == 1)
            {
               GameFrame.battleModelManager.addUseMagicWeaponCnt(1);
            }
            _loc4_ = MagicweaponManager.getIns().getPassivityEffect(magicItemVo);
            _loc5_ = ItemVoManager.getIns().getConfigJsonByName("MagicweaponEffect");
            if(_loc5_ && _loc4_ && _loc4_.triggerWay == 1)
            {
               _loc9_ = _loc5_[_loc4_.id];
               if(_loc9_)
               {
                  _loc7_ = new MazePropVO();
                  _loc7_.type = "mazeProp";
                  _loc7_.useCount = 0;
                  _loc7_.totalCount = 0;
                  _loc7_.amount = 1;
                  _loc7_.config = _loc4_;
                  _loc7_.totalCount = 0;
                  _loc6_ = parUserVo;
                  if(this._par)
                  {
                     _loc8_ = this._par.getComponent(CharEntity) as CharEntity;
                     if(_loc8_)
                     {
                        _loc6_ = _loc8_.userVo as UserVO || _loc6_;
                     }
                  }
                  MagicweaponManager.getIns().createMazeBattleItem(_loc7_,_loc6_);
                  MagicweaponManager.getIns().createMazeBattleBuff(_loc7_,_loc6_);
               }
            }
         }
      }
      
      protected function onRleaseSkill(param1:SkillConfigVO) : void
      {
      }
      
      override protected function getAttackDir() : Number
      {
         if(magicItemVo.id == 130050001)
         {
            return this._currentDir.x;
         }
         return super.getAttackDir();
      }
      
      override protected function getAttackFromDir(param1:Vector2D) : Vector2D
      {
         if(magicItemVo.id == 130050001)
         {
            param1.x = _currentDir.x;
            return param1;
         }
         return super.getAttackFromDir(param1);
      }
      
      public function canRelease() : Boolean
      {
         return _curCd == 0;
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         _par = null;
         _currentDir = null;
         _car = null;
         magicItemVo = null;
         mweaponEffectVo = null;
         mweaponEffectConfigs = null;
         parUserVo = null;
      }
      
      public function resetTriggerCout() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         if(this._mobj)
         {
            _loc2_ = 0;
            while(_loc2_ < this._mobj.param.triggers.length)
            {
               _loc1_ = this._mobj.param.triggers[_loc2_];
               _loc1_.curTrigger = 0;
               _loc2_++;
            }
         }
      }
      
      public function getFly() : Number
      {
         return 0;
      }
      
      override protected function createBaiTiEffect(param1:Number) : void
      {
      }
      
      override protected function createDuEffect(param1:Number) : void
      {
      }
      
      override protected function createHideEffect(param1:Number) : void
      {
      }
      
      override protected function createWuDiEffect(param1:Number) : void
      {
      }
   }
}

