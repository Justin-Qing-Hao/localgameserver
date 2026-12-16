package com.wdcgame.engine.model
{
   public class RoleConfigVO extends ManConfigVO
   {
      
      public var roleId:int;
      
      public var roleType:int;
      
      public var actType:Vector.<uint>;
      
      public var atkType:uint;
      
      public var level:int;
      
      public var hpMax:Number;
      
      public var mpMax:Number;
      
      public var atk:Number;
      
      public var phyDef:Number;
      
      public var magRes:Number;
      
      public var reduceMagDef:Number;
      
      public var hit:Number;
      
      public var dodge:Number;
      
      public var critical:Number;
      
      public var toughness:Number;
      
      public var lucky:Number;
      
      public var guardian:Number;
      
      public var reHP:Number;
      
      public var reMP:Number;
      
      public var DieFly:int;
      
      public var Effect1s:Array;
      
      public var isMigration:Boolean;
      
      public var hpMaxAdd:Number;
      
      public var mpMaxAdd:Number;
      
      public var atkAdd:Number;
      
      public var phyDefAdd:Number;
      
      public var canCatch:int;
      
      public var aiDelay:Number;
      
      public var isBoos:Boolean;
      
      public var showHP:Boolean;
      
      public var alwaysShowHP:Boolean;
      
      public var showBatiEff:Boolean = true;
      
      public var dropItem:Array;
      
      public var dropRatio:Array;
      
      public var atkSky:Number;
      
      public var buildTime:Number;
      
      public var viewUnit:Number;
      
      public var roleGrade:int;
      
      public var lightResist:Number;
      
      public var darkResist:Number;
      
      public var waterResist:Number;
      
      public var fireResist:Number;
      
      public var woodResist:Number;
      
      public var soilResist:Number;
      
      public var windResist:Number;
      
      public var rayResist:Number;
      
      public var appearSkill:Number;
      
      public var dieSkill:Number;
      
      public var protectSkill:Number;
      
      public var defaultSkill:String;
      
      public var collisionWall:Boolean = true;
      
      public var collisionGround:Boolean = true;
      
      public var petId:Number;
      
      public var collisonItemWall:Boolean = false;
      
      public var inheritRole:Boolean;
      
      public var fastArmature:Array;
      
      public function RoleConfigVO()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         updateView();
      }
      
      override public function buildFromCSV(param1:Array, param2:Array) : void
      {
         super.buildFromCSV(param1,param2);
         updateView();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         if(param1.hasOwnProperty("stopActionByDS") == false)
         {
            this.stopActionByDS = true;
         }
         else
         {
            this.stopActionByDS = param1.stopActionByDS;
         }
         if(this.viewRangePatorl)
         {
            updateView();
         }
      }
      
      private function updateView() : void
      {
         if(isNaN(this.viewUnit))
         {
            this.viewUnit = 1;
         }
         this.viewRangePatorl.x *= this.viewUnit;
         this.viewRangePatorl.y *= this.viewUnit;
         this.viewRangePatorl.width *= this.viewUnit;
         this.viewRangePatorl.height *= this.viewUnit;
         if(this.viewRangeAtt)
         {
            this.viewRangeAtt.x *= this.viewUnit;
            this.viewRangeAtt.y *= this.viewUnit;
            this.viewRangeAtt.width *= this.viewUnit;
            this.viewRangeAtt.height *= this.viewUnit;
         }
      }
      
      public function clone() : RoleConfigVO
      {
         var _loc3_:RoleConfigVO = new RoleConfigVO();
         var _loc2_:Object = this.cloneToObject();
         _loc3_.buildFromObject(_loc2_);
         for(var _loc1_:String in this.skills)
         {
            if(this.skills[_loc1_])
            {
               _loc3_.skills[_loc1_] = this.skills[_loc1_].clone();
            }
         }
         return _loc3_;
      }
      
      public function getType() : String
      {
         return "role";
      }
      
      public function getMoveType() : int
      {
         return moveType;
      }
      
      public function getTakeOtherMids() : Array
      {
         var _loc1_:Object = null;
         var _loc2_:Object = this.custom;
         if(custom)
         {
            if(typeof _loc2_ == "string")
            {
               _loc1_ = JSON.parse(_loc2_ as String);
               _loc2_ = _loc1_.s;
            }
         }
         if(_loc2_ && _loc2_.takeOtherMids)
         {
            return _loc2_.takeOtherMids;
         }
         return null;
      }
   }
}

