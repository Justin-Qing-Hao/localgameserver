package com.wdcgame.engine.model.buff
{
   import com.wdcgame.utils.VoBasic;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class BuffConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var totalTime:Number;
      
      public var addAttributeValue:Array;
      
      public var attributeName:String;
      
      public var replaceRule:uint;
      
      public var interval:Number;
      
      public var toWho:int;
      
      public var toWhoByMid:int;
      
      public var frame:int;
      
      public var resourceId:int;
      
      public var attributeV1:Number;
      
      public var attributeV2:Number;
      
      public var attributeV3:Number;
      
      public var attributeVs:Array;
      
      public var attributeT:String;
      
      public var summonCanAdd:Boolean;
      
      public var showValueOnHead:Boolean;
      
      public var triggerNum:int;
      
      public var offset:Point;
      
      public var parent:int;
      
      public var childrens:Vector.<int>;
      
      public var destroyBySend:Boolean;
      
      public var numOffset:Point;
      
      public var isDebuff:int;
      
      public var stackMax:int;
      
      public var stackReplace:int;
      
      public var validSkills:Array;
      
      public var ignoreAddBuff:Boolean;
      
      public var targets:Array;
      
      public var effectTag:Array;
      
      public var orderDisplay:int;
      
      public var describe:String;
      
      public var group:int;
      
      public var releaseBySkill:int;
      
      public var isMulPVPreHp:Boolean;
      
      public var multiple:Number;
      
      public var attNoValidTags:String;
      
      public var isImmediate:Boolean;
      
      public var isIntervalDelay:Boolean;
      
      public var range:Rectangle;
      
      public var show1Effect:Boolean;
      
      public var triggerByHurtTargets:Array;
      
      public var pvpBuffHpProtectRatio:Number = 1;
      
      public var recCd:Number;
      
      public var attributeV10:Number;
      
      public var effectScene:Boolean;
      
      public var footIcon:String;
      
      public var buffGrade:int;
      
      public var param:Object;
      
      public function BuffConfigVO()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc2_:Object = null;
         super.buildFromObject(param1);
         if(param1.param)
         {
            if(typeof param1.param == "string")
            {
               _loc2_ = JSON.parse(param1.param as String);
               this.param = _loc2_;
            }
         }
      }
   }
}

