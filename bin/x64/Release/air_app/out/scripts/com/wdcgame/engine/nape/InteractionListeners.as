package com.wdcgame.engine.nape
{
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.Tag;
   import com.wdcgame.engine.nape.utils.BodyUserData;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.utils.Vector2D;
   import nape.callbacks.CbEvent;
   import nape.callbacks.CbType;
   import nape.callbacks.InteractionCallback;
   import nape.callbacks.InteractionListener;
   import nape.callbacks.InteractionType;
   import nape.callbacks.PreCallback;
   import nape.callbacks.PreFlag;
   import nape.callbacks.PreListener;
   import nape.dynamics.CollisionArbiter;
   import nape.space.Space;
   import prefabs.scripts.ManEntity;
   
   public class InteractionListeners
   {
      
      public function InteractionListeners(param1:Space)
      {
         var _loc4_:PreListener = null;
         _loc4_ = null;
         super();
         var _loc10_:InteractionListener = new InteractionListener(CbEvent.BEGIN,InteractionType.SENSOR,CbType.ANY_BODY,CbType.ANY_BODY,handSensorEnter);
         param1.listeners.add(_loc10_);
         var _loc9_:InteractionListener = new InteractionListener(CbEvent.ONGOING,InteractionType.SENSOR,CbType.ANY_BODY,CbType.ANY_BODY,handSensorOnGoing);
         param1.listeners.add(_loc9_);
         var _loc8_:InteractionListener = new InteractionListener(CbEvent.END,InteractionType.SENSOR,CbType.ANY_BODY,CbType.ANY_BODY,handSensorEnd);
         param1.listeners.add(_loc8_);
         var _loc2_:InteractionListener = new InteractionListener(CbEvent.BEGIN,InteractionType.COLLISION,CbType.ANY_BODY,CbType.ANY_BODY,handCollisionBegin);
         param1.listeners.add(_loc2_);
         var _loc6_:InteractionListener = new InteractionListener(CbEvent.END,InteractionType.COLLISION,CbType.ANY_BODY,CbType.ANY_BODY,handCollisionEnd);
         param1.listeners.add(_loc6_);
         var _loc7_:InteractionListener = new InteractionListener(CbEvent.ONGOING,InteractionType.COLLISION,CbType.ANY_BODY,CbType.ANY_BODY,handCollisionOnGoing);
         param1.listeners.add(_loc7_);
         var _loc3_:InteractionListener = new InteractionListener(CbEvent.BEGIN,InteractionType.FLUID,CbType.ANY_BODY,CbType.ANY_BODY,handFluidBegin);
         param1.listeners.add(_loc3_);
         var _loc5_:InteractionListener = new InteractionListener(CbEvent.END,InteractionType.FLUID,CbType.ANY_BODY,CbType.ANY_BODY,handFluidEnd);
         param1.listeners.add(_loc5_);
         _loc4_ = new PreListener(InteractionType.COLLISION,CBTypes.manCbType,CBTypes.floorCbType,handPrelistener);
         param1.listeners.add(_loc4_);
         _loc4_ = new PreListener(InteractionType.COLLISION,CBTypes.manCbType,CBTypes.edgeType,handPrelistener2);
         param1.listeners.add(_loc4_);
         _loc4_ = new PreListener(InteractionType.COLLISION,CBTypes.manCbType,CBTypes.groundType,handPrelistener3);
         param1.listeners.add(_loc4_);
      }
      
      private function handCollisionOnGoing(param1:InteractionCallback) : void
      {
         var _loc6_:Vector2D = null;
         var _loc7_:CollisionArbiter = null;
         var _loc4_:Collision2D = null;
         var _loc5_:Collision2D = null;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(param1.arbiters.length > 0)
         {
            _loc7_ = param1.arbiters.at(0) as CollisionArbiter;
            _loc6_ = Vector2D.weak(_loc7_.normal.x,_loc7_.normal.y);
         }
         if(_loc2_ && _loc3_)
         {
            _loc4_ = new Collision2D(_loc2_.gameObject,_loc2_.body,_loc3_.gameObject,_loc3_.body,_loc6_);
            _loc4_.interactionCallback = param1;
            if(_loc2_ && _loc2_.gameObject)
            {
               _loc2_.gameObject.OnCollisionOnGoing(_loc4_);
            }
            if(_loc6_)
            {
               _loc6_ = _loc6_.multiply(-1);
            }
            _loc5_ = new Collision2D(_loc3_.gameObject,_loc3_.body,_loc2_.gameObject,_loc2_.body,_loc6_);
            _loc5_.interactionCallback = param1;
            if(_loc3_ && _loc3_.gameObject)
            {
               _loc3_.gameObject.OnCollisionOnGoing(_loc5_);
            }
         }
      }
      
      private function handCollisionEnd(param1:InteractionCallback) : void
      {
         var _loc6_:Vector2D = null;
         var _loc7_:CollisionArbiter = null;
         var _loc4_:Collision2D = null;
         var _loc5_:Collision2D = null;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(param1.arbiters.length > 0)
         {
            _loc7_ = param1.arbiters.at(0) as CollisionArbiter;
            _loc6_ = new Vector2D(_loc7_.normal.x,_loc7_.normal.y);
         }
         if(_loc2_ && _loc3_)
         {
            _loc4_ = new Collision2D(_loc2_.gameObject,_loc2_.body,_loc3_.gameObject,_loc3_.body,_loc6_);
            if(_loc2_ && _loc2_.gameObject)
            {
               _loc2_.gameObject.OnCollisionExit(_loc4_);
            }
            if(_loc6_)
            {
               _loc6_ = _loc6_.multiply(-1);
            }
            _loc5_ = new Collision2D(_loc3_.gameObject,_loc3_.body,_loc2_.gameObject,_loc2_.body,_loc6_);
            if(_loc3_ && _loc3_.gameObject)
            {
               _loc3_.gameObject.OnCollisionExit(_loc5_);
            }
         }
      }
      
      private function handCollisionBegin(param1:InteractionCallback) : void
      {
         var _loc6_:Vector2D = null;
         var _loc7_:CollisionArbiter = null;
         var _loc4_:Collision2D = null;
         var _loc5_:Collision2D = null;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(param1.arbiters.length > 0)
         {
            _loc7_ = param1.arbiters.at(0) as CollisionArbiter;
            _loc6_ = new Vector2D(_loc7_.normal.x,_loc7_.normal.y);
         }
         if(_loc2_ && _loc3_)
         {
            if(_loc2_.body.once == 0 || _loc3_.body.once == 0)
            {
               return;
            }
            _loc4_ = new Collision2D(_loc2_.gameObject,_loc2_.body,_loc3_.gameObject,_loc3_.body,_loc6_);
            if(_loc2_ && _loc2_.gameObject)
            {
               _loc2_.gameObject.OnCollisionEnter(_loc4_);
            }
            if(_loc6_)
            {
               _loc6_ = _loc6_.multiply(-1);
            }
            _loc5_ = new Collision2D(_loc3_.gameObject,_loc3_.body,_loc2_ ? _loc2_.gameObject : null,_loc2_ ? _loc2_.body : null,_loc6_);
            if(_loc3_ && _loc3_.gameObject)
            {
               _loc3_.gameObject.OnCollisionEnter(_loc5_);
            }
            _loc2_.body.once--;
            _loc3_.body.once--;
         }
      }
      
      private function handFluidBegin(param1:InteractionCallback) : void
      {
         var _loc4_:Collision2D = null;
         var _loc5_:Collision2D = null;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(_loc2_ && _loc3_)
         {
            _loc4_ = new Collision2D(_loc2_.gameObject,_loc2_.body,_loc3_.gameObject,_loc3_.body,null);
            if(_loc2_ && _loc2_.gameObject)
            {
               _loc2_.gameObject.OnFluidEnter(_loc4_);
            }
            _loc5_ = new Collision2D(_loc3_.gameObject,_loc3_.body,_loc2_ ? _loc2_.gameObject : null,_loc2_ ? _loc2_.body : null,null);
            if(_loc3_ && _loc3_.gameObject)
            {
               _loc3_.gameObject.OnFluidEnter(_loc5_);
            }
         }
      }
      
      private function handFluidEnd(param1:InteractionCallback) : void
      {
         var _loc4_:Collision2D = null;
         var _loc5_:Collision2D = null;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(_loc2_ && _loc3_)
         {
            _loc4_ = new Collision2D(_loc2_.gameObject,_loc2_.body,_loc3_.gameObject,_loc3_.body,null);
            if(_loc2_ && _loc2_.gameObject)
            {
               _loc2_.gameObject.OnFluidExit(_loc4_);
            }
            _loc5_ = new Collision2D(_loc3_.gameObject,_loc3_.body,_loc2_ ? _loc2_.gameObject : null,_loc2_ ? _loc2_.body : null,null);
            if(_loc3_ && _loc3_.gameObject)
            {
               _loc3_.gameObject.OnFluidExit(_loc5_);
            }
         }
      }
      
      private function handSensorEnter(param1:InteractionCallback) : void
      {
         var _loc4_:Collision2D = null;
         var _loc5_:Collision2D = null;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(_loc2_ && _loc3_)
         {
            _loc4_ = new Collision2D(_loc2_.gameObject,_loc2_.body,_loc3_.gameObject,_loc3_.body,null);
            if(_loc2_ && _loc2_.gameObject)
            {
               _loc2_.gameObject.OnSensorEnter(_loc4_);
            }
            _loc5_ = new Collision2D(_loc3_.gameObject,_loc3_.body,_loc2_ ? _loc2_.gameObject : null,_loc2_ ? _loc2_.body : null,null);
            if(_loc3_ && _loc3_.gameObject)
            {
               _loc3_.gameObject.OnSensorEnter(_loc5_);
            }
         }
      }
      
      private function handSensorOnGoing(param1:InteractionCallback) : void
      {
         var _loc4_:Collision2D = null;
         var _loc5_:Collision2D = null;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(_loc2_ && _loc3_)
         {
            _loc4_ = new Collision2D(_loc2_.gameObject,_loc2_.body,_loc3_.gameObject,_loc3_.body,null);
            if(_loc2_ && _loc2_.gameObject)
            {
               _loc2_.gameObject.OnSensorOnGoing(_loc4_);
            }
            _loc5_ = new Collision2D(_loc3_.gameObject,_loc3_.body,_loc2_ ? _loc2_.gameObject : null,_loc2_ ? _loc2_.body : null,null);
            if(_loc3_ && _loc3_.gameObject)
            {
               _loc3_.gameObject.OnSensorOnGoing(_loc5_);
            }
         }
      }
      
      private function handSensorEnd(param1:InteractionCallback) : void
      {
         var _loc4_:Collision2D = null;
         var _loc5_:Collision2D = null;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(_loc2_ && _loc3_)
         {
            _loc4_ = new Collision2D(_loc2_.gameObject,_loc2_.body,_loc3_.gameObject,_loc3_.body,null);
            if(_loc2_ && _loc2_.gameObject)
            {
               _loc2_.gameObject.OnSensorExit(_loc4_);
            }
            _loc5_ = new Collision2D(_loc3_.gameObject,_loc3_.body,_loc2_.gameObject,_loc2_.body,null);
            if(_loc3_ && _loc3_.gameObject)
            {
               _loc3_.gameObject.OnSensorExit(_loc5_);
            }
         }
      }
      
      private function handDead(param1:InteractionCallback) : void
      {
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
      }
      
      private function handBulletHit(param1:InteractionCallback) : void
      {
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(_loc2_.entity)
         {
            _loc2_.entity.handBulletHit(param1,_loc3_);
         }
         if(_loc3_.entity)
         {
            _loc3_.entity.handBulletHit(param1,_loc2_);
         }
      }
      
      private function handAttack(param1:InteractionCallback) : void
      {
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         _loc3_.entity.handHurt(_loc2_);
      }
      
      private function handGetDropItem(param1:InteractionCallback) : void
      {
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(_loc2_.group == "role")
         {
            param1.int1.castBody.userData.data.entity.handCollide(_loc3_);
            _loc3_.group = "dropItem_geted";
         }
      }
      
      private function handOnWall(param1:InteractionCallback) : void
      {
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         _loc2_.entity.handOnWall(param1,_loc3_);
      }
      
      private function handEndOnWall(param1:InteractionCallback) : void
      {
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         _loc2_.entity.handExitWall(param1,_loc3_);
      }
      
      private function handOnMan(param1:InteractionCallback) : void
      {
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(_loc2_.entity)
         {
            _loc2_.entity.handOnMan(param1,_loc3_);
         }
         if(_loc3_.entity)
         {
            _loc3_.entity.handOnMan(param1,_loc2_);
         }
      }
      
      private function handOnExitMan(param1:InteractionCallback) : void
      {
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(_loc2_.entity)
         {
            _loc2_.entity.handExitMan(param1,_loc3_);
         }
         if(_loc3_.entity)
         {
            _loc3_.entity.handExitMan(param1,_loc2_);
         }
      }
      
      private function handEndOnFloor(param1:InteractionCallback) : void
      {
      }
      
      private function handBeginOnFloor(param1:InteractionCallback) : void
      {
         var _loc4_:BodyUserData = param1.int2.castBody.userData.data;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:Number = param1.arbiters.at(0).collisionArbiter.normal.y;
         if(_loc3_ < 0)
         {
         }
      }
      
      private function handPrelistener(param1:PreCallback) : PreFlag
      {
         var _loc3_:ManEntity = null;
         var _loc5_:Array = null;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc6_:BodyUserData = param1.int2.castBody.userData.data;
         var _loc4_:Boolean = Nape.getIgnoreCollision(_loc2_.body,_loc6_.body);
         if(_loc4_)
         {
            return PreFlag.IGNORE;
         }
         if(param1.swapped)
         {
            _loc2_ = param1.int2.castBody.userData.data;
            _loc6_ = param1.int1.castBody.userData.data;
         }
         if(_loc2_.gameObject && _loc2_.gameObject.data && _loc2_.gameObject.data.objectVo && _loc2_.gameObject.data.objectVo.properties.CollisionMids)
         {
            if(_loc6_.gameObject && _loc6_.gameObject.getComponent(ManEntity))
            {
               _loc3_ = _loc6_.gameObject.getComponent(ManEntity);
               _loc5_ = _loc2_.gameObject.data.objectVo.properties.CollisionMids.split(";");
               if(_loc3_ && _loc3_.userVo)
               {
                  if(_loc5_.indexOf(String(_loc3_.userVo.charId)) < 0)
                  {
                     return PreFlag.IGNORE;
                  }
               }
            }
         }
         return PreFlag.ACCEPT;
      }
      
      private function handPrelistener2(param1:PreCallback) : PreFlag
      {
         var _loc4_:Collision2D = null;
         var _loc5_:Collision2D = null;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(_loc2_ && _loc3_)
         {
            _loc4_ = new Collision2D(_loc2_.gameObject,_loc2_.body,_loc3_.gameObject,_loc3_.body,null);
            if(_loc2_ && _loc2_.gameObject)
            {
               _loc2_.gameObject.OnPreCallBack(_loc4_);
               if(_loc2_.gameObject.preFlg == PreFlag.IGNORE)
               {
                  return PreFlag.IGNORE;
               }
            }
            _loc5_ = new Collision2D(_loc3_.gameObject,_loc3_.body,_loc2_ ? _loc2_.gameObject : null,_loc2_ ? _loc2_.body : null,null);
            if(_loc3_ && _loc3_.gameObject)
            {
               _loc3_.gameObject.OnPreCallBack(_loc5_);
               if(_loc3_.gameObject.preFlg == PreFlag.IGNORE)
               {
                  return PreFlag.IGNORE;
               }
            }
         }
         return PreFlag.ACCEPT;
      }
      
      private function handPrelistener3(param1:PreCallback) : PreFlag
      {
         var _loc4_:Collision2D = null;
         var _loc5_:Collision2D = null;
         var _loc2_:BodyUserData = param1.int1.castBody.userData.data;
         var _loc3_:BodyUserData = param1.int2.castBody.userData.data;
         if(_loc2_ && _loc3_)
         {
            _loc4_ = new Collision2D(_loc2_.gameObject,_loc2_.body,_loc3_.gameObject,_loc3_.body,null);
            if(_loc2_ && _loc2_.gameObject && _loc2_.gameObject.tag == Tag.fly)
            {
               if(_loc3_ && _loc3_.gameObject)
               {
                  if(_loc2_.gameObject.data.collision == _loc3_.gameObject)
                  {
                     return PreFlag.ACCEPT;
                  }
               }
               return PreFlag.IGNORE;
            }
            _loc5_ = new Collision2D(_loc3_.gameObject,_loc3_.body,_loc2_ ? _loc2_.gameObject : null,_loc2_ ? _loc2_.body : null,null);
            if(_loc3_ && _loc3_.gameObject && _loc3_.gameObject.tag == Tag.fly)
            {
               if(_loc2_ && _loc2_.gameObject)
               {
                  if(_loc3_.gameObject.data.collision == _loc2_.gameObject)
                  {
                     return PreFlag.ACCEPT;
                  }
               }
               return PreFlag.IGNORE;
            }
         }
         return PreFlag.ACCEPT;
      }
   }
}

