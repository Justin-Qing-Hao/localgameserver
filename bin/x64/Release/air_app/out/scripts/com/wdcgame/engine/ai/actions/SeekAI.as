package com.wdcgame.engine.ai.actions
{
   import com.wdcgame.engine.ai.AIDebug;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   
   public class SeekAI extends WallBackHitWallAI
   {
      
      public static const STEP:int = 300;
      
      protected var seekTarget:IAIUnit;
      
      private var _seekTime:int = 0;
      
      private var ve:Vector2D;
      
      protected var _seekPos:Vector2D;
      
      public var skillRange:Rectangle;
      
      private var ac:String;
      
      private var stopOut:Boolean;
      
      private var currDir:Number;
      
      private var rule:int;
      
      public function SeekAI(param1:IAIUnit, param2:IAIUnit, param3:Number, param4:Rectangle, param5:String, param6:Boolean, param7:int = 0)
      {
         this.rule = param7;
         this.stopOut = param6;
         this.ac = param5;
         this.skillRange = param4;
         AIDebug.Log("SeekAI: " + param5,"skillRange=" + param4);
         seekTarget = param2;
         super(param1,param3);
         if(seekTarget == null)
         {
            throw new Error("seekTarget=" + seekTarget);
         }
      }
      
      override protected function initWalkDir() : void
      {
         super.initWalkDir();
         if(seekTarget == null)
         {
            throw new Error("seekTarget=" + seekTarget);
         }
         getSeekPos();
         var _loc1_:Vector2D = _seekPos.subtract(this.target.GetPosition());
         _loc1_.normalize();
         AIDebug.Log("SeekAI.initWalkDir","_walkDir=" + _walkDir);
         this.currDir = _loc1_.x;
         doInAdvance();
         if(this._nowTime != this._totalTime)
         {
            _walkDir.x = _loc1_.x;
            _walkDir.y = _loc1_.y;
         }
      }
      
      protected function getSeekPos() : void
      {
         var _loc1_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc2_:Vector2D = null;
         var _loc3_:Vector2D = null;
         _seekPos = seekTarget.GetPosition().clone();
         _seekPos = _seekPos.add(seekTarget.getHitPointV());
         if(skillRange != null)
         {
            if(rule == 2)
            {
               rule;
            }
            else
            {
               _loc1_ = Vector2D.weak(skillRange.x + skillRange.width / 2,skillRange.y + skillRange.height / 2);
               _loc1_ = _loc1_.multiply(-1);
               _loc1_ = _seekPos.add(_loc1_);
               _loc4_ = Vector2D.weak(skillRange.x + skillRange.width / 2,skillRange.y + skillRange.height / 2);
               _loc4_ = _loc4_.multiply(-1);
               _loc4_.x = _loc4_.x * -1;
               _loc4_ = _seekPos.add(_loc4_);
               _loc2_ = _loc1_.subtract(this.target.GetPosition());
               _loc3_ = _loc4_.subtract(this.target.GetPosition());
               if(_loc2_.length < _loc3_.length)
               {
                  _seekPos.setXY(_loc1_.x,_loc1_.y);
               }
               else
               {
                  _seekPos.setXY(_loc4_.x,_loc4_.y);
               }
            }
         }
         else
         {
            _seekPos.y += this.target.getSeekY();
         }
      }
      
      private function getSeekY() : Number
      {
         return 0;
      }
      
      override protected function doInAdvance() : void
      {
         var _loc3_:Rectangle = null;
         var _loc1_:Number = NaN;
         var _loc4_:Boolean = false;
         var _loc2_:Vector.<IAIUnit> = undefined;
         var _loc6_:Boolean = false;
         var _loc5_:Vector2D = null;
         super.doInAdvance();
         if(skillRange != null && seekTarget != null)
         {
            _loc3_ = this.skillRange.clone();
            _loc1_ = this.target.GetDirection().x;
            if(_loc1_ > 0)
            {
               _loc3_.x = this.target.GetPosition().x + _loc3_.x;
            }
            else
            {
               _loc3_.x = this.target.GetPosition().x + _loc3_.right * -1;
            }
            _loc3_.y += this.target.GetPosition().y;
            _loc4_ = seekTarget.GetManInRange(_loc3_,this.target);
            if(_loc4_)
            {
               this._nowTime = this._totalTime;
            }
            else if(!_loc4_ && ac)
            {
               if(this.ac == "magicWeapon")
               {
                  if(target.GetManInMagicWeaponSkill())
                  {
                     this._nowTime = this._totalTime;
                  }
               }
               else
               {
                  _loc2_ = target.GetManInAttackRangeView(ac);
                  if(_loc2_.length > 0)
                  {
                     this._nowTime = this._totalTime;
                  }
                  else if(this.rule == 2)
                  {
                     _loc6_ = GameFrame.battleModelManager.checkInRance(this.target.GetPosition(),seekTarget.GetPosition(),Vector2D.right,this.skillRange.clone(),seekTarget.gameObject.rect);
                     if(_loc6_)
                     {
                        _walkDir.x = 1;
                        this.toWalk();
                     }
                     else
                     {
                        _loc6_ = GameFrame.battleModelManager.checkInRance(this.target.GetPosition(),seekTarget.GetPosition(),Vector2D.left,this.skillRange.clone(),seekTarget.gameObject.rect);
                        if(_loc6_)
                        {
                           _walkDir.x = -1;
                           this.toWalk();
                        }
                     }
                     if(_loc6_)
                     {
                        this._nowTime = this._totalTime;
                     }
                  }
               }
            }
            if(this.stopOut)
            {
               this.getSeekPos();
               _loc5_ = this._seekPos.clone();
               _loc5_ = _loc5_.subtract(this.target.GetPosition().clone());
               _loc5_.normalize();
               if(currDir > 0 && _loc5_.x < 0)
               {
                  this._nowTime = this._totalTime;
               }
               else if(currDir < 0 && _loc5_.x > 0)
               {
                  this._nowTime = this._totalTime;
               }
            }
         }
      }
   }
}

