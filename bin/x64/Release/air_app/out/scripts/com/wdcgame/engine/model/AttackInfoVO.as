package com.wdcgame.engine.model
{
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.VoBasic;
   import flash.geom.Point;
   
   public class AttackInfoVO extends VoBasic
   {
      
      public var damageType:int;
      
      public var attSkill:SkillConfigVO;
      
      public var damageValue:Number;
      
      public var damageLittleReal:Number;
      
      public var attPos:Vector2D;
      
      public var hurtPos:Vector2D;
      
      public var bleedPos:Point;
      
      public var hurtUser:UserVOBase;
      
      public var attUser:UserVOBase;
      
      public var skill:SkillParam;
      
      public var isBao:Boolean;
      
      public var buffAttUser:Boolean;
      
      public var damage_double:Boolean;
      
      public function AttackInfoVO(param1:Vector2D, param2:Vector2D, param3:Number, param4:int, param5:UserVOBase, param6:UserVOBase)
      {
         super();
         this.attUser = param5;
         this.hurtUser = param6;
         this.damageType = param4;
         this.damageValue = param3;
         this.hurtPos = param2;
         this.attPos = param1;
      }
      
      public function getAllDamageValue() : Number
      {
         return this.damageValue + this.damageLittleReal;
      }
   }
}

