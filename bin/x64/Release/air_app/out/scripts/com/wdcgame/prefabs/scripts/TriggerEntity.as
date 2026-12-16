package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.ui.Camera2;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.utils.getDefinitionByName;
   import prefabs.scripts.ManEntity;
   
   public class TriggerEntity extends ComponentBase
   {
      
      protected var _objectVo:ObjectVO;
      
      protected var body:IComponent;
      
      protected var _enters:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var deleteByStageClear:Boolean;
      
      private var deleteByShowStageClear:Boolean;
      
      private var whoTriggerTags:Array;
      
      private var enterVisible:Array;
      
      private var exitInVisible:Array;
      
      private var _isEntering:Boolean;
      
      private var deleteByShowStageWin:Boolean;
      
      private var whoTriggerIds:Array;
      
      private var whoTriggerPosTag:Array;
      
      private var _checkcb:Array = [];
      
      private var _checkFrame:int;
      
      private var stayTime:Number;
      
      private var _enterTime:Number = 0;
      
      private var _currCb:Collision2D;
      
      public function TriggerEntity(param1:ObjectVO)
      {
         super();
         this._objectVo = param1;
      }
      
      public function get objectVo() : ObjectVO
      {
         return _objectVo;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         deleteByStageClear = false;
         if(this.objectVo.properties.hasOwnProperty("deleteByStageClear"))
         {
            deleteByStageClear = true;
         }
         deleteByShowStageClear = false;
         if(this.objectVo.properties.hasOwnProperty("deleteByShowStageClear"))
         {
            deleteByShowStageClear = true;
         }
         deleteByShowStageWin = false;
         if(this.objectVo.properties.hasOwnProperty("deleteByShowStageWin"))
         {
            deleteByShowStageWin = true;
         }
         this.whoTriggerTags = String(this._objectVo.properties.whoTriggerTag).split(";");
         if(this.objectVo.properties.hasOwnProperty("enterVisible"))
         {
            enterVisible = this.objectVo.properties["enterVisible"].split(";");
         }
         if(this.objectVo.properties.whoTriggerIds)
         {
            this.whoTriggerIds = String(this._objectVo.properties.whoTriggerIds).split(";");
         }
         if(this.objectVo.properties.whoTriggerPosTag)
         {
            this.whoTriggerPosTag = String(this._objectVo.properties.whoTriggerPosTag).split(";");
         }
         if(this.objectVo.properties.hasOwnProperty("exitInVisible"))
         {
            exitInVisible = this.objectVo.properties["exitInVisible"].split(";");
         }
         stayTime = this._objectVo.properties.stayTime || 0;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.doInAdvance(param1);
         if(this.deleteByStageClear)
         {
            if(GameFrame.battleModelManager.getBossDead())
            {
               gameObject.FlagDelete();
            }
         }
         if(this.deleteByShowStageClear)
         {
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isShowStageClear)
            {
               this.onDeleteByShowStageClear();
               gameObject.FlagDelete();
            }
         }
         if(this.deleteByShowStageWin)
         {
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isWin)
            {
               this.onDeleteByShowStageWin();
               gameObject.FlagDelete();
            }
         }
         if(enterVisible || exitInVisible)
         {
            visibleObject(_isEntering);
         }
         if(this._checkcb.length > 0)
         {
            this._checkFrame++;
            if(this._checkFrame >= 2)
            {
               this._checkFrame = 0;
               _loc2_ = 0;
               while(_loc2_ < this._checkcb.length)
               {
                  this.OnSensorEnter(this._checkcb[_loc2_]);
                  _loc2_++;
               }
            }
         }
         if(_isEntering)
         {
            _enterTime += param1;
            if(_enterTime >= stayTime && stayTime > 0)
            {
               this.toTrigger(this._currCb);
               _enterTime = NaN;
            }
         }
         else
         {
            _enterTime = 0;
         }
      }
      
      private function toTrigger(param1:Collision2D) : void
      {
         var _loc16_:Array = null;
         var _loc9_:String = null;
         var _loc13_:GameObject = null;
         _loc16_ = null;
         _loc9_ = null;
         _loc13_ = null;
         var _loc17_:Array = null;
         var _loc6_:int = 0;
         var _loc11_:String = null;
         var _loc8_:Array = null;
         _loc13_ = null;
         var _loc2_:Animator = null;
         var _loc18_:Array = null;
         _loc9_ = null;
         _loc13_ = null;
         _loc9_ = null;
         _loc13_ = null;
         var _loc12_:PlatformEntity = null;
         var _loc14_:Number = NaN;
         var _loc3_:CharEntity = null;
         _loc17_ = null;
         _loc6_ = 0;
         _loc11_ = null;
         _loc8_ = null;
         _loc13_ = null;
         var _loc4_:CharEntity = null;
         var _loc15_:Array = null;
         var _loc5_:int = 0;
         _loc13_ = null;
         var _loc10_:KeyTriggerEntity = null;
         var _loc7_:int = 0;
         if(this._objectVo.properties.hasOwnProperty("triggerNames"))
         {
            _loc16_ = this._objectVo.properties["triggerNames"].split(";");
            _loc7_ = 0;
            while(_loc7_ < _loc16_.length)
            {
               _loc9_ = _loc16_[_loc7_];
               _loc13_ = GameObject.FindGameObjectByName(_loc9_);
               if(_loc13_)
               {
                  _loc13_.TriggerIn(this.gameObject);
               }
               inTriggerTargetName(_loc9_);
               _loc7_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("triggerPlayNames"))
         {
            _loc16_ = this._objectVo.properties["triggerPlayNames"].split(";");
            _loc7_ = 0;
            while(_loc7_ < _loc16_.length)
            {
               _loc9_ = _loc16_[_loc7_];
               _loc13_ = GameObject.FindGameObjectByName(_loc9_);
               if(_loc13_)
               {
                  _loc13_.TriggerIn(this.gameObject);
               }
               inTriggerTargetName(_loc9_);
               _loc7_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("triggerNamesToPlay"))
         {
            _loc17_ = this._objectVo.properties.triggerNamesToPlay.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc17_.length)
            {
               _loc11_ = _loc17_[_loc6_];
               _loc8_ = _loc11_.split("-");
               _loc13_ = GameObject.FindGameObjectByName(_loc8_[0]);
               if(_loc13_)
               {
                  _loc2_ = _loc13_.getComponent(Animator) as Animator;
                  if(_loc2_)
                  {
                     _loc2_.Play(_loc8_[1]);
                  }
               }
               _loc6_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("activeNames"))
         {
            _loc18_ = this._objectVo.properties["activeNames"].split(";");
            _loc7_ = 0;
            while(_loc7_ < _loc18_.length)
            {
               _loc9_ = _loc18_[_loc7_];
               _loc13_ = GameObject.FindGameObjectByName(_loc9_);
               if(_loc13_)
               {
                  _loc13_.active = !_loc13_.active;
               }
               _loc7_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("onOffPlatform"))
         {
            _loc9_ = this._objectVo.properties.onOffPlatform;
            _loc13_ = GameObject.FindGameObjectByName(_loc9_);
            if(_loc13_)
            {
               _loc12_ = _loc13_.getComponent(PlatformEntity) as PlatformEntity;
               if(_loc12_)
               {
                  _loc12_.on();
               }
            }
         }
         if(this._objectVo.properties.hasOwnProperty("jumpSpeed"))
         {
            _loc14_ = Number(this._objectVo.properties.jumpSpeed);
            _loc3_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
            if(_loc3_)
            {
               _loc3_.SetBodyVelocity(0,_loc14_);
            }
            if(this._objectVo.properties.hasOwnProperty("triggerNamesToPlayAc"))
            {
               _loc17_ = this._objectVo.properties.triggerNamesToPlayAc.split(";");
               _loc6_ = 0;
               while(_loc6_ < _loc17_.length)
               {
                  _loc11_ = _loc17_[_loc6_];
                  _loc8_ = _loc11_.split("-");
                  _loc13_ = GameObject.FindGameObjectByName(_loc8_[0]);
                  if(_loc13_)
                  {
                     _loc4_ = _loc13_.getComponent(CharEntity) as CharEntity;
                     if(_loc4_)
                     {
                        _loc4_.ToPlay(_loc8_[1]);
                     }
                  }
                  _loc6_++;
               }
            }
         }
         if(this._objectVo.properties.hasOwnProperty("triggerKeyW"))
         {
            _loc15_ = this._objectVo.properties.triggerKeyW.split(";");
            _loc5_ = 0;
            while(_loc5_ < _loc15_.length)
            {
               _loc13_ = GameObject.FindGameObjectByName(_loc15_[_loc5_]);
               if(_loc13_)
               {
                  _loc10_ = _loc13_.getComponent(KeyTriggerEntity) as KeyTriggerEntity;
                  if(_loc10_)
                  {
                     _loc10_.TotriggerKeyW();
                  }
               }
               _loc5_++;
            }
         }
      }
      
      private function delayActive(param1:String) : void
      {
         var _loc2_:GameObject = GameObject.FindGameObjectByName(param1);
         if(_loc2_)
         {
            _loc2_.active = !_loc2_.active;
         }
      }
      
      protected function onDeleteByShowStageWin() : void
      {
      }
      
      protected function onDeleteByShowStageClear() : void
      {
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc12_:int = 0;
         var _loc3_:Boolean = false;
         var _loc11_:int = 0;
         var _loc5_:CharEntity = null;
         var _loc10_:ManEntity = null;
         var _loc14_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc15_:GameObject = null;
         var _loc4_:RigidBody = null;
         var _loc7_:Array = null;
         var _loc8_:String = null;
         var _loc6_:* = undefined;
         var _loc9_:Vector.<UserVOBase> = undefined;
         var _loc2_:GameObject = null;
         super.OnSensorEnter(param1);
         if(this._objectVo.properties.hasOwnProperty("hasCondition") && this._objectVo.properties["hasCondition"])
         {
            return;
         }
         if(param1.body == this.body)
         {
            if(param1.otherBody && param1.otherBody.noTrigger)
            {
               return;
            }
            _loc12_ = 0;
            _loc3_ = false;
            _loc11_ = 0;
            while(_loc11_ < whoTriggerTags.length)
            {
               if(param1.otherGameObject.tags.indexOf(whoTriggerTags[_loc11_]) > -1)
               {
                  _loc3_ = true;
                  _loc5_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                  if(_loc5_ && _loc5_.userVo.isRobot)
                  {
                     _loc3_ = false;
                  }
                  if(param1.otherGameObject.tag == "skill")
                  {
                     _loc3_ = false;
                  }
               }
               _loc11_++;
            }
            _loc10_ = param1.otherGameObject.getComponent(ManEntity) as ManEntity;
            if(this.whoTriggerIds)
            {
               if(_loc10_ && _loc10_.manConfig)
               {
                  _loc3_ = this.whoTriggerIds.indexOf(_loc10_.manConfig.id.toString()) > -1;
               }
            }
            if(_loc3_ && this.whoTriggerPosTag)
            {
               if(_loc10_ && _loc10_.userVo)
               {
                  _loc3_ = this.whoTriggerPosTag.indexOf(_loc10_.userVo.teamPs) > -1;
               }
            }
            if(_loc3_)
            {
               if(this.objectVo.properties.hasOwnProperty("checkIsOnGround"))
               {
                  _loc15_ = GameObject.FindGameObjectByName(this.objectVo.properties.checkIsOnGround);
                  if(_loc15_)
                  {
                     _loc4_ = _loc15_.getComponent(RigidBody) as RigidBody;
                     if(_loc10_.currStandBody != _loc4_.body)
                     {
                        this.check2Frame(param1,true);
                        return;
                     }
                  }
               }
               this.check2Frame(param1,false);
               whoEnter(param1.otherGameObject);
               if(this.objectVo.properties.enterExecute)
               {
                  _loc7_ = this.objectVo.properties.enterExecute.split("-");
                  _loc8_ = _loc7_[0];
                  _loc6_ = this.gameObject.getComponent(getDefinitionByName(_loc8_) as Class);
                  if(_loc6_)
                  {
                     _loc6_.enterExecute(param1.otherGameObject,_loc7_);
                  }
               }
               _enters.push(param1.otherGameObject);
               if(this.objectVo.properties.hasOwnProperty("allIn"))
               {
                  if(this.objectVo.properties["allIn"])
                  {
                     _loc9_ = GameFrame.battleModelManager.levelInfo.users;
                     _loc12_ = 0;
                     while(_loc12_ < _loc9_.length)
                     {
                        if(!(!_loc9_[_loc12_] || _loc9_[_loc12_].isNotJoinBattle))
                        {
                           _loc2_ = GameFrame.battleModelManager.getEntityByUservoId(_loc9_[_loc12_].Id);
                           if(_loc2_ && _enters.indexOf(_loc2_) < 0)
                           {
                              return;
                           }
                        }
                        _loc12_++;
                     }
                  }
               }
               onEnter();
               this._currCb = param1;
               if(this.stayTime === 0)
               {
                  this.toTrigger(param1);
               }
            }
         }
      }
      
      private function check2Frame(param1:Collision2D, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Collision2D = null;
         if(param2)
         {
            if(this._checkcb.indexOf(param1) == -1)
            {
               this._checkcb.push(param1);
            }
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < this._checkcb.length)
            {
               _loc3_ = this._checkcb[_loc4_];
               if(_loc3_.otherGameObject = param1.otherGameObject)
               {
                  this._checkcb.splice(_loc4_,1);
                  break;
               }
               _loc4_++;
            }
         }
      }
      
      protected function whoEnter(param1:GameObject) : void
      {
      }
      
      protected function whoExit(param1:GameObject) : void
      {
      }
      
      protected function inTriggerTargetName(param1:String) : void
      {
      }
      
      protected function outTriggerTargetName(param1:String) : void
      {
      }
      
      protected function onEnter() : void
      {
         var _loc9_:String = null;
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc8_:String = null;
         var _loc12_:GameObject = null;
         _loc9_ = null;
         _loc4_ = null;
         _loc6_ = 0;
         var _loc10_:Array = null;
         _loc8_ = null;
         var _loc13_:Number = NaN;
         _loc12_ = null;
         _loc4_ = null;
         var _loc11_:Vector2D = null;
         var _loc1_:Number = NaN;
         var _loc2_:Boolean = false;
         var _loc14_:Vector.<UserVOBase> = undefined;
         var _loc5_:int = 0;
         var _loc7_:GameObject = null;
         _loc9_ = null;
         _loc4_ = null;
         _loc6_ = 0;
         var _loc3_:LevelConfigVO = null;
         if(this._objectVo.properties.deleteAfterEnter)
         {
            this.gameObject.Destroy();
         }
         if(this._objectVo.properties.hasOwnProperty("onDeleteDelotherNames"))
         {
            _loc9_ = this._objectVo.properties.onDeleteDelotherNames;
            _loc4_ = _loc9_.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc8_ = _loc4_[_loc6_];
               _loc12_ = GameObject.FindGameObjectByName(_loc8_);
               if(_loc12_)
               {
                  _loc12_.Destroy();
               }
               else
               {
                  SimpleTextLog.getIns().log2("onDeleteDelotherNames找不到=" + _loc8_);
               }
               _loc6_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("onDeleteDelotherDelayNames"))
         {
            _loc9_ = this._objectVo.properties.onDeleteDelotherDelayNames;
            _loc4_ = _loc9_.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc10_ = _loc4_[_loc6_].split("-");
               _loc8_ = _loc10_[0];
               _loc13_ = Number(_loc10_[1]);
               _loc12_ = GameObject.FindGameObjectByName(_loc8_);
               GameFrame.juggler.delayCall(_loc12_.Destroy,_loc13_);
               _loc6_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("afterDeadCameraLookAt"))
         {
            _loc4_ = String(this._objectVo.properties["afterDeadCameraLookAt"]).split(";");
            _loc11_ = Vector2D.weak(_loc4_[0],_loc4_[1]);
            _loc1_ = 0;
            if(_loc4_.length > 4)
            {
               _loc1_ = Number(_loc4_[4]);
            }
            GameFrame.juggler.delayCall(Camera2.Ins.LookAt,_loc1_,_loc11_,_loc4_[2],_loc4_[3]);
            if(this._objectVo.properties.hasOwnProperty("enterCanOperate"))
            {
               _loc2_ = Boolean(this._objectVo.properties["enterCanOperate"]);
               _loc14_ = GameFrame.battleModelManager.levelInfo.users;
               _loc5_ = 0;
               while(_loc5_ < _loc14_.length)
               {
                  if(_loc14_[_loc5_])
                  {
                     if(!_loc14_[_loc5_].isNotJoinBattle)
                     {
                        _loc7_ = GameFrame.battleModelManager.getEntityByUserVo(_loc14_[_loc5_]);
                        if(_loc7_)
                        {
                           _loc7_.canOperate = _loc2_;
                        }
                     }
                  }
                  _loc5_++;
               }
            }
            if(this._objectVo.properties.hasOwnProperty("delayCanOperate"))
            {
               GameFrame.juggler.delayCall(this.onDelayCanOperate,this._objectVo.properties["delayCanOperate"]);
            }
         }
         if(this._objectVo.properties.hasOwnProperty("deleteRevivePoint"))
         {
            _loc9_ = this._objectVo.properties.deleteRevivePoint;
            _loc4_ = _loc9_.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc3_ = GameFrame.battleModelManager.levelInfo.Config;
               if(_loc3_)
               {
                  _loc3_.removeResurrectionPoint(_loc4_[_loc6_]);
               }
               _loc6_++;
            }
         }
         _isEntering = true;
      }
      
      private function onDelayCanOperate() : void
      {
         var _loc4_:int = 0;
         var _loc1_:GameObject = null;
         var _loc2_:Boolean = true;
         var _loc3_:Vector.<UserVOBase> = GameFrame.battleModelManager.levelInfo.users;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_])
            {
               if(!_loc3_[_loc4_].isNotJoinBattle)
               {
                  _loc1_ = GameFrame.battleModelManager.getEntityByUserVo(_loc3_[_loc4_]);
                  if(_loc1_)
                  {
                     _loc1_.canOperate = _loc2_;
                  }
               }
            }
            _loc4_++;
         }
      }
      
      public function TriggerEnter() : void
      {
         var _loc3_:Array = null;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc4_:int = 0;
         if(this._objectVo.properties.hasOwnProperty("triggerNames"))
         {
            _loc3_ = this._objectVo.properties["triggerNames"].split(";");
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc1_ = _loc3_[_loc4_];
               _loc2_ = GameObject.FindGameObjectByName(_loc1_);
               if(_loc2_)
               {
                  _loc2_.TriggerIn(this.gameObject);
               }
               inTriggerTargetName(_loc1_);
               _loc4_++;
            }
         }
         this.onEnter();
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc3_:Boolean = false;
         var _loc10_:int = 0;
         var _loc9_:ManEntity = null;
         var _loc11_:int = 0;
         var _loc6_:Number = NaN;
         var _loc4_:int = 0;
         var _loc8_:Array = null;
         var _loc12_:int = 0;
         var _loc2_:String = null;
         var _loc7_:GameObject = null;
         _loc2_ = null;
         _loc7_ = null;
         var _loc5_:PlatformEntity = null;
         super.OnSensorExit(param1);
         if(this._objectVo.properties.hasOwnProperty("hasCondition") && this._objectVo.properties["hasCondition"])
         {
            return;
         }
         if(param1.body == this.body)
         {
            if(param1.otherBody && param1.otherBody.noTrigger)
            {
               return;
            }
            _loc3_ = false;
            _loc10_ = 0;
            while(_loc10_ < whoTriggerTags.length)
            {
               if(param1.otherGameObject.tags.indexOf(whoTriggerTags[_loc10_]) > -1)
               {
                  _loc3_ = true;
               }
               _loc10_++;
            }
            _loc9_ = param1.otherGameObject.getComponent(ManEntity) as ManEntity;
            if(this.whoTriggerIds)
            {
               _loc11_ = 0;
               while(_loc11_ < this.whoTriggerIds.length)
               {
                  if(_loc9_ && _loc9_.manConfig)
                  {
                     _loc3_ = this.whoTriggerIds.indexOf(_loc9_.manConfig.id) > -1;
                  }
                  _loc11_++;
               }
            }
            if(_loc3_ && this.whoTriggerPosTag)
            {
               if(_loc9_ && _loc9_.userVo)
               {
                  _loc3_ = this.whoTriggerPosTag.indexOf(_loc9_.userVo.teamPs) > -1;
               }
            }
            if(_loc3_)
            {
               this.check2Frame(param1,false);
               _loc4_ = _enters.indexOf(param1.otherGameObject);
               _enters.splice(_loc4_,1);
               whoExit(param1.otherGameObject);
               if(this._objectVo.properties.hasOwnProperty("noManExit"))
               {
                  if(this._objectVo.properties["noManExit"] == true && _enters.length > 0)
                  {
                     return;
                  }
               }
               _isEntering = false;
               if(this._objectVo.properties.hasOwnProperty("triggerNames"))
               {
                  _loc8_ = this._objectVo.properties["triggerNames"].split(";");
                  _loc12_ = 0;
                  while(_loc12_ < _loc8_.length)
                  {
                     _loc2_ = _loc8_[_loc12_];
                     _loc7_ = GameObject.FindGameObjectByName(_loc2_);
                     if(_loc7_)
                     {
                        _loc7_.TriggerOut(this.gameObject);
                     }
                     outTriggerTargetName(_loc2_);
                     _loc12_++;
                  }
               }
               if(this._objectVo.properties.hasOwnProperty("onOffPlatform"))
               {
                  _loc2_ = this._objectVo.properties.onOffPlatform;
                  _loc7_ = GameObject.FindGameObjectByName(_loc2_);
                  if(_loc7_)
                  {
                     _loc5_ = _loc7_.getComponent(PlatformEntity) as PlatformEntity;
                     if(_loc5_)
                     {
                        _loc5_.off();
                     }
                  }
               }
            }
         }
      }
      
      private function visibleObject(param1:Boolean) : void
      {
         var _loc2_:String = null;
         var _loc4_:int = 0;
         var _loc3_:GameObject = null;
         _loc4_ = 0;
         _loc3_ = null;
         if(param1)
         {
            _loc4_ = 0;
            while(_loc4_ < enterVisible.length)
            {
               _loc2_ = enterVisible[_loc4_];
               _loc3_ = GameObject.FindGameObjectByName(_loc2_);
               if(_loc3_)
               {
                  _loc3_.active = true;
               }
               _loc4_++;
            }
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < enterVisible.length)
            {
               _loc2_ = exitInVisible[_loc4_];
               _loc3_ = GameObject.FindGameObjectByName(_loc2_);
               if(_loc3_)
               {
                  _loc3_.active = false;
               }
               _loc4_++;
            }
         }
      }
      
      public function set_whoTriggerPosTag(param1:Array) : void
      {
         this.whoTriggerPosTag = param1;
      }
   }
}

