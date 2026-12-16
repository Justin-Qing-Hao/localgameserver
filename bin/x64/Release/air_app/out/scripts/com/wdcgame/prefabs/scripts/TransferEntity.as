package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ResurrectionPoint;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.ui.Input;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.RoleTownEntity;
   
   public class TransferEntity extends ComponentBase
   {
      
      private var objectVo:ObjectVO;
      
      private var body:RigidBody;
      
      private var deadObjs:Array;
      
      private var tranObjs:Array;
      
      private var pos:Vector2D;
      
      private var posArr:Array;
      
      private var delayTime:Number = 0;
      
      private var _isToRevivePoint:Boolean;
      
      private var hideDead:Boolean;
      
      private var _enterKeys:Array;
      
      private var _enterMans:Array = [];
      
      public function TransferEntity(param1:ObjectVO)
      {
         super();
         this.objectVo = param1;
      }
      
      override public function Awake() : void
      {
         var _loc1_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:Array = null;
         super.Awake();
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         if(this.objectVo.properties.hasOwnProperty("deadObjs"))
         {
            deadObjs = this.objectVo.properties.deadObjs.split(";");
         }
         else
         {
            deadObjs = [];
         }
         var _loc2_:String = this.objectVo.properties.tranObjs || "";
         tranObjs = _loc2_.split(";");
         if(tranObjs)
         {
            if(tranObjs.indexOf("player") > -1)
            {
               tranObjs.push("player0");
            }
         }
         pos = Vector2D.zero;
         posArr = [];
         if(this.objectVo.properties.hasOwnProperty("pos"))
         {
            _loc1_ = this.objectVo.properties.pos.split("|");
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               _loc3_ = _loc1_[_loc4_].split(";");
               posArr.push(new Vector2D(_loc3_[0],_loc3_[1]));
               _loc4_++;
            }
            pos = posArr[0];
         }
         if(this.objectVo.properties.hasOwnProperty("toRevivePoint"))
         {
            _isToRevivePoint = this.objectVo.properties.toRevivePoint;
         }
         if(this.objectVo.properties.hasOwnProperty("delayTime"))
         {
            this.delayTime = this.objectVo.properties.delayTime;
         }
         this._enterKeys = null;
         if(this.objectVo.properties.hasOwnProperty("howEnter_key"))
         {
            this._enterKeys = this.objectVo.properties.howEnter_key.split(";");
         }
         hideDead = false;
         if(this.objectVo.properties.hasOwnProperty("hideDead"))
         {
            hideDead = this.objectVo.properties.hideDead;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc6_:int = 0;
         var _loc5_:String = null;
         var _loc4_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:ManEntity = null;
         super.doInAdvance(param1);
         if(_enterKeys)
         {
            _loc6_ = 0;
            while(_loc6_ < _enterKeys.length)
            {
               _loc5_ = this._enterKeys[_loc6_];
               if(Input.GetKeyCharr(_loc5_))
               {
                  _loc4_ = 0;
                  while(_loc4_ < _enterMans.length)
                  {
                     _loc2_ = _enterMans[_loc4_];
                     if(_loc2_)
                     {
                        _loc3_ = _loc2_.getComponent(ManEntity) as ManEntity;
                        if(_loc3_ && _loc3_.userVo && _loc3_.userVo.isDie == false)
                        {
                           if(!(_loc3_ is RoleTownEntity && _loc3_.userVo.isMe == false))
                           {
                              if(this.delayTime > 0)
                              {
                                 GameFrame.juggler.delayCall(transfer,this.delayTime,_loc2_);
                              }
                              else
                              {
                                 transfer(_loc2_);
                              }
                           }
                        }
                     }
                     _loc4_++;
                  }
               }
               _loc6_++;
            }
         }
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         var _loc2_:int = 0;
         super.OnCollisionEnter(param1);
         if(param1.body == this.body)
         {
            _loc2_ = 0;
            _loc2_ = 0;
            while(_loc2_ < tranObjs.length)
            {
               if(param1.otherGameObject.tags.indexOf(tranObjs[_loc2_]) > -1)
               {
                  if(this._enterKeys == null)
                  {
                     if(this.delayTime > 0)
                     {
                        GameFrame.juggler.delayCall(transfer,this.delayTime,param1.otherGameObject);
                     }
                     else
                     {
                        transfer(param1.otherGameObject);
                     }
                  }
                  else if(this._enterMans.indexOf(param1.otherGameObject) < 0)
                  {
                     this._enterMans.push(param1.otherGameObject);
                  }
                  return;
               }
               _loc2_++;
            }
            _loc2_ = 0;
            _loc2_ = 0;
            while(_loc2_ < tranObjs.length)
            {
               if(param1.otherGameObject.tags.indexOf(deadObjs[_loc2_]) > -1)
               {
                  dead(param1.otherGameObject);
                  return;
               }
               _loc2_++;
            }
         }
      }
      
      override public function OnCollisionExit(param1:Collision2D) : void
      {
         super.OnCollisionExit(param1);
         var _loc2_:int = this._enterMans.indexOf(param1.otherGameObject);
         if(_loc2_ > -1)
         {
            this._enterMans.splice(_loc2_,1);
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         this.OnCollisionEnter(param1);
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         super.OnSensorExit(param1);
         this.OnCollisionExit(param1);
      }
      
      private function dead(param1:GameObject) : void
      {
         var _loc2_:CharEntity = null;
         _loc2_ = param1.getComponent(CharEntity) as CharEntity;
         if(_loc2_)
         {
            if(_loc2_.userVo)
            {
               if(_loc2_.userVo.configVo.superMan == false)
               {
                  _loc2_.userVo.isKillBySelf = true;
                  _loc2_.userVo.SetHp(0);
               }
            }
            else
            {
               _loc2_.GoToDie();
            }
         }
         if(hideDead)
         {
            param1.visible = false;
         }
      }
      
      private function transfer(param1:GameObject) : void
      {
         var _loc3_:CharEntity = null;
         var _loc5_:Vector2D = null;
         var _loc4_:ResurrectionPoint = null;
         var _loc2_:Point = null;
         _loc3_ = param1.getComponent(CharEntity) as CharEntity;
         if(_loc3_)
         {
            _loc5_ = pos.clone();
            if(posArr && posArr.length > 1)
            {
               _loc5_ = posArr[int(posArr.length * GameFrame.battleModelManager.getRandom("transfer"))].clone();
            }
            if(_isToRevivePoint)
            {
               _loc4_ = BattleModelManager.getIns().levelInfo.Config.getResurrectionPoint(BattleModelManager.getIns().levelInfo.nowScreen);
               _loc2_ = _loc4_.getPos();
               _loc5_.setXY(_loc2_.x,_loc2_.y);
            }
            param1.setPosition(_loc5_);
            if(param1.tags.indexOf("player") > -1)
            {
               GameFrame.battleModelManager.SetP2Position(param1);
            }
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         this.gameObject.active = !this.gameObject.active;
         if(this.objectVo.properties.hasOwnProperty("triggerInToDead"))
         {
            if(this.objectVo.properties["triggerInToDead"])
            {
               this.gameObject.Destroy();
            }
         }
      }
   }
}

