package modules.freeMaze.view.edit
{
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import localfix.LocalFreeMazeUI;
   import modules.freeMaze.model.FMProxy;
   import modules.freeMaze.model.MazeDataManager;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.utils.FMUnify;
   import modules.freeMaze.view.item.BasicItem;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class EditorToolItem extends BasicEdit
   {
      
      protected const MOVEX:int = -198;
      
      protected var isClick:Boolean;
      
      protected var item:BasicItem;
      
      protected var btnArrow:McMoreButton;
      
      protected var btnPause:McMoreButton;
      
      protected var btnTest:McMoreButton;
      
      public function EditorToolItem()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.mainPanel = this.addMovieClip("editorToolItem");
         this.btnArrow = this.createMcMoreButton("btnArrow");
         this.btnPause = this.createMcMoreButton("btnPause");
         this.btnTest = this.createMcMoreButton("btnTest");
         this.mainPanel.toolContainer.addEventListener("mouseDown",onMouseDown);
         this.mainPanel.toolContainer.addEventListener("mouseMove",onMouseMove);
         this.addBtnEventByName("btn_close");
         this.addBtnEventByName("btn_clear");
         LocalFreeMazeUI.tool(mainPanel);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         if(e.currentTarget.name == "btn_close")
         {
            btnPause.currentPage = 0;
            this.newDispatchEvent("animation pause",btnPause.currentPage);
            this.newDispatchEvent("ROOM_CLOSE");
         }
         else if(e.currentTarget.name == "btn_clear")
         {
            againSure(0,"确定把当前房间内的物件都删除吗？").backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  newDispatchEvent("clear room");
               };
            })();
         }
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         var _loc7_:int = 0;
         var _loc6_:MovieClip = null;
         var _loc2_:String = null;
         var _loc5_:String = null;
         var _loc3_:MovieClip = mainPanel.toolContainer;
         var _loc4_:int = _loc3_.numChildren;
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _loc6_ = _loc3_.getChildAt(_loc7_) as MovieClip;
            if(_loc6_.hitTestPoint(param1.stageX,param1.stageY))
            {
               _loc2_ = _loc6_.name.split("_")[1];
               _loc5_ = Unify.vo(_loc2_,"FreeMazeItem").tips;
               TipsManager.getIns().showSimple(_loc5_,_loc6_);
            }
            _loc7_++;
         }
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         if(LocalFreeMazeUI.toolGate(mainPanel,param1))
         {
            return;
         }
         var _loc7_:int = 0;
         var _loc5_:MovieClip = null;
         var _loc6_:String = null;
         var _loc2_:int = 0;
         this.item = null;
         this.isClick = true;
         var _loc3_:MovieClip = mainPanel.toolContainer;
         var _loc4_:int = _loc3_.numChildren;
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _loc5_ = _loc3_.getChildAt(_loc7_) as MovieClip;
            if(_loc5_.hitTestPoint(param1.stageX,param1.stageY))
            {
               _loc6_ = _loc5_.name.split("_")[0];
               _loc2_ = int(_loc5_.name.split("_")[1]);
               if(_loc6_ == "door")
               {
                  if(MazeDataManager.getIns().hasExitDoor)
                  {
                     alert(0,"已经有出口了，不能重复创建出口");
                     return;
                  }
               }
               if(!FMProxy.getCanCreateItem(_loc6_,_loc2_))
               {
                  alert(0,"物件已经达到上限，不可再创建。");
                  return;
               }
               this.item = FMUnify.createItem(_loc5_.name);
               this.item.setData({});
               this.item.update();
               this.item.name = _loc5_.name;
               this.item.startDrag();
               this.item.x = param1.stageX;
               this.item.y = param1.stageY;
               this.addChild(this.item);
               this.stage.addEventListener("mouseUp",onMouseUp);
            }
            _loc7_++;
         }
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         this.stage.removeEventListener("mouseUp",onMouseUp);
         if(this.item)
         {
            _loc4_ = this.item.name;
            _loc5_ = _loc4_.split("_")[0];
            _loc2_ = int(_loc4_.split("_")[1]);
            if(!FMProxy.getCanCreateItem(_loc5_,_loc2_))
            {
               this.item.stopDrag();
               this.item.removeFromParent(true);
               this.item = null;
               alert(0,"物件已经达到上限，不可再创建。");
               return;
            }
            _loc3_ = this.item.getMainPanel().currentFrame;
            this.newDispatchEvent("CREATE_ITEM",{
               "name":_loc4_,
               "x":this.item.x,
               "y":this.item.y,
               "f":_loc3_
            });
            this.item.stopDrag();
            this.item.removeFromParent(true);
            this.item = null;
         }
      }
      
      public function removeData() : void
      {
         if(this.item)
         {
            this.item.stopDrag();
            this.item.removeFromParent(true);
            this.item = null;
         }
      }
      
      public function showItem() : void
      {
         this.mainPanel.x = 0;
         this.isClick = false;
         setTimeout(onDelay,10000);
         btnPause.currentPage = 0;
         btnTest.currentPage = 0;
         this.newDispatchEvent("animation pause",btnPause.currentPage);
      }
      
      private function onDelay() : void
      {
         var onComplete:*;
         if(this.parent && !this.isClick)
         {
            onComplete = function():void
            {
               btnArrow.currentPage = 1;
            };
            btnArrow.currentPage = 0;
            TweenLite.to(mainPanel,0.5,{
               "x":-198,
               "onComplete":onComplete
            });
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Number = NaN;
         this.isClick = true;
         if(param1.currentTarget == btnArrow)
         {
            btnArrow.currentPage = 1 - btnArrow.currentPage;
            _loc2_ = btnArrow.currentPage == 0 ? 0 : -198;
            TweenLite.to(mainPanel,0.5,{"x":_loc2_});
         }
         else if(param1.currentTarget == btnPause)
         {
            btnPause.currentPage = 1 - btnPause.currentPage;
            this.newDispatchEvent("animation pause",btnPause.currentPage);
         }
         else
         {
            btnTest.currentPage = 1 - btnTest.currentPage;
            if(btnTest.currentPage == 1)
            {
               FMConst.currState = 3;
               alert(0,"测试模式开启");
            }
            else
            {
               FMConst.currState = 2;
               alert(0,"测试模式关闭");
            }
         }
      }
      
      override public function dispose() : void
      {
         this.btnArrow.dispose();
         this.btnPause.dispose();
         this.mainPanel.toolContainer.removeEventListener("mouseDown",onMouseDown);
         this.mainPanel.toolContainer.removeEventListener("mouseMove",onMouseMove);
         this.removeBtnEventByName("btn_close");
         this.removeBtnEventByName("btn_clear");
         this.btnArrow = null;
         this.btnPause = null;
         super.dispose();
      }
   }
}

