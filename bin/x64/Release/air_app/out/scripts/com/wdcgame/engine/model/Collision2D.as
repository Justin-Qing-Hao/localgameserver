package com.wdcgame.engine.model
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   
   public class Collision2D
   {
      
      public var gameObject:GameObject;
      
      public var body:RigidBody;
      
      public var otherGameObject:GameObject;
      
      public var otherBody:RigidBody;
      
      public var normal:Vector2D;
      
      public var interactionCallback:Object;
      
      public function Collision2D(param1:Object, param2:Object, param3:Object, param4:Object, param5:Vector2D)
      {
         super();
         this.normal = param5;
         this.otherGameObject = param3 as GameObject;
         this.otherBody = param4 as RigidBody;
         this.gameObject = param1 as GameObject;
         this.body = param2 as RigidBody;
      }
   }
}

