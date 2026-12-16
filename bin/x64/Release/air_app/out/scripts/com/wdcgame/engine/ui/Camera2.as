package com.wdcgame.engine.ui
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.IEntity;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.TransFormUtils;
   import com.wdcgame.utils.Vector2D;
   import flash.display.DisplayObject;
   import flash.display.Shape;
   import flash.display.Stage;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import nape.phys.Body;
   
   public class Camera2 implements IAnimatable
   {
      
      public static var Ins:Camera2;
      
      private var _view:DisplayObject;
      
      private var _target1:IEntity;
      
      private var _viewPort:Rectangle;
      
      private var _stagePort:Rectangle;
      
      private var _manrec:Rectangle = new Rectangle();
      
      private var _test1:Boolean;
      
      private var _viewCen:Number = NaN;
      
      private var w1:Body;
      
      private var w2:Body;
      
      private var _lookPostion:Vector2D;
      
      private var _locked:Boolean;
      
      private var _scale:Number = 1;
      
      private var _toScale:Number = 1;
      
      private var _zoomSpeed:Number = 0.3;
      
      private var _zoomMinDis:Number = 0.005;
      
      private var _moveSpeed:Number = 1;
      
      private var _targets:Vector.<GameObject>;
      
      private var _minx:Number;
      
      private var _miny:Number;
      
      private var _maxx:Number;
      
      private var _maxy:Number;
      
      private var _debugShape:Shape;
      
      private var targetPos:Vector2D = Vector2D.zero;
      
      private var _levParam:LevelParam;
      
      private var _lasetX:Number;
      
      private var _inShake:Boolean;
      
      private var ar:Array;
      
      private var _oldMax:Matrix;
      
      private var _lasetScale:Object;
      
      private var __two:Boolean = true;
      
      private var _goingNext:Boolean;
      
      private var _stayTime:Number;
      
      private var _lockedCurrTime:Number = 0;
      
      private var _lockedBack:Boolean = true;
      
      private var _bound:Rectangle;
      
      private var _oldPoint:Point = new Point();
      
      private var _initX:int;
      
      private var nocal:Boolean;
      
      private var _isPause:Boolean;
      
      private var _tempV1:Vector2D;
      
      private var _realTX:Number = 0;
      
      public function Camera2(param1:DisplayObject, param2:Rectangle, param3:Rectangle, param4:LevelParam = null)
      {
         super();
         this._levParam = param4;
         _stagePort = param3;
         _viewPort = param2;
         _view = param1;
         Ins = this;
      }
      
      public function get realTX() : Number
      {
         return _realTX;
      }
      
      public function get isPause() : Boolean
      {
         return _isPause;
      }
      
      public function set isPause(param1:Boolean) : void
      {
         _isPause = param1;
      }
      
      public function get lockedBack() : Boolean
      {
         return _lockedBack;
      }
      
      public function get maxx() : Number
      {
         return _maxx;
      }
      
      public function get minx() : Number
      {
         return _minx;
      }
      
      public function get realMinx() : Number
      {
         return _levParam.getMinx();
      }
      
      public function get locked() : Boolean
      {
         return _locked;
      }
      
      public function get scale() : Number
      {
         return _scale;
      }
      
      public function Debug(param1:Stage) : void
      {
         var _loc2_:Shape = new Shape();
         _loc2_.graphics.lineStyle(1,16711680);
         _loc2_.graphics.drawRect(0,0,viewPort.width,viewPort.height);
         _loc2_.graphics.lineStyle(1,16776960);
         _loc2_.graphics.drawRect(0,0,stagePort.width,stagePort.height);
         _loc2_.graphics.endFill();
         param1.addChild(_loc2_);
      }
      
      public function follow(param1:IEntity) : void
      {
         this._target1 = param1;
      }
      
      public function InitX(param1:int) : void
      {
         this._initX = param1;
      }
      
      public function follows(param1:Vector.<GameObject>) : void
      {
         this._targets = param1;
      }
      
      public function LookAt(param1:Vector2D, param2:Number = 0.2, param3:Number = 1) : void
      {
         if(param1 == null)
         {
            _locked = false;
            _lookPostion = null;
         }
         else
         {
            _lockedCurrTime = 0;
            _locked = true;
            _lockedBack = false;
            _lookPostion = param1;
            this._stayTime = param3;
         }
         _moveSpeed = param2;
      }
      
      private function getRec(param1:Point) : Rectangle
      {
         if(!param1)
         {
            return new Rectangle();
         }
         return new Rectangle(param1.x - _viewPort.width / 2,param1.y - _viewPort.height / 2,_viewPort.width,_viewPort.height);
      }
      
      private function getTargetMaxX() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:int = 0;
         if(_target1)
         {
            _loc1_ = _target1.GetPosition().x;
         }
         else if(_targets)
         {
            _loc1_ = _targets[0].Position.x;
            _loc2_ = 1;
            while(_loc2_ < _targets.length)
            {
               if(!_targets[_loc2_].isDie)
               {
                  if(_targets[_loc2_].Position.x > _loc1_)
                  {
                     _loc1_ = _targets[_loc2_].Position.x;
                  }
               }
               _loc2_++;
            }
         }
         return _loc1_;
      }
      
      private function getMinX() : Number
      {
         var _loc1_:Number = targetPos.x * this.getNowScale();
         _loc1_ -= this._viewPort.width / 2;
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      private function getMaxX() : Number
      {
         var _loc1_:Number = targetPos.x * this.getNowScale();
         return _loc1_ + this._viewPort.width / 2;
      }
      
      private function getMinY() : Number
      {
         var _loc1_:Number = targetPos.y * this.getNowScale();
         _loc1_ -= this._viewPort.height / 2;
         return 0;
      }
      
      private function getMaxY() : Number
      {
         var _loc1_:Number = targetPos.y * this.getNowScale();
         _loc1_ += this._viewPort.height / 2;
         if(stagePort)
         {
            if(_loc1_ > this._stagePort.height * this.getNowScale())
            {
               _loc1_ = this._stagePort.height * this.getNowScale();
            }
         }
         return _loc1_;
      }
      
      private function getTargetMinX() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:int = 0;
         if(_target1)
         {
            _loc1_ = 0;
         }
         else if(_targets)
         {
            _loc1_ = _targets[0].Position.x;
            _loc2_ = 1;
            while(_loc2_ < _targets.length)
            {
               if(!_targets[_loc2_].isDie)
               {
                  if(_targets[_loc2_].Position.x < _loc1_)
                  {
                     _loc1_ = _targets[_loc2_].Position.x;
                  }
               }
               _loc2_++;
            }
         }
         return _loc1_;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Boolean = true;
         if(_targets && _targets.length > 0)
         {
            _loc3_ = 0;
            _loc3_ = 0;
            while(_loc3_ < _targets.length)
            {
               if(_targets[_loc3_].isDie == false)
               {
                  _loc2_ = false;
               }
               _loc3_++;
            }
         }
         if(_targets && _loc2_)
         {
            return;
         }
         doInAdvance(param1);
         if(_levParam && this.minx / this.scale >= this.realMinx)
         {
            this._goingNext = false;
         }
      }
      
      private function doInAdvance(param1:Number) : void
      {
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc10_:Object = null;
         var _loc8_:Matrix = null;
         _loc6_ = NaN;
         _loc3_ = NaN;
         var _loc4_:Number = NaN;
         if(_isPause)
         {
            return;
         }
         var _loc9_:Matrix = _view.transform.matrix;
         if(_target1)
         {
            targetPos.setXY(_target1.GetPosition().x,_target1.GetPosition().y);
         }
         else if(_targets && _targets.length > 0)
         {
            _loc11_ = 0;
            if(!_tempV1)
            {
               _tempV1 = Vector2D.weak(0,0);
            }
            else
            {
               _tempV1.setXY(0,0);
            }
            _loc12_ = 0;
            while(_loc12_ < _targets.length)
            {
               if(!_targets[_loc12_].isDie)
               {
                  _tempV1.x += _targets[_loc12_].Position.x;
                  _tempV1.y += _targets[_loc12_].Position.y;
                  _loc11_++;
               }
               _loc12_++;
            }
            _tempV1.x /= _loc11_;
            _tempV1.y /= _loc11_;
            targetPos.setXY(_tempV1.x,_tempV1.y);
         }
         if(_locked)
         {
            targetPos.setXY(_lookPostion.x,_lookPostion.y);
            _lockedCurrTime += param1;
            if(_lockedCurrTime >= _stayTime)
            {
               LookAt(null);
               return;
            }
            if(this.nocal)
            {
               _loc6_ = targetPos.x - this._viewPort.width / 2;
               _loc3_ = targetPos.y - this._viewPort.height;
               _loc6_ *= -1;
               _loc3_ *= -1;
               _oldPoint.x = _loc6_;
               _oldPoint.y = _loc3_;
               _viewPort.x = _loc6_;
               _viewPort.y = _loc3_;
               _view.x = _loc6_;
               _view.y = _loc3_;
               return;
            }
         }
         if(_inShake)
         {
            if(ar.length == 0)
            {
               _inShake = false;
               return;
            }
            _loc10_ = ar.shift();
            _loc8_ = _oldMax.clone();
            _loc8_.ty = _loc8_.ty + _loc10_.offestY;
            if(_loc8_.ty > 0)
            {
               _loc8_.ty = 0;
            }
            if(_loc8_.ty < _viewPort.y)
            {
               _loc8_.ty = _viewPort.y;
            }
            _view.transform.matrix = _loc8_;
            return;
         }
         var _loc2_:Point = new Point(targetPos.x,targetPos.y);
         if(!_bound)
         {
            _bound = this._view.getBounds(null);
         }
         _loc2_.x /= _bound.width;
         _loc2_.y /= _bound.height;
         if(Math.abs(_toScale - scale) > _zoomMinDis)
         {
            TransFormUtils.scaleLerp(this._view,_toScale,_toScale,_loc2_);
         }
         var _loc7_:Number = targetPos.x * this.getNowScale();
         var _loc5_:Number = targetPos.y * this.getNowScale();
         _loc6_ = _loc7_ - this._viewPort.width / 2;
         _loc3_ = _loc5_ - this._viewPort.height / 2;
         _loc6_ *= -1;
         _loc3_ *= -1;
         if(__two)
         {
            _loc6_ *= -1;
            _loc3_ *= -1;
            if(_levParam)
            {
               _minx = _levParam.getMinx() * this.scale;
               if(_minx < 0)
               {
                  _minx = 0;
               }
               _maxx = _levParam.getMaxx() * this.scale;
               _miny = _levParam.getMiny() * this.scale;
               if(_miny < 0)
               {
                  _miny = 0;
               }
               _maxy = _levParam.getMaxy() * this.scale;
               if(_goingNext)
               {
                  if(_loc6_ < _levParam.getMinx() * this.scale)
                  {
                     if(isNaN(_lasetX) || _lasetScale != this.scale)
                     {
                        _lasetX = -_view.x;
                        _lasetScale = this.scale;
                     }
                     if(_loc6_ >= _lasetX)
                     {
                        _lasetX = _loc6_;
                     }
                     _minx = _lasetX;
                  }
                  else
                  {
                     _lasetX = NaN;
                  }
               }
            }
            else
            {
               _minx = getMinX();
               _maxx = getMaxX();
               _miny = getMinY();
               _maxy = getMaxY();
            }
            _loc4_ = _minx;
            if(_loc4_ < 0)
            {
               _loc4_ = 0;
            }
            if(_loc6_ < _loc4_)
            {
               _loc6_ = _loc4_;
            }
            else if(_loc6_ > _maxx - this._viewPort.width)
            {
               _loc6_ = _maxx - this._viewPort.width;
            }
            _loc6_ *= -1;
            if(_loc3_ < _miny)
            {
               _loc3_ = _miny;
            }
            else if(_loc3_ > _maxy - this._viewPort.height)
            {
               _loc3_ = _maxy - this._viewPort.height;
            }
            _loc3_ *= -1;
            if(_locked == false && Math.abs(_view.x - _loc6_) < 10)
            {
               _lockedBack = true;
            }
            this._realTX = _loc6_;
            _loc6_ = MathUtils.lerp(_view.x,_loc6_,_moveSpeed);
            _loc3_ = MathUtils.lerp(_view.y,_loc3_,_moveSpeed);
         }
         if(_oldPoint.x == _loc6_ && _oldPoint.y == _loc3_)
         {
            return;
         }
         _oldPoint.x = _loc6_;
         _oldPoint.y = _loc3_;
         _viewPort.x = _loc6_;
         _viewPort.y = _loc3_;
         _view.x = _loc6_;
         _view.y = _loc3_;
      }
      
      private function debug(param1:Number, param2:Number) : void
      {
         if(!_debugShape)
         {
            _debugShape = new Shape();
            _debugShape.graphics.beginFill(16711680);
            _debugShape.graphics.drawCircle(0,0,10);
            _debugShape.graphics.endFill();
            GameFrame.scene.addChild(_debugShape);
         }
         _debugShape.x = param1;
         _debugShape.y = param2;
      }
      
      public function get stagePort() : Rectangle
      {
         return _stagePort;
      }
      
      public function get viewPort() : Rectangle
      {
         return _viewPort;
      }
      
      public function ZoomTo(param1:Number) : void
      {
         _toScale = param1;
      }
      
      private function getNowScale() : Number
      {
         _scale = this._view.scaleX;
         return _scale;
      }
      
      private function setNowScale(param1:Number) : void
      {
         _scale = param1;
         this._view.scaleX = this._view.scaleY = scale;
      }
      
      public function gotoNextScreen(param1:Number) : void
      {
         this._moveSpeed = param1;
         _goingNext = true;
      }
      
      public function destroy() : void
      {
         _manrec = null;
         _stagePort = null;
         _target1 = null;
         _targets = null;
         _view = null;
         _viewPort = null;
         _levParam = null;
         _tempV1 = null;
      }
      
      public function Shake() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:int = 0;
         _inShake = true;
         ar = [];
         _oldMax = this._view.transform.matrix.clone();
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc2_ = {};
            _loc1_ = 1;
            if(GameFrame.battleModelManager.getRandom("Shake1") < 0.5)
            {
               _loc1_ = -1;
            }
            _loc2_.offestY = GameFrame.battleModelManager.getRandom("Shake2") * 10 * _loc1_;
            ar.push(_loc2_);
            _loc3_++;
         }
         ar.push({"offestY":0});
      }
      
      public function SetNocal(param1:Boolean) : void
      {
         this.nocal = param1;
      }
   }
}

