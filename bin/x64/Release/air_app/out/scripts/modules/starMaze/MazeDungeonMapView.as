package modules.starMaze
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.utils.Vector2D;
   import com.ywxgame.models.manager.TipsStageMove;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import xingdou.MazeDungeonManager;
   import xingdou.MazeNode;
   import xingdou.MazeNodeView;
   
   public class MazeDungeonMapView extends Sprite
   {
      
      private var _mapArr:Array;
      
      private var nodeArr:Array;
      
      private var _backSpr:Sprite;
      
      private var _currentmc:Object;
      
      private var _eventArr:Array;
      
      private var _pos:Object;
      
      private var _lineBitmap:Bitmap;
      
      private var _lastPoint:Point;
      
      private var xulen:int = 20;
      
      private var konglen:int = 20;
      
      private var _drawPoins:Vector.<Vector2D> = new Vector.<Vector2D>();
      
      private var _lines:Array = [];
      
      private var rectTips:Array = [];
      
      public function MazeDungeonMapView(param1:Object)
      {
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:Number = NaN;
         var _loc4_:int = 0;
         var _loc3_:MazeNode = null;
         var _loc9_:String = null;
         super();
         this._eventArr = param1.event;
         this._mapArr = param1.map;
         this._pos = param1.pos;
         _backSpr = new Sprite();
         this.addChild(_backSpr);
         this._backSpr.cacheAsBitmap = true;
         _lineBitmap = new Bitmap();
         this.addChild(_lineBitmap);
         this._backSpr.mouseEnabled = this._backSpr.mouseChildren = false;
         this._backSpr.graphics.lineStyle(MazeDungeonManager.getIns().GetDeployConfig().lineSize,MazeDungeonManager.getIns().GetDeployConfig().lineColor);
         var _loc7_:Object = MazeDungeonManager.getIns().iconTip;
         nodeArr = [];
         var _loc5_:String = null;
         var _loc11_:Class = null;
         var _loc2_:Class = AssetManager.getIns().getClass("starMaze","icon_light");
         _loc10_ = 0;
         while(_loc10_ < this._mapArr.length)
         {
            nodeArr[_loc10_] = [];
            _loc8_ = 0;
            while(_loc8_ < this._mapArr[_loc10_].length)
            {
               _loc6_ = 30;
               _loc4_ = -1;
               if(Math.random() > 0.5)
               {
                  _loc4_ = 1;
               }
               _loc6_ *= _loc4_;
               _loc6_ = _loc6_ * Math.random();
               _loc3_ = new MazeNode();
               _loc3_.event = _eventArr[_loc10_][_loc8_];
               _loc5_ = null;
               _loc11_ = null;
               if(!(_loc3_.event[0] == 0 && _loc3_.event[1] == 0))
               {
                  _loc5_ = "icon_" + _loc3_.event[0];
               }
               if(_loc5_)
               {
                  _loc11_ = AssetManager.getIns().getClass("starMaze",_loc5_);
               }
               _loc3_.mc = new MazeNodeView(_loc3_,_loc11_,_loc2_);
               _loc3_.mc.x = 100 + _loc10_ * MazeDungeonManager.getIns().GetDeployConfig().hGap;
               _loc3_.mc.y = 100 + _loc8_ * MazeDungeonManager.getIns().GetDeployConfig().vGap + _loc6_;
               _loc3_.rowNum = _loc10_;
               _loc3_.index = _loc8_;
               _loc3_.state = "close";
               if(!this._pos)
               {
                  if(_loc10_ == 0)
                  {
                     _loc3_.state = "open";
                  }
               }
               _loc3_.mc.UpdateState();
               _loc3_.mc.SetEnabled(false);
               this.addChild(_loc3_.mc);
               nodeArr[_loc10_][_loc8_] = _loc3_;
               _loc3_.nextIndexs = this._mapArr[_loc10_][_loc8_];
               if(_loc5_)
               {
                  _loc9_ = _loc7_[_loc5_.split("_")[1]];
                  rectTips.push({
                     "rect":TipsStageMove.getIns().getDisplayRect(_loc3_.mc),
                     "tip":_loc9_
                  });
               }
               _loc8_++;
            }
            _loc10_++;
         }
         this.build(0);
         ApplicationFacade.getInstance().registerMediator(new MazeDungeonMapViewMediator(this));
         this.addEventListener("enterFrame",one);
         this.addEventListener("addedToStage",onAddStage);
      }
      
      protected function onAddStage(param1:Event) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:Rectangle = null;
         TipsStageMove.getIns().initStageMoveEvent(this,this.stage);
         _loc4_ = 0;
         while(_loc4_ < rectTips.length)
         {
            _loc2_ = rectTips[_loc4_];
            _loc3_ = _loc2_.rect;
            _loc3_.x -= _loc3_.width / 2;
            _loc3_.y -= _loc3_.height / 2;
            TipsStageMove.getIns().addEvent(_loc3_,_loc4_,0,_loc2_.tip);
            _loc4_++;
         }
      }
      
      protected function one(param1:Event) : void
      {
         var _loc2_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc3_:int = 50;
         while(_loc3_ > 0)
         {
            if(this._drawPoins.length > 0)
            {
               _loc2_ = this._drawPoins.shift();
               _loc4_ = this._drawPoins.shift();
               this._backSpr.graphics.moveTo(_loc2_.x,_loc2_.y);
               this._backSpr.graphics.lineTo(_loc4_.x,_loc4_.y);
            }
            _loc3_--;
         }
      }
      
      public function onGoto(param1:Object) : void
      {
         this._backSpr.graphics.clear();
         this._backSpr.graphics.lineStyle(MazeDungeonManager.getIns().GetDeployConfig().lineSize,MazeDungeonManager.getIns().GetDeployConfig().lineColor);
         _drawPoins.length = 0;
         _lines.length = 0;
         this._pos = param1;
         this.build(0);
      }
      
      protected function onMd(param1:MouseEvent) : void
      {
         param1.currentTarget.startDrag();
         _currentmc = param1.currentTarget;
         this.stage.addEventListener("mouseUp",onMup);
         this.stage.addEventListener("mouseMove",onMv);
         this.stage.addEventListener("mouseLeave",onMouseLeave);
      }
      
      protected function onMouseLeave(param1:Event) : void
      {
         onMup(null);
      }
      
      protected function onMv(param1:MouseEvent) : void
      {
         this._backSpr.graphics.clear();
         this._backSpr.graphics.lineStyle(MazeDungeonManager.getIns().GetDeployConfig().lineSize,MazeDungeonManager.getIns().GetDeployConfig().lineColor);
         this.build(0);
      }
      
      protected function onMup(param1:MouseEvent) : void
      {
         if(_currentmc)
         {
            _currentmc.stopDrag();
         }
         _currentmc = null;
         this.stage.removeEventListener("mouseMove",onMv);
         this.stage.removeEventListener("mouseUp",onMup);
         this.stage.removeEventListener("mouseLeave",onMouseLeave);
      }
      
      private function build(param1:int) : void
      {
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:MazeNode = null;
         var _loc9_:int = 0;
         var _loc5_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc6_:Vector.<MazeNode> = undefined;
         var _loc8_:int = 0;
         _lastPoint = null;
         var _loc3_:MazeNode = nodeArr[0][param1];
         showNode(_loc3_);
         _loc3_ = nodeArr[0][1];
         showNode(_loc3_);
         _loc3_ = nodeArr[0][2];
         showNode(_loc3_);
         _loc10_ = 0;
         while(_loc10_ < nodeArr.length)
         {
            _loc7_ = 0;
            while(_loc7_ < nodeArr[_loc10_].length)
            {
               _loc2_ = nodeArr[_loc10_][_loc7_];
               _loc2_.posData = null;
               _loc2_.state = "close";
               _loc9_ = 0;
               while(_loc9_ < MazeDungeonManager.getIns().posHistory.length)
               {
                  if(MazeDungeonManager.getIns().posHistory[_loc9_][0] == _loc2_.rowNum && MazeDungeonManager.getIns().posHistory[_loc9_][1] == _loc2_.index)
                  {
                     _loc2_.state = "passed";
                  }
                  _loc9_++;
               }
               _loc7_++;
            }
            _loc10_++;
         }
         _loc10_ = _loc7_ = 0;
         _loc10_ = 0;
         while(_loc10_ < nodeArr.length)
         {
            _loc7_ = 0;
            while(_loc7_ < nodeArr[_loc10_].length)
            {
               _loc2_ = nodeArr[_loc10_][_loc7_];
               _loc5_ = false;
               if(this._pos)
               {
                  if(_loc2_.rowNum == this._pos.x && _loc2_.index == this._pos.y)
                  {
                     _lastPoint = new Point(_loc2_.mc.x,_loc2_.mc.y);
                     _loc2_.hasEnter = true;
                     _loc2_.hasPass = this._pos.status == 1;
                     _loc2_.state = "active";
                     _loc2_.posData = MazeDungeonManager.getIns().pos;
                     _loc4_ = false;
                     _loc4_ = _loc2_.hasPass;
                     if(_loc2_.hasPass)
                     {
                        _loc2_.state = "passed";
                        MazeDungeonManager.getIns().posHistory.push([_loc2_.rowNum,_loc2_.index]);
                     }
                     if(_loc4_)
                     {
                        _loc6_ = this.getNexts(_loc2_);
                        _loc8_ = 0;
                        while(_loc8_ < _loc6_.length)
                        {
                           _loc6_[_loc8_].state = "open";
                           _loc8_++;
                        }
                     }
                  }
               }
               else if(_loc10_ == 0)
               {
                  _loc2_.state = "open";
               }
               _loc2_.mc.UpdateState();
               if(_loc2_ && _loc2_.connected == false)
               {
                  _loc2_.mc.ShowNotConnect();
               }
               _loc7_++;
            }
            _loc10_++;
         }
         if(_lineBitmap.bitmapData)
         {
            _lineBitmap.bitmapData.dispose();
         }
         if(this.stage)
         {
            onAddeToStage(null);
         }
         else
         {
            addEventListener("addedToStage",onAddeToStage);
         }
      }
      
      protected function onAddeToStage(param1:Event) : void
      {
         var _loc2_:Number = NaN;
         removeEventListener("addedToStage",onAddeToStage);
         if(_lastPoint)
         {
            if(_lastPoint.x > 940 / 2)
            {
               _loc2_ = 940 / 2 - _lastPoint.x;
               if(_loc2_ < 940 - this.width)
               {
                  _loc2_ = 940 - this.width;
               }
               if(parent)
               {
                  if(param1)
                  {
                     ApplicationFacade.getInstance().sendNotification("NF_MAP_CURRENT_POS",new Point(_loc2_,0));
                  }
                  else
                  {
                     ApplicationFacade.getInstance().sendNotification("NF_MAP_CURRENT_POS",new Point(_loc2_,0),"tween");
                  }
               }
            }
         }
      }
      
      private function getNexts(param1:MazeNode) : Vector.<MazeNode>
      {
         var _loc5_:int = 0;
         var _loc4_:MazeNode = null;
         var _loc2_:Vector.<MazeNode> = new Vector.<MazeNode>();
         var _loc3_:Array = param1.nextIndexs;
         if(param1.rowNum + 1 < nodeArr.length)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = nodeArr[param1.rowNum + 1][_loc3_[_loc5_]];
               _loc2_.push(_loc4_);
               _loc5_++;
            }
         }
         return _loc2_;
      }
      
      private function showNode(param1:MazeNode) : void
      {
         var _loc17_:MazeNodeView = null;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc12_:MazeNode = null;
         var _loc11_:MazeNodeView = null;
         var _loc22_:Boolean = false;
         var _loc2_:String = null;
         var _loc3_:Boolean = false;
         var _loc20_:Boolean = false;
         var _loc19_:Boolean = false;
         var _loc7_:int = 0;
         var _loc13_:Vector2D = null;
         var _loc21_:Vector2D = null;
         var _loc15_:Vector2D = null;
         var _loc16_:int = 0;
         var _loc6_:int = 0;
         var _loc18_:Vector2D = null;
         var _loc14_:Vector2D = null;
         var _loc4_:int = 0;
         var _loc9_:Vector2D = null;
         if(param1.mc)
         {
            _loc17_ = param1.mc;
         }
         if(param1.rowNum + 1 < nodeArr.length)
         {
            _loc5_ = int(param1.nextIndexs.length);
            _loc8_ = 0;
            while(_loc8_ < _loc5_)
            {
               _loc10_ = int(param1.nextIndexs[_loc8_]);
               _loc12_ = nodeArr[param1.rowNum + 1][_loc10_];
               if(_loc12_)
               {
                  _loc11_ = _loc12_.mc;
                  _loc12_.connected = true;
                  param1.connected = true;
                  _loc22_ = false;
                  _loc2_ = param1.rowNum + "" + param1.index + "" + _loc12_.rowNum + "" + _loc12_.index;
                  if(_lines.indexOf(_loc2_) > -1)
                  {
                     _loc22_ = true;
                  }
                  else
                  {
                     _lines.push(_loc2_);
                  }
                  if(_loc22_ == false)
                  {
                     _loc3_ = false;
                     _loc20_ = false;
                     _loc19_ = false;
                     _loc7_ = 0;
                     while(_loc7_ < MazeDungeonManager.getIns().posHistory.length)
                     {
                        if(MazeDungeonManager.getIns().posHistory[_loc7_][0] == _loc12_.rowNum && MazeDungeonManager.getIns().posHistory[_loc7_][1] == _loc12_.index)
                        {
                           _loc20_ = true;
                        }
                        if(MazeDungeonManager.getIns().posHistory[_loc7_][0] == param1.rowNum && MazeDungeonManager.getIns().posHistory[_loc7_][1] == param1.index)
                        {
                           _loc19_ = true;
                        }
                        _loc7_++;
                     }
                     if(_loc20_ && _loc19_)
                     {
                        _loc3_ = true;
                     }
                     _loc13_ = new Vector2D(_loc17_.x,_loc17_.y);
                     _loc21_ = new Vector2D(_loc11_.x,_loc11_.y);
                     _loc15_ = _loc21_.subtract(_loc13_);
                     _loc16_ = _loc15_.length;
                     _loc15_.normalize();
                     if(_loc3_ == false)
                     {
                        _loc6_ = Math.ceil(_loc16_ / (xulen + konglen));
                        _loc18_ = _loc15_.multiply(xulen);
                        _loc18_.length = xulen;
                        _loc14_ = _loc15_.multiply(xulen + konglen);
                        _loc14_.length = xulen + konglen;
                        _loc4_ = 0;
                        while(_loc6_ > 0)
                        {
                           _loc21_ = _loc13_.add(_loc18_);
                           _loc9_ = _loc21_.subtract(_loc13_);
                           if(_loc4_ >= _loc16_)
                           {
                              _loc21_.setXY(_loc11_.x,_loc11_.y);
                              _loc6_ = 0;
                           }
                           _loc4_ += xulen + konglen;
                           _drawPoins.push(_loc13_.clone(),_loc21_.clone());
                           _loc13_ = _loc13_.add(_loc14_);
                           _loc6_--;
                        }
                     }
                     else
                     {
                        _drawPoins.push(_loc13_.clone(),_loc21_.clone());
                     }
                  }
                  showNode(_loc12_);
               }
               _loc8_++;
            }
         }
      }
      
      public function Destroy() : void
      {
         this._backSpr.graphics.clear();
         this.onMup(null);
         this.removeChildren();
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         this.removeEventListener("enterFrame",one);
         TipsStageMove.getIns().dispose();
      }
   }
}

