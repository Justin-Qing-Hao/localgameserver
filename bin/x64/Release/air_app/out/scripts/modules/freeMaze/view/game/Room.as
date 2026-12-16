package modules.freeMaze.view.game
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import modules.freeMaze.model.FMProxy;
   import modules.freeMaze.model.FMRoomVo;
   import modules.freeMaze.model.MazeDataManager;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.utils.FMUnify;
   import modules.freeMaze.view.edit.BasicEdit;
   import modules.freeMaze.view.edit.EditSingleItem;
   import modules.freeMaze.view.item.BasicItem;
   import modules.freeMaze.view.item.Door;
   import modules.freeMaze.view.item.Floor;
   import modules.freeMaze.view.item.MoveFloor;
   import modules.freeMaze.view.item.Prop;
   import modules.freeMaze.view.item.Snare;
   import modules.freeMaze.view.item.Wall;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class Room extends BasicEdit
   {
      
      private var doors:Array = [];
      
      private var floors:Array = [];
      
      private var moveFloors:Array = [];
      
      private var props:Array = [];
      
      private var snares:Array = [];
      
      private var walls:Array = [];
      
      private var txtRoom:TextField;
      
      private var removeIcon:MovieClip;
      
      private var currTarget:BasicItem;
      
      private var roomVo:FMRoomVo;
      
      private var floorLayer:Sprite;
      
      private var doorLayer:Sprite;
      
      private var propLayer:Sprite;
      
      private var wall:Wall;
      
      private var editItem:EditSingleItem;
      
      private var isTipOne:Boolean = false;
      
      public function Room()
      {
         super();
         doorLayer = new Sprite();
         this.addChild(doorLayer);
         floorLayer = new Sprite();
         this.addChild(floorLayer);
         propLayer = new Sprite();
         this.addChild(propLayer);
         editItem = new EditSingleItem();
         editItem.newAddEventListener("remove item",onRemoveItem);
         txtRoom = this.getTextField(940,0,"right");
         removeIcon = this.getMovieClip("removeIcon");
         removeIcon.x = 730;
         removeIcon.y = 551;
         this.addChild(removeIcon);
      }
      
      public function setData(param1:FMRoomVo) : void
      {
         var visible:Boolean;
         var data:FMRoomVo = param1;
         var create:* = function(param1:Object, param2:*):void
         {
            var _loc4_:String = null;
            var _loc3_:Object = null;
            for each(var _loc5_:Object in param1)
            {
               _loc4_ = param2 + "_" + _loc5_.id;
               _loc3_ = {"name":_loc4_};
               for(_loc4_ in _loc5_)
               {
                  _loc3_[_loc4_] = _loc5_[_loc4_];
               }
               createItem(_loc3_,false);
            }
         };
         this.roomVo = data;
         this.removeAllSkin();
         create(roomVo.wall,"wall");
         create(roomVo.door,"door");
         create(roomVo.floor,"floor");
         create(roomVo.moveFloor,"moveFloor");
         create(roomVo.snare,"snare");
         visible = !FMUnify.isPlayTest;
         removeIcon.visible = visible;
         txtRoom.visible = visible;
         txtRoom.text = "房间" + roomVo.roomId;
         if(FMUnify.isTestState1)
         {
            txtRoom.visible = true;
            txtRoom.text = FMProxy.dataTest1.show;
         }
      }
      
      private function onClose() : void
      {
         this.parent.removeChild(this);
      }
      
      private function removeAllSkinAndData() : void
      {
         this.removeSkinAndDatas(doors);
         this.removeSkinAndDatas(floors);
         this.removeSkinAndDatas(props);
         this.removeSkinAndDatas(snares);
         this.removeSkinAndDatas(moveFloors);
      }
      
      private function removeSkinAndDatas(param1:Array) : void
      {
         var _loc2_:BasicItem = null;
         while(param1.length > 0)
         {
            _loc2_ = param1[0];
            _loc2_.removeEventListener("mouseDown",onMouseDown);
            _loc2_.removeEventListener("doubleClick",onMouseDouble);
            _loc2_.removeEventListener("mouseMove",onMouseOver);
            this.removeItem(_loc2_);
         }
         param1.length = 0;
      }
      
      private function removeAllSkin() : void
      {
         this.removeDatas(doors);
         this.removeDatas(floors);
         this.removeDatas(props);
         this.removeDatas(snares);
         this.removeDatas(walls);
         this.removeDatas(moveFloors);
      }
      
      private function removeDatas(param1:Array) : void
      {
         for each(var _loc2_:BasicItem in param1)
         {
            _loc2_.removeEventListener("mouseDown",onMouseDown);
            _loc2_.removeEventListener("doubleClick",onMouseDouble);
            _loc2_.removeEventListener("mouseMove",onMouseOver);
            _loc2_.removeFromParent(true);
            _loc2_ = null;
         }
         param1.length = 0;
      }
      
      protected function onMouseDouble(param1:MouseEvent) : void
      {
         if(FMConst.currState == 2)
         {
            currTarget = param1.currentTarget as BasicItem;
            editItem.setData(currTarget);
            this.stage.addChild(editItem);
         }
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         if(FMConst.currState == 2 && isTipOne == false)
         {
            isTipOne = true;
            currTarget = param1.currentTarget as BasicItem;
            TipsManager.getIns().showSimple("鼠标按住可拖动，双击陷阱的圆点可编辑（只提醒一次）",currTarget);
            currTarget.removeEventListener("mouseOver",onMouseOver);
            setTimeout(TipsManager.getIns().removeTips,5000);
         }
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         currTarget = param1.currentTarget as BasicItem;
         this.addChild(currTarget);
         if(FMConst.currState == 2)
         {
            this.stage.addEventListener("mouseUp",onMouseUp);
            currTarget.startDrag();
         }
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         this.stage.removeEventListener("mouseUp",onMouseUp);
         this.onStopDrag();
      }
      
      public function onStopDrag() : void
      {
         currTarget.stopDrag();
         currTarget.myParent.addChild(currTarget);
         var _loc1_:Number = this.stage.mouseX;
         var _loc2_:Number = this.stage.mouseY;
         if(_loc1_ >= 730 && _loc2_ >= 551)
         {
            this.removeItem(currTarget);
            return;
         }
         if(_loc1_ < 0 || _loc2_ < 0 || _loc1_ > 940 || _loc2_ > 590)
         {
            currTarget.x = 940 / 2;
            currTarget.y = 590 / 2;
         }
         if(currTarget is Door)
         {
            this.doHandlerDoor(currTarget);
         }
         else if(currTarget is Floor)
         {
            this.doHandlerFloor(currTarget);
         }
         else if(currTarget is MoveFloor)
         {
            this.doHandlerMoveFloor(currTarget);
         }
         else if(currTarget is Prop)
         {
            this.doHandlerProp(currTarget);
         }
         else if(currTarget is Snare)
         {
            this.doHandlerSnare(currTarget);
         }
      }
      
      protected function doHandlerDoor(param1:BasicItem) : void
      {
         for each(var _loc2_:Floor in floors)
         {
            if(param1.hitTestObject(_loc2_))
            {
               param1.y = _loc2_.y - param1.height;
               break;
            }
         }
         for each(var _loc3_:Door in doors)
         {
            if(param1.hitTestObject(_loc3_) && param1 != _loc3_)
            {
               if(param1.x > _loc3_.x + _loc3_.width / 2)
               {
                  param1.x = _loc3_.x + _loc3_.width;
               }
               else
               {
                  param1.x = _loc3_.x - _loc3_.width;
               }
               break;
            }
         }
         this.checkSide(param1);
         roomVo.door[param1.id]["x"] = param1.x;
         roomVo.door[param1.id]["y"] = param1.y;
      }
      
      protected function doHandlerFloor(param1:BasicItem) : void
      {
         this.checkSide(param1);
         for each(var _loc2_:Floor in floors)
         {
            if(FMUnify.getConfigId(_loc2_.id) != 21000)
            {
               if(_loc2_.id >= 0 && param1 != _loc2_)
               {
                  if(param1.hitTestObject(_loc2_))
                  {
                     param1.y = _loc2_.y;
                     if(param1.x > _loc2_.x + _loc2_.width / 2)
                     {
                        param1.x = _loc2_.x + _loc2_.width;
                     }
                     else
                     {
                        param1.x = _loc2_.x - param1.width;
                     }
                     break;
                  }
               }
            }
         }
         roomVo.floor[param1.id]["x"] = param1.x;
         roomVo.floor[param1.id]["y"] = param1.y;
      }
      
      protected function doHandlerMoveFloor(param1:BasicItem) : void
      {
         roomVo.moveFloor[param1.id]["x"] = param1.x;
         roomVo.moveFloor[param1.id]["y"] = param1.y;
      }
      
      protected function doHandlerProp(param1:BasicItem) : void
      {
         this.checkSide(param1);
         roomVo.prop[param1.id]["x"] = param1.x;
         roomVo.prop[param1.id]["y"] = param1.y;
      }
      
      protected function doHandlerSnare(param1:BasicItem) : void
      {
         roomVo.snare[param1.id]["x"] = param1.x;
         roomVo.snare[param1.id]["y"] = param1.y;
      }
      
      private function checkSide(param1:Sprite) : void
      {
         var _loc3_:int = 940;
         var _loc2_:int = 590;
         if(param1.x < 0)
         {
            param1.x = 0;
         }
         else if(param1.x > _loc3_ - param1.width)
         {
            param1.x = _loc3_ - param1.width;
         }
         if(param1.y < 0)
         {
            param1.y = 0;
         }
         else if(param1.y > _loc2_ - param1.height - 39)
         {
            param1.y = _loc2_ - param1.height - 39;
         }
      }
      
      public function get roomData() : FMRoomVo
      {
         return roomVo;
      }
      
      public function get arrDoor() : Array
      {
         return doors;
      }
      
      public function get arrFloor() : Array
      {
         return floors;
      }
      
      public function get arrMoveFloor() : Array
      {
         return moveFloors;
      }
      
      public function get arrProp() : Array
      {
         return props;
      }
      
      public function get arrSnare() : Array
      {
         return snares;
      }
      
      protected function onUpdateItem(param1:MoonEvent) : void
      {
         var _loc2_:BasicItem = param1.currentTarget as BasicItem;
         var _loc3_:Object = param1.data;
         if(_loc2_.type == "snare")
         {
            roomVo.snare[_loc2_.id][_loc3_.name] = _loc3_.value;
         }
         else if(_loc2_.type == "moveFloor")
         {
            roomVo.moveFloor[_loc2_.id][_loc3_.name] = _loc3_.value;
         }
      }
      
      public function clearRoom() : void
      {
         this.removeAllSkinAndData();
         var _loc1_:Number = 21000;
         var _loc3_:Number = 551;
         var _loc2_:Object = {
            "x":0,
            "y":_loc3_,
            "name":"floor_" + _loc1_
         };
         this.createItem(_loc2_);
      }
      
      public function createItem(param1:Object, param2:Boolean = true) : void
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:String = param1.name.split("_")[0];
         var _loc8_:BasicItem = FMUnify.createItem(param1.name,param2);
         var _loc4_:int = _loc8_.id;
         _loc8_.x = param1.x;
         _loc8_.y = param1.y;
         var _loc6_:int = FMUnify.getConfigId(_loc4_);
         if(_loc6_ != 21000 && _loc6_ != 91000)
         {
            _loc8_.doubleClickEnabled = true;
            _loc8_.addEventListener("mouseDown",onMouseDown);
            _loc8_.addEventListener("doubleClick",onMouseDouble);
            _loc8_.addEventListener("mouseOver",onMouseOver);
            _loc8_.newAddEventListener("update",onUpdateItem);
         }
         var _loc10_:Object = {
            "id":_loc4_,
            "x":_loc8_.x,
            "y":_loc8_.y
         };
         if(param1.hasOwnProperty("f"))
         {
            _loc5_ = int(param1.f);
            _loc8_.getMainPanel().gotoAndStop(_loc5_);
            _loc10_["f"] = _loc5_;
         }
         if(param1.hasOwnProperty("r"))
         {
            _loc7_ = int(param1.r);
            _loc10_["r"] = _loc7_;
         }
         if(param1.hasOwnProperty("s"))
         {
            _loc3_ = int(param1.s);
            _loc10_["s"] = _loc3_;
         }
         _loc8_.setData(_loc10_);
         switch(_loc9_)
         {
            case "floor":
               floorLayer.addChild(_loc8_);
               floors.push(_loc8_);
               if(param2)
               {
                  roomData.floor[_loc4_] = _loc10_;
               }
               break;
            case "moveFloor":
               floorLayer.addChild(_loc8_);
               moveFloors.push(_loc8_);
               if(param2)
               {
                  roomData.moveFloor[_loc4_] = _loc10_;
               }
               break;
            case "snare":
               propLayer.addChild(_loc8_);
               snares.push(_loc8_);
               if(param2)
               {
                  roomData.snare[_loc4_] = _loc10_;
               }
               break;
            case "door":
               doorLayer.addChild(_loc8_);
               doors.push(_loc8_);
               if(param2)
               {
                  roomData.door[_loc4_] = _loc10_;
               }
               break;
            case "wall":
               this.addChildAt(_loc8_,0);
               walls.push(_loc8_);
         }
         _loc8_.myParent = _loc8_.parent;
         currTarget = _loc8_;
      }
      
      protected function onRemoveItem(param1:MoonEvent) : void
      {
         this.removeItem(param1.data as BasicItem);
      }
      
      public function removeItem(param1:BasicItem) : void
      {
         if(param1 is Door)
         {
            doors.splice(doors.indexOf(param1),1);
            delete roomVo.door[param1.id];
            MazeDataManager.getIns().removeDoor(param1.id,roomVo.roomId);
         }
         else if(param1 is Floor)
         {
            floors.splice(floors.indexOf(param1),1);
            delete roomVo.floor[param1.id];
         }
         else if(param1 is MoveFloor)
         {
            moveFloors.splice(moveFloors.indexOf(param1),1);
            delete roomVo.moveFloor[param1.id];
         }
         else if(param1 is Prop)
         {
            props.splice(props.indexOf(param1),1);
            delete roomVo.prop[param1.id];
         }
         else if(param1 is Snare)
         {
            snares.splice(snares.indexOf(param1),1);
            delete roomVo.snare[param1.id];
         }
         else if(param1 is Wall)
         {
            walls.splice(snares.indexOf(param1),1);
            delete roomVo.wall[param1.id];
         }
         param1.removeFromParent(true);
      }
      
      public function removeData() : void
      {
         if(editItem)
         {
            editItem.removeFromParent();
         }
      }
      
      override public function dispose() : void
      {
         this.removeAllSkin();
         if(editItem)
         {
            editItem.removeFromParent(true);
            editItem = null;
         }
         super.dispose();
      }
   }
}

