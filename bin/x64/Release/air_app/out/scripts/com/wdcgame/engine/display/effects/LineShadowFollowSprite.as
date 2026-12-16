package com.wdcgame.engine.display.effects
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import flash.display.Sprite;
   
   public class LineShadowFollowSprite extends Sprite implements IAnimatable
   {
      
      private var _lines:Vector.<LineShadowFollow>;
      
      private var _needToDie:Boolean;
      
      private var _hasUpDown:Boolean;
      
      public function LineShadowFollowSprite()
      {
         super();
         _lines = new Vector.<LineShadowFollow>();
         this.mouseChildren = this.mouseEnabled = false;
         this.cacheAsBitmap = true;
      }
      
      public function addLine(param1:int, param2:int, param3:int, param4:int, param5:int, param6:uint, param7:int) : void
      {
         var _loc8_:LineShadowFollow = new LineShadowFollow(param1,param2,param3,param4,param5,param6);
         _lines.push(_loc8_);
         addChild(_loc8_);
         _loc8_.y = param7;
      }
      
      public function updown() : void
      {
         _hasUpDown = true;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:LineShadowFollow = null;
         _loc3_ = _lines.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = _lines[_loc3_];
            _loc2_.advanceTime(param1);
            if(_hasUpDown)
            {
               _loc2_.updown();
            }
            if(_loc2_.deleted)
            {
               _lines.splice(_loc3_,1);
            }
            _loc3_--;
         }
         if(_needToDie && _lines.length == 0)
         {
            if(GameFrame.juggler)
            {
               GameFrame.juggler.remove(this);
            }
            if(this.parent)
            {
               this.parent.removeChild(this);
            }
            if(this.parent is GameObject)
            {
               GameObject(this.parent).Destroy();
            }
         }
      }
      
      public function setToDie() : void
      {
         _needToDie = true;
      }
   }
}

