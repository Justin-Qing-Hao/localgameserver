package com.wdcgame.engine.managers
{
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Singleton;
   
   public class Map extends Singleton
   {
      
      private var _floors:Vector.<RigidBody> = new Vector.<RigidBody>();
      
      private var _grounds:Vector.<RigidBody> = new Vector.<RigidBody>();
      
      private var _terrs:Vector.<RigidBody> = new Vector.<RigidBody>();
      
      public function Map()
      {
         super();
      }
      
      public static function getIns() : Map
      {
         return Singleton.getIns(Map);
      }
      
      public function get FloorBodys() : Vector.<RigidBody>
      {
         return _floors;
      }
      
      public function get TerrsBodys() : Vector.<RigidBody>
      {
         return _terrs;
      }
      
      public function addFloor(param1:RigidBody) : void
      {
         _floors.push(param1);
         _terrs.push(param1);
      }
      
      public function removeFloor(param1:RigidBody) : void
      {
         var _loc2_:int = _floors.indexOf(param1);
         if(_loc2_ > -1)
         {
            _floors.splice(_loc2_,1);
         }
         _loc2_ = _terrs.indexOf(param1);
         if(_loc2_ > -1)
         {
            _terrs.splice(_loc2_,1);
         }
      }
      
      public function addGround(param1:RigidBody) : void
      {
         _grounds.push(param1);
         _terrs.push(param1);
      }
      
      public function Clear() : void
      {
         _floors.length = 0;
         _terrs.length = 0;
      }
   }
}

