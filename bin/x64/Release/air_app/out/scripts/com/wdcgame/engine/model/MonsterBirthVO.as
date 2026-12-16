package com.wdcgame.engine.model
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.geom.Point;
   
   public class MonsterBirthVO extends ObjectVO
   {
      
      public var createAfterPoint:int;
      
      public var createAfterPointDeadAll:Array;
      
      public var id:int;
      
      public var mIds:Array;
      
      public var mNums:Array;
      
      public var mCreate:Array;
      
      public var interval:Number = 0;
      
      public var delayTime:Number = 0;
      
      public var total:int;
      
      public var lifeTotal:int;
      
      public var mArr:Array;
      
      public var mArrClone:Array;
      
      public var direction:Number;
      
      public var pos:String;
      
      public var allDeadTriggerNames:String;
      
      private var _createdMonsters:Vector.<GameObject> = new Vector.<GameObject>();
      
      public var hasSendAllDead:Boolean;
      
      public var includeScreen:Boolean;
      
      public var isBoos:Boolean;
      
      public var isUnionBoss:Boolean;
      
      public var isWorldBoss:Boolean;
      
      public var campId:int;
      
      public var fixedDirection:int;
      
      public var show_passTask:int;
      
      public var show_passStage:int;
      
      public var show_level:int;
      
      public var hasTriggerByMonsterDie:Boolean;
      
      public var isNpc:Boolean;
      
      public var enabledCheckPlatform:Boolean;
      
      public var mId2:Number;
      
      public var noZsort:Boolean;
      
      public var destroyAfterDead:Boolean;
      
      public function MonsterBirthVO()
      {
         super();
      }
      
      public function getBirthPoint() : Point
      {
         var _loc1_:Point = new Point();
         if(pos == "random")
         {
            _loc1_.x = this.x + GameFrame.battleModelManager.getRandom("getBirthPoint") * this.width;
            _loc1_.y = this.y + GameFrame.battleModelManager.getRandom("getBirthPoint") * this.height;
         }
         return _loc1_;
      }
      
      public function addMonster(param1:GameObject) : void
      {
         _createdMonsters.push(param1);
      }
      
      public function getIsAllDead() : Boolean
      {
         var _loc2_:Boolean = false;
         if(_createdMonsters.length == lifeTotal)
         {
            _loc2_ = true;
            for each(var _loc1_:GameObject in _createdMonsters)
            {
               if(_loc1_.isDie == false)
               {
                  _loc2_ = false;
                  break;
               }
            }
            return _loc2_;
         }
         return false;
      }
   }
}

