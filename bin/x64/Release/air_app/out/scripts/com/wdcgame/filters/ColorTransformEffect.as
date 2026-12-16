package com.wdcgame.filters
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IDelete;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.ColorUtils;
   import flash.geom.ColorTransform;
   import models.GameData;
   import models.vo.UserVO;
   import prefabs.scripts.MagicWeaponEntity;
   
   public class ColorTransformEffect implements IAnimatable, IDelete
   {
      
      private var _glowStep:Number = 0.1;
      
      private var _glowT:Number = 0.55;
      
      private var _glow:Number = 0;
      
      private var _glowDir:int = 1;
      
      private var _gameObject:GameObject;
      
      private var _color:uint;
      
      private var _buff:BuffVO;
      
      private var _old:ColorTransform;
      
      private var _new:ColorTransform;
      
      private var _wait:int = 0;
      
      private var _alpha:Number;
      
      private var userVo:UserVO;
      
      public var deleted:Boolean;
      
      public function ColorTransformEffect(param1:uint, param2:Number, param3:GameObject, param4:BuffVO, param5:UserVO)
      {
         super();
         this.userVo = param5;
         this._alpha = param2;
         this._buff = param4;
         this._color = param1;
         this._gameObject = param3;
         Start();
      }
      
      public function getTime() : Number
      {
         if(_buff)
         {
            return _buff.totalTime - _buff.currentTime;
         }
         return 0;
      }
      
      public function Start() : void
      {
         var _loc8_:int = 0;
         var _loc1_:String = null;
         var _loc7_:GameObject = null;
         var _loc5_:MagicWeaponEntity = null;
         _old = new ColorTransform();
         _new = ColorUtils.getColorTransform(this._color,this._alpha);
         this._gameObject.transform.colorTransform = _new;
         GameFrame.juggler.add(this);
         var _loc2_:int = 1;
         var _loc4_:Vector.<UserVOBase> = GameFrame.battleModelManager.levelInfo.users;
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            if(_loc4_[_loc8_] && _loc4_[_loc8_].isMe)
            {
               _loc2_ = _loc4_[_loc8_].campId;
               break;
            }
            _loc8_++;
         }
         if(this.userVo.isMe == false && this.userVo.type == "role" && GameData.isDebug == false && this.userVo.campId != _loc2_)
         {
            this._gameObject.visible = false;
            _loc1_ = "MagicWeapon_" + this.userVo.userId + "_" + this.userVo.ps;
            _loc7_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc7_)
            {
               _loc5_ = _loc7_.getComponent(MagicWeaponEntity) as MagicWeaponEntity;
               if(_loc5_)
               {
                  _loc5_.hided = true;
               }
            }
         }
         var _loc3_:Array = [1700301,1700302,1700311,1700312];
         var _loc6_:Boolean = _loc3_.indexOf(this.userVo.charId) > -1;
         if(this.userVo.isMe == false && (GameFrame.battleModelManager.levelInfo.Config.countdownMode > 0 || _loc6_))
         {
            this._gameObject.visible = false;
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(_buff && _buff.Deleted)
         {
            Destroy();
         }
      }
      
      public function Destroy() : void
      {
         var _loc1_:String = null;
         var _loc5_:GameObject = null;
         var _loc3_:MagicWeaponEntity = null;
         if(this.deleted)
         {
            return;
         }
         this.deleted = true;
         this._gameObject.transform.colorTransform = _old;
         GameFrame.juggler.remove(this);
         if(this.userVo.isMe == false && this.userVo.type == "role" && GameData.isDebug == false)
         {
            this._gameObject.visible = true;
            _loc1_ = "MagicWeapon_" + this.userVo.userId + "_" + this.userVo.ps;
            _loc5_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc5_)
            {
               _loc3_ = _loc5_.getComponent(MagicWeaponEntity) as MagicWeaponEntity;
               if(_loc3_)
               {
                  _loc3_.hided = false;
               }
            }
         }
         var _loc2_:Array = [1700301,1700302,1700311,1700312];
         var _loc4_:Boolean = _loc2_.indexOf(this.userVo.charId) > -1;
         if(this.userVo.isMe == false && (GameFrame.battleModelManager.levelInfo.Config.countdownMode > 0 || _loc4_))
         {
            this._gameObject.visible = true;
         }
         this._buff = null;
         this._gameObject = null;
      }
   }
}

