package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import viewers.container.BattleMapBase;
   
   public class LoopBgEntity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var deleteByShowStageWin:Boolean;
      
      private var deleteByShowStageClear:Boolean;
      
      private var deleteByStageClear:Boolean;
      
      private var body:IComponent;
      
      private var _bgs:Array = [];
      
      private var moveAngle:int;
      
      private var moveSpeed:int;
      
      private var moveDistance:Number;
      
      private var canMove:Boolean;
      
      private var speed:Vector2D;
      
      private var _isInit:Boolean;
      
      private var repeat:int;
      
      public function LoopBgEntity(param1:ObjectVO)
      {
         super();
         this._objectVo = param1;
      }
      
      public function get objectVo() : ObjectVO
      {
         return _objectVo;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
         deleteByStageClear = false;
         if(this.objectVo.properties.hasOwnProperty("deleteByStageClear"))
         {
            deleteByStageClear = true;
         }
         deleteByShowStageClear = false;
         if(this.objectVo.properties.hasOwnProperty("deleteByShowStageClear"))
         {
            deleteByShowStageClear = true;
         }
         deleteByShowStageWin = false;
         if(this.objectVo.properties.hasOwnProperty("deleteByShowStageWin"))
         {
            deleteByShowStageWin = true;
         }
         this.moveDistance = this.objectVo.properties.moveDistance || 0;
         this.moveSpeed = this.objectVo.properties.moveSpeed || 0;
         this.moveAngle = this.objectVo.properties.moveAngle || 0;
         this.repeat = this.objectVo.properties.repeat || 0;
         speed = Vector2D.getV2(moveSpeed,0);
         speed.angle = MathUtils.jiaoDu2Hudu(moveAngle);
         speed.x = int(speed.x);
         speed.y = int(speed.y);
         canMove = true;
      }
      
      private function initBg() : void
      {
         var _loc10_:Array = null;
         var _loc12_:int = 0;
         var _loc5_:String = null;
         var _loc4_:TMXLayer = null;
         var _loc1_:Sprite = null;
         var _loc6_:Array = null;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:Bitmap = null;
         var _loc2_:Bitmap = null;
         var _loc11_:Array = null;
         if(_isInit)
         {
            return;
         }
         _isInit = true;
         var _loc7_:Vector2D = speed.clone().normalize();
         if(this.objectVo.properties.hasOwnProperty("bgs"))
         {
            _loc10_ = this.objectVo.properties.bgs.split(";");
            _loc12_ = 0;
            while(_loc12_ < _loc10_.length)
            {
               _loc5_ = _loc10_[_loc12_];
               _loc4_ = BattleMapBase.Ins.map.GetLayerByName(_loc5_);
               _loc1_ = _loc4_.layerVo.properties.loopContainer;
               if(!_loc4_.layerVo.properties.loopContainer)
               {
                  _loc1_ = new Sprite();
                  _loc4_.layerVo.properties.loopContainer = _loc1_;
                  _loc4_.layerVo.properties.loopSource = _loc4_.getChildAt(0);
               }
               else
               {
                  _loc1_.removeChildren();
               }
               if(this.objectVo.properties.reZeroX)
               {
                  _loc1_.x = 0;
               }
               if(this.objectVo.properties.reZeroY)
               {
                  _loc1_.y = 0;
               }
               _loc6_ = [];
               _loc6_.push(_loc4_.layerVo.properties.loopSource);
               _loc6_[0].visible = false;
               _loc4_.addChild(_loc1_);
               if(_loc6_[0] is Bitmap)
               {
                  _loc9_ = 0;
                  _loc8_ = 0;
                  if(repeat == 1)
                  {
                     _loc3_ = new Bitmap(_loc6_[0].bitmapData);
                     _loc3_.x = _loc9_ - _loc3_.width * _loc7_.x;
                     _loc3_.y = _loc8_ - _loc3_.height * _loc7_.y;
                     _loc1_.addChild(_loc3_);
                  }
                  _loc2_ = new Bitmap(_loc6_[0].bitmapData);
                  _loc1_.addChild(_loc2_);
                  if(this.objectVo.properties.positionByC)
                  {
                     _loc9_ = Math.abs(int(_loc1_.x / _loc6_[0].width) * _loc6_[0].width);
                     _loc8_ = Math.abs(int(_loc1_.y / _loc6_[0].height) * _loc6_[0].height);
                     SimpleTextLog.getIns().log2(this.objectVo.name,"name=" + _loc5_,"c.xy",_loc1_.x,_loc1_.y,"int.xy",int(_loc1_.x / _loc6_[0].width),int(_loc1_.y / _loc6_[0].height),"n.xy",_loc9_,_loc8_);
                     _loc2_.x = _loc9_;
                     _loc2_.y = _loc8_;
                     if(_loc3_)
                     {
                        _loc3_.x = _loc9_ - _loc3_.width * _loc7_.x;
                        _loc3_.y = _loc8_ - _loc3_.height * _loc7_.y;
                     }
                  }
               }
               _loc11_ = [_loc2_,_loc3_];
               if(_loc7_.x > 0)
               {
               }
               _bgs.push({
                  "c":_loc1_,
                  "w":_loc6_[0].width,
                  "h":_loc6_[0].height,
                  "oldBitmap":_loc6_[0],
                  "bitmaps":_loc11_,
                  "end":[_loc1_.x + moveDistance * _loc7_.x,_loc1_.y + moveDistance * _loc7_.y]
               });
               _loc12_++;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc8_:int = 0;
         var _loc4_:Sprite = null;
         var _loc2_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:Bitmap = null;
         super.doInAdvance(param1);
         if(isinTrigger && canMove)
         {
            initBg();
            _loc8_ = 0;
            while(_loc8_ < _bgs.length)
            {
               _loc4_ = _bgs[_loc8_].c;
               _loc2_ = Number(_bgs[_loc8_].w);
               _loc7_ = Number(_bgs[_loc8_].h);
               _loc6_ = _bgs[_loc8_].bitmaps;
               if(this.repeat == 0)
               {
                  _loc2_ = 2147483647;
                  _loc7_ = 2147483647;
               }
               _loc4_.x += speed.x * param1;
               _loc4_.y += speed.y * param1;
               _loc5_ = 0;
               while(_loc5_ < _loc6_.length)
               {
                  _loc3_ = _loc6_[_loc5_];
                  if(_loc3_)
                  {
                     if(speed.x > 0)
                     {
                        if(_loc4_.x > Math.abs(_loc3_.x) + _loc2_)
                        {
                           _loc3_.x -= _loc3_.width * 2;
                        }
                     }
                     else if(speed.x < 0)
                     {
                        if(Math.abs(_loc4_.x) > Math.abs(_loc3_.x) + _loc2_)
                        {
                           _loc3_.x += _loc3_.width * 2;
                        }
                     }
                     else if(speed.y > 0)
                     {
                        if(Math.abs(_loc4_.y) > Math.abs(_loc3_.y) + _loc7_)
                        {
                           _loc3_.y -= _loc3_.height * 2;
                        }
                     }
                     else if(speed.y < 0)
                     {
                        if(Math.abs(_loc4_.y) > Math.abs(_loc3_.y) + _loc7_)
                        {
                           _loc3_.y += _loc3_.height * 2;
                        }
                     }
                  }
                  _loc5_++;
               }
               if(moveDistance > 0)
               {
                  moveDistance -= speed.length * param1;
                  if(moveDistance <= 0)
                  {
                     canMove = false;
                     _loc4_.x = _bgs[_loc8_].end[0];
                     _loc4_.y = _bgs[_loc8_].end[1];
                     onMoveEnd();
                  }
               }
               _loc8_++;
            }
         }
         if(this.deleteByStageClear)
         {
            if(GameFrame.battleModelManager.getBossDead())
            {
               gameObject.FlagDelete();
            }
         }
         if(this.deleteByShowStageClear)
         {
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isShowStageClear)
            {
               this.onDeleteByShowStageClear();
               gameObject.FlagDelete();
            }
         }
         if(this.deleteByShowStageWin)
         {
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isWin)
            {
               this.onDeleteByShowStageWin();
               gameObject.FlagDelete();
            }
         }
      }
      
      private function onMoveEnd() : void
      {
         var _loc8_:int = 0;
         var _loc3_:Sprite = null;
         var _loc7_:Array = null;
         var _loc6_:int = 0;
         var _loc2_:Bitmap = null;
         var _loc1_:String = null;
         var _loc4_:GameObject = null;
         if(this.objectVo.properties.moveEndDeleteRepeatBg)
         {
            _loc8_ = 0;
            while(_loc8_ < _bgs.length)
            {
               _loc3_ = _bgs[_loc8_].c;
               _loc7_ = _bgs[_loc8_].bitmaps;
               _loc6_ = 1;
               while(_loc6_ < _loc7_.length)
               {
                  _loc2_ = _loc7_[_loc6_];
                  if(_loc2_ && _loc2_.parent && _loc2_.parent.contains(_loc2_))
                  {
                     _loc2_.parent.removeChild(_loc2_);
                  }
                  _loc6_++;
               }
               _loc8_++;
            }
            _bgs.length = 0;
         }
         var _loc5_:String = this.objectVo.properties.moveEndTrigger;
         if(_loc5_)
         {
            _loc1_ = _loc5_;
            _loc4_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc4_)
            {
               _loc4_.TriggerIn(this.gameObject);
            }
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         SimpleTextLog.getIns().log2("TriggerIn");
         canMove = true;
      }
      
      protected function onDeleteByShowStageWin() : void
      {
      }
      
      protected function onDeleteByShowStageClear() : void
      {
      }
   }
}

