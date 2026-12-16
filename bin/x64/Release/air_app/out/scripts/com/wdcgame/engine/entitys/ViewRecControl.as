package com.wdcgame.engine.entitys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import flash.geom.Rectangle;
   
   public class ViewRecControl extends ComponentBase implements IViewControl, IPatrolViewControl
   {
      
      private var _rectangle:Rectangle;
      
      private var _views:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var lastCheckTime:Number = 0;
      
      private var debug:Boolean;
      
      public function ViewRecControl(param1:Rectangle, param2:Boolean = false)
      {
         this.debug = param2;
         this._rectangle = param1;
         super();
      }
      
      protected function getDebugLineStyleThick() : Number
      {
         return 1;
      }
      
      protected function getDebugLineStyleColor() : uint
      {
         return 0;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(this.debug)
         {
            this.Display.graphics.lineStyle(getDebugLineStyleThick(),getDebugLineStyleColor());
            this.Display.graphics.beginFill(0,0);
            this.Display.graphics.drawRect(this._rectangle.x,this._rectangle.y,this._rectangle.width,this._rectangle.height);
            this.Display.graphics.endFill();
            this.Display.cacheAsBitmap = true;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      public function get views() : Vector.<GameObject>
      {
         return _views;
      }
      
      public function Check() : void
      {
         if(GameFrame.time - lastCheckTime > 1)
         {
            this.Refresh();
         }
      }
      
      public function Refresh() : void
      {
         var _loc5_:int = 0;
         var _loc2_:CharEntity = null;
         var _loc1_:Boolean = false;
         lastCheckTime = GameFrame.time;
         _views.length = 0;
         var _loc4_:Vector.<GameObject> = GameObject.FindGameObjectsByNoCampIdMan(this.gameObject.campId);
         var _loc3_:Boolean = false;
         if(this.getChar() && this.getChar().hasNoHideEffect())
         {
            _loc3_ = true;
         }
         if(this is AttackRecViewControl)
         {
         }
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = GameFrame.battleModelManager.checkInRance(this.gameObject.Position,_loc4_[_loc5_].Position,this.gameObject.Direction,this._rectangle,_loc4_[_loc5_].rect);
            _loc2_ = _loc4_[_loc5_].getComponent(CharEntity) as CharEntity;
            if(!(_loc2_ && _loc2_.userVo && (_loc2_.userVo.charId == 2042 || _loc2_.userVo.charId == 2043) || _loc2_ && _loc2_.userVo && _loc2_.userVo.charId == 700306))
            {
               if(!_loc1_)
               {
                  if(_loc2_ && _loc2_.isHatred)
                  {
                     _loc1_ = true;
                  }
                  if(this is AttackRecViewControl)
                  {
                     if(!_loc1_)
                     {
                        if(_loc2_.userVo && _loc2_.userVo.configVo && _loc2_.userVo.configVo.bodyRec)
                        {
                           _loc1_ = GameFrame.battleModelManager.checkInRance(this.gameObject.Position,_loc4_[_loc5_].Position,this.gameObject.Direction,this._rectangle,_loc2_.userVo.configVo.bodyRec,_loc2_.GetDirection().clone());
                        }
                     }
                  }
                  if(_loc2_ && _loc2_.isHide && !_loc3_)
                  {
                     _loc1_ = false;
                  }
               }
               if(_loc1_)
               {
                  _loc2_ = _loc4_[_loc5_].getComponent(CharEntity) as CharEntity;
                  if(_loc2_ && (_loc2_.isHide == false || _loc3_))
                  {
                     _views.push(_loc4_[_loc5_]);
                  }
               }
            }
            _loc5_++;
         }
      }
      
      public function Refresh2() : void
      {
         var _loc5_:int = 0;
         var _loc2_:CharEntity = null;
         var _loc1_:Boolean = false;
         var _loc3_:Boolean = false;
         if(this.getChar() && this.getChar().hasNoHideEffect())
         {
            _loc3_ = true;
         }
         _views.length = 0;
         var _loc4_:Vector.<GameObject> = GameObject.FindGameObjectsByNoCampIdMan(this.gameObject.campId);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = GameFrame.battleModelManager.checkInRance(this.gameObject.Position,_loc4_[_loc5_].Position,this.gameObject.Direction,this._rectangle,_loc4_[_loc5_].rect);
            _loc2_ = _loc4_[_loc5_].getComponent(CharEntity) as CharEntity;
            if(!(_loc2_ && _loc2_.userVo && (_loc2_.userVo.charId == 2042 || _loc2_.userVo.charId == 2043) || _loc2_ && _loc2_.userVo && _loc2_.userVo.charId == 700306))
            {
               if(_loc1_)
               {
                  _loc2_ = _loc4_[_loc5_].getComponent(CharEntity) as CharEntity;
                  if(_loc2_ && (_loc2_.isHide == false || _loc3_))
                  {
                     _views.push(_loc4_[_loc5_]);
                  }
               }
            }
            _loc5_++;
         }
      }
      
      protected function getChar() : CharEntity
      {
         var _loc1_:* = null;
         if(this.gameObject)
         {
            return this.gameObject.getComponent(CharEntity) as CharEntity;
         }
         return null;
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(!_rectangle)
         {
         }
         if(_views)
         {
            _views.length = 0;
         }
      }
   }
}

