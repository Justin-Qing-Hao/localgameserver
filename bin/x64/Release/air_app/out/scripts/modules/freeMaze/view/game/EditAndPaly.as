package modules.freeMaze.view.game
{
   import com.greensock.TweenLite;
   import com.greensock.TweenMax;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import modules.freeMaze.model.BuffDataManager;
   import modules.freeMaze.model.FMProxy;
   import modules.freeMaze.model.FMRoomVo;
   import modules.freeMaze.model.MazeDataManager;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.utils.FMUnify;
   import modules.freeMaze.view.edit.BasicEdit;
   import modules.freeMaze.view.edit.EditorToolItem;
   import modules.freeMaze.view.item.Door;
   import modules.freeMaze.view.item.Prop;
   import modules.freeMaze.view.map.MapItem;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class EditAndPaly extends BasicEdit
   {
      
      protected var room:Room;
      
      protected var backpack:Backpack;
      
      protected var pocket:Pocket;
      
      protected var role:ControlRole;
      
      protected var maps:Array = [];
      
      protected var txtTime:TextField;
      
      protected var time:ITime;
      
      protected var blackCover:Sprite;
      
      protected var tool:EditorToolItem;
      
      protected var btnQuit:McButton;
      
      protected var countDown:int = 60;
      
      public function EditAndPaly()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         room = new Room();
         this.addChild(room);
         role = new ControlRole();
         role.keyboardOpen();
         role.callBack = onRoleCallBack;
         role.newAddEventListener("pick prop",onPickProp);
         role.newAddEventListener("game over",onGameOver);
         this.addChild(role);
         backpack = new Backpack();
         backpack.callBack = onBagCallBack;
         this.createText();
         blackCover = new Sprite();
         blackCover.graphics.beginFill(0);
         blackCover.graphics.drawRect(0,0,940,590);
         this.addChild(blackCover);
         TweenLite.to(blackCover,0,{"autoAlpha":0});
         pocket = new Pocket();
         pocket.newAddEventListener("over",closeGame);
         role.pocket = pocket;
         this.addChild(pocket);
         tool = new EditorToolItem();
         tool.newAddEventListener("CREATE_ITEM",onCreateItem);
         tool.newAddEventListener("ROOM_CLOSE",onClose);
         tool.newAddEventListener("animation pause",onPause);
         tool.newAddEventListener("clear room",onClearRoom);
         this.addChild(tool);
         btnQuit = this.createMcButton(null,null,"btnQuit");
         BuffDataManager.getIns().initData(role);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.closeGame();
      }
      
      private function onCreateItem(param1:MoonEvent) : void
      {
         room.createItem(param1.data);
         room.onStopDrag();
      }
      
      private function createText() : void
      {
         txtTime = this.createTextField(940 >> 1,0,1,1,"center",18,16777215,true);
      }
      
      protected function onPause(param1:MoonEvent) : void
      {
         if(param1.data == 0)
         {
            FMConst.isPlayAnation = true;
            role.keyboardOpen();
         }
         else
         {
            FMConst.isPlayAnation = false;
            role.keyboardClose();
         }
      }
      
      protected function onClearRoom(param1:MoonEvent) : void
      {
         room.clearRoom();
      }
      
      protected function onClose(param1:MoonEvent) : void
      {
         this.closeGame();
         this.newDispatchEvent("CLOSE_VIEW");
      }
      
      protected function onGameOver(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         setTimeout((function():*
         {
            var dealy:Function;
            return dealy = function():void
            {
               gameOver("被陷阱所害真可怜","game over");
            };
         })(),600);
      }
      
      protected function onPickProp(param1:MoonEvent) : void
      {
         var _loc3_:Prop = param1.data as Prop;
         var _loc2_:Number = _loc3_.id;
         room.removeItem(_loc3_);
      }
      
      protected function onCreateProp() : void
      {
         this.addChild(backpack);
      }
      
      protected function createMinMap() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MapItem = null;
         var _loc2_:int = 6;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = new MapItem();
            _loc1_.id = _loc3_ + 1;
            this.addChild(_loc1_);
            maps.push(_loc1_);
            _loc3_++;
         }
         Unify.displayRank(maps,3,0,0,940 - 150,0);
      }
      
      protected function intoRoom(param1:Object) : void
      {
         var data:Object = param1;
         var onComplete:* = function():void
         {
            TweenMax.to(blackCover,time,{"autoAlpha":0});
            var _loc1_:FMRoomVo = MazeDataManager.getIns().getCurrRoom(data.roomId);
            if(_loc1_)
            {
               room.setData(_loc1_);
               setPrev(data.prevRoomId);
            }
         };
         var time:Number = 0.25;
         TweenMax.resumeAll();
         TweenMax.to(blackCover,time,{
            "autoAlpha":1,
            "onComplete":onComplete
         });
      }
      
      private function updateMinMapPositon(param1:Object) : void
      {
         if(!FMUnify.isPlayState)
         {
            for each(var _loc2_:MapItem in maps)
            {
               _loc2_.select = false;
            }
            maps[param1.roomId].select = true;
         }
      }
      
      protected function onRoleCallBack(param1:Door) : void
      {
         if(tool)
         {
            room.removeData();
            tool.removeData();
            FMProxy.checkItemLimit();
         }
         var _loc2_:int = param1.id > 10000 ? FMUnify.getConfigId(param1.id) : param1.id;
         if(param1.isEnter)
         {
            this.setTime();
         }
         if(param1.isEnter == false && param1.isExit == false)
         {
            FMProxy.pushTest1(_loc2_,room.roomData.roomId);
         }
         if(param1.isExit)
         {
            if(FMUnify.isTestState1 || FMUnify.isTestState2)
            {
               this.newDispatchEvent("CHECK_UPLOAD",FMConst.currState);
               this.closeGame();
            }
            else
            {
               this.gameOver("挑战成功","game pass");
            }
         }
         else
         {
            if(param1.isEnter)
            {
               _loc2_ = 1;
            }
            FMConst.editRoomId = _loc2_;
            this.intoRoom({
               "roomId":_loc2_,
               "prevRoomId":room.roomData.roomId
            });
         }
      }
      
      protected function onBagCallBack(param1:Object) : void
      {
         var _loc2_:Number = Number(param1.id);
         var _loc3_:int = 200;
         room.roomData.prop[_loc2_] = {
            "id":_loc2_,
            "x":0,
            "y":_loc3_
         };
      }
      
      protected function setData(param1:FMRoomVo) : void
      {
         room.setData(param1);
         var _loc2_:Boolean = !FMUnify.isPlayTest;
         tool.visible = _loc2_;
         btnQuit.buttonmc.visible = FMUnify.isPlayTest;
         if(FMConst.isGameTime)
         {
            btnQuit.buttonmc.visible = false;
         }
         this.role.setData([room.arrDoor,room.arrFloor,room.arrProp,room.arrSnare,room.arrMoveFloor]);
      }
      
      public function setPrev(param1:int) : void
      {
         if(role)
         {
            for each(var _loc2_:Door in room.arrDoor)
            {
               if(_loc2_.id == param1)
               {
                  role.setRolePositon(_loc2_.x + _loc2_.width / 2,_loc2_.y + _loc2_.height,false);
               }
            }
         }
      }
      
      public function editRoom(param1:FMRoomVo) : void
      {
         tool.showItem();
         this.initRoleAndData(param1);
         TimeFactory.getIns().removeTime("free maze game time");
         txtTime.text = "";
      }
      
      private function initRoleAndData(param1:FMRoomVo) : void
      {
         role.playGame();
         role.setRolePositon(200,500,true);
         role.setIsCanHit(true);
         pocket.update();
         setData(param1);
      }
      
      public function setCountDown(param1:int) : void
      {
         this.countDown = param1;
      }
      
      public function playGame() : void
      {
         this.initRoleAndData(FMProxy.enterVo);
         this.txtTime.text = "";
      }
      
      protected function setTime() : void
      {
         TimeFactory.getIns().removeTime("free maze game time");
         if(!FMUnify.isEditTest1)
         {
            time = TimeFactory.getIns().createTime("free maze game time");
            time.setBackFunction(this.onTime);
            time.showNum = 2;
            time.setTimeStart(countDown);
         }
      }
      
      private function onTime(param1:Object) : void
      {
         txtTime.text = param1.show;
         FMUnify.gameOverData["time"] = param1.value;
         if(param1.value == 0)
         {
            this.gameOver("时间到了还没逃离出来","game over");
         }
      }
      
      public function closeGame(param1:* = null) : void
      {
         this.closeEvent();
         this.removeFromParent();
      }
      
      private function closeEvent() : void
      {
         TimeFactory.getIns().removeTime("free maze game time");
         role.keyboardClose();
      }
      
      private function gameOver(param1:String, param2:String) : void
      {
         BuffDataManager.getIns().clear();
         if(FMConst.isGameTime)
         {
            this.closeEvent();
            this.newDispatchEvent(param2,param1);
            if(param2 == "game pass")
            {
               role.idle();
            }
         }
         else
         {
            this.alert(0,param1);
            this.closeGame();
         }
      }
      
      public function playRecord() : void
      {
         role.playRecord();
      }
      
      override public function dispose() : void
      {
         TimeFactory.getIns().removeTime("free maze game time");
         room.removeFromParent(true);
         backpack.removeFromParent(true);
         pocket.removeFromParent(true);
         role.removeFromParent(true);
         tool.removeFromParent(true);
         btnQuit.removeFromParent(true);
         if(time)
         {
            time.dispose();
            time = null;
         }
         maps = null;
         txtTime = null;
         room = null;
         backpack = null;
         pocket = null;
         role = null;
         tool = null;
         super.dispose();
      }
   }
}

