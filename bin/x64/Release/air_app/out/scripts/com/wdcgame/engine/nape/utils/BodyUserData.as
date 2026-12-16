package com.wdcgame.engine.nape.utils
{
   import com.wdcgame.engine.display.IEntityBase;
   import com.wdcgame.engine.phys.RigidBody;
   
   public class BodyUserData
   {
      
      public var entity:IEntityBase;
      
      public var group:String;
      
      public var collisionMask:int;
      
      public var bodyEntity:BodyEntity;
      
      public var body:RigidBody;
      
      public var gameObject:Object;
      
      public var graphic:Object;
      
      public function BodyUserData()
      {
         super();
      }
   }
}

