package com.wdcgame.engine.model
{
   import com.wdcgame.utils.VoBasic;
   
   public class WeaponConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var skillId:Number;
      
      public var clip:int;
      
      public var ammo:int;
      
      public var reloadTime:Number;
      
      public var des:String;
      
      public function WeaponConfigVO()
      {
         super();
      }
   }
}

