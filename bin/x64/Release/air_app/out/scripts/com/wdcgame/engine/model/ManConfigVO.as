package com.wdcgame.engine.model
{
   import com.wdcgame.utils.VoBasic;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class ManConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var manType:int;
      
      public var resourceId:int;
      
      public var resourceScale:Number;
      
      public var resourceColor:Array;
      
      public var bodyRadius:Number;
      
      public var bodyRectangle:Rectangle;
      
      public var attack1:uint;
      
      public var attack1Loop:int;
      
      public var attack2:uint;
      
      public var attack3:uint;
      
      public var attack4:uint;
      
      public var attack5:uint;
      
      public var jumpAttack:uint;
      
      public var runAttack:uint;
      
      public var skill1:uint;
      
      public var skill2:uint;
      
      public var skill3:uint;
      
      public var skill4:uint;
      
      public var skill5:uint;
      
      public var skill6:uint;
      
      public var xpSkill:int;
      
      public var aoyiSkill:int = -1;
      
      public var viewRange:Array;
      
      public var viewRangePatorl:Rectangle = new Rectangle();
      
      public var viewRangeAtt:Rectangle = new Rectangle();
      
      private var _skills:Dictionary = new Dictionary();
      
      public var superArmor:Boolean;
      
      public var superMan:Boolean;
      
      public var actionSuperArmor:Vector.<String>;
      
      public var actionWuDi:Vector.<String>;
      
      public var wuDiAlpha:Boolean;
      
      public var aiId:int;
      
      public var aiRefreshRate:Number;
      
      public var pvpAiId:int;
      
      public var protectPoint:int;
      
      public var useProtectAsArmor:Boolean;
      
      public var custom:Object;
      
      public var walkSpeed:Number;
      
      public var jumpSpeed1:Number;
      
      public var jumpSpeed2:Number;
      
      public var moveType:int;
      
      public var classType:int;
      
      public var exp:int;
      
      public var dieSound:String;
      
      public var hurtVelocity:Point;
      
      public var boss:int;
      
      public var fps:int;
      
      public var bounce:int;
      
      public var sound:SoundVO;
      
      public var runSpeed:Number;
      
      public var editSort:int;
      
      public var targetCenter:Number;
      
      public var bleedOffset:Point;
      
      public var hpBarOffset:Point;
      
      public var hitEffOffset:Point;
      
      private var _buffOffset:Point;
      
      public var skillLev:Array;
      
      public var wearELfType:int;
      
      public var petElfOffset:Array;
      
      public var bodyOffset:Point;
      
      public var bodySize:int;
      
      public var bodyRec:Rectangle;
      
      public var hitEffColor:uint;
      
      private var _dieVelocity:Point;
      
      public var enduranceMax:int;
      
      public var reEndurance:int;
      
      public var reduceEndurance:int;
      
      public var xpColor:uint;
      
      public var fixedDirection:int;
      
      public var useHurtNum:int;
      
      public var addBuff:Boolean = true;
      
      public var blockAtk:int;
      
      public var blockState:Object;
      
      public var powerMax:int;
      
      public var powericonLink:String;
      
      public var friendlyAiId:int;
      
      public var dieOpen:Number = 0;
      
      public var showAppear:int;
      
      public var isHatredZero:Boolean;
      
      public var actionNotTurnBack:Vector.<String>;
      
      public var showDead:Boolean;
      
      public var levelHpMax:Array;
      
      public var attackMax:int;
      
      public var jumpMax:int;
      
      public var bySuckBleed:Boolean;
      
      public var bySuckMp:Boolean;
      
      public var xpMaxTime:Number;
      
      public var fightPower:Number;
      
      public var seekY:int;
      
      public var summonCanAdd:Boolean;
      
      public var powerCorrection:Number;
      
      public var stopActionByDS:Boolean = true;
      
      public var actionStopActionByDS:Array;
      
      public var addOtherMid:Array;
      
      public var showProtect:Boolean;
      
      public var summonHideMySelf:int;
      
      public var closeCheckPlatform:Boolean;
      
      public var hpBarLink:Array;
      
      public var showAssa:Boolean;
      
      public var assaOffset:Point;
      
      protected var cfg:Object;
      
      public var mianYiBuffType:Array;
      
      public function ManConfigVO()
      {
         super();
      }
      
      public function get hpProtect() : Object
      {
         if(this.cfg && this.cfg.hpProtect)
         {
            return JSON.parse(this.cfg.hpProtect);
         }
         return null;
      }
      
      public function get buffOffset() : Point
      {
         var _loc1_:Array = null;
         if(!_buffOffset)
         {
            _buffOffset = new Point();
            if(this.cfg && this.cfg.buffOffset)
            {
               _loc1_ = String(this.cfg.buffOffset).split(";");
               _buffOffset.x = Number(_loc1_[0]);
               _buffOffset.y = Number(_loc1_[1]);
            }
         }
         return _buffOffset;
      }
      
      public function get dieVelocity() : Point
      {
         var _loc1_:Array = null;
         if(!_dieVelocity)
         {
            if(this.cfg && this.cfg.dieVelocity)
            {
               _dieVelocity = new Point();
               _loc1_ = String(this.cfg.dieVelocity).split(";");
               _dieVelocity.x = Number(_loc1_[0]);
               _dieVelocity.y = Number(_loc1_[1]);
            }
         }
         return _dieVelocity;
      }
      
      public function buildSkills(param1:SkillConfigVO, param2:String) : void
      {
         if(this.id == 170131301)
         {
         }
         _skills[param2] = param1;
      }
      
      public function get skills() : Dictionary
      {
         return _skills;
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         this.cfg = param1;
         super.buildFromObject(param1);
      }
   }
}

