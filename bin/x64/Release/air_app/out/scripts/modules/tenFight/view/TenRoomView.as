package modules.tenFight.view
{
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.ywxgame.face.IData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicView;
   import modules.utils.RoleDisplay;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class TenRoomView extends BasicView implements IData
   {
      
      public static var isHost:Boolean;
      
      private var mcMoreBtn:McMoreButton;
      
      private var onePageNum:int = 3;
      
      private var items:Array;
      
      private var txtRoomId:TextField;
      
      private var vo:LevelConfigVO;
      
      public var data:Object;
      
      private var _roomId:String;
      
      private var _dungeonId:int;
      
      private var status:int;
      
      private var tm:TextAttrManager;
      
      private var roleDisplay:RoleDisplay;
      
      private var currItem:Item;
      
      private var downTime:int = 0;
      
      public function TenRoomView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("teamRoom");
         super.render();
         mcMoreBtn = createMcMoreButton("btn_go");
         txtRoomId = createTextField(145,38,99,25,"left",18);
         tm = new TextAttrManager(this);
         createItem();
         updateData();
         createTitleText(0,560,940,null,907);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(moduleName);
            _loc1_.newAddEventListener("event-click",onSendMessage);
            _loc1_.addEventListener("mouseDown",onMouseDown);
            _loc1_.pos = _loc2_;
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,28,0,20,209);
         this.addChild(mcMoreBtn.buttonmc);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         this.data = param1;
         _roomId = param1.roomId;
         _dungeonId = param1.data.dungeonId;
         txtRoomId.text = _roomId;
         vo = ItemVoManager.getIns().getLevelConfigVo(dungeonId);
         updateData();
         createDropItem();
      }
      
      public function get roomSetData() : Object
      {
         return {
            "room":this.data,
            "vo":vo
         };
      }
      
      public function updatePos(param1:Object) : void
      {
         this.data.seating = param1.seating;
         this.updateData();
      }
      
      private function createDropItem() : void
      {
         var _loc3_:int = 0;
         var _loc1_:ItemVo = null;
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            propMessage.removeFromParent(true);
            propMessage = null;
         }
         var _loc2_:int = int(vo.showItemIds.length);
         propMessage = createPropBodyMessage(0,81,_loc2_,_loc2_,20);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = new ItemVo();
            _loc1_.setItemIdNum(vo.showItemIds[_loc3_],0);
            propMessage.propBodys[_loc3_].addPropByItemVo(_loc1_);
            _loc3_++;
         }
         propMessage.x = GameData.STAGE_WIDTH - propMessage.width >> 1;
         addPropBodyEvent(propMessage);
      }
      
      public function updateWeb(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = items[_loc3_];
            _loc2_.updateWeb(param1);
            _loc3_++;
         }
      }
      
      public function get difficult() : int
      {
         return vo.difficult;
      }
      
      private function updateData() : void
      {
         var _loc5_:int = 0;
         var _loc2_:Item = null;
         var _loc3_:Array = null;
         var _loc1_:Object = null;
         var _loc4_:int = 0;
         if(data)
         {
            _loc5_ = 0;
            while(_loc5_ < onePageNum)
            {
               _loc2_ = items[_loc5_];
               _loc2_.dungeonId = _dungeonId;
               _loc2_.clearData();
               _loc5_++;
            }
            _loc3_ = data.seating;
            _loc5_ = 0;
            while(_loc5_ < data.players.length)
            {
               _loc2_ = items[_loc5_];
               _loc1_ = data.players[_loc5_];
               if(_loc5_ == 0)
               {
                  if(_loc1_.playerId == UserModelManager.getIns().getCurretPlayerInfo().uid)
                  {
                     isHost = true;
                  }
                  else
                  {
                     isHost = false;
                  }
               }
               else if(_loc1_.playerId == UserModelManager.getIns().getCurretPlayerInfo().uid)
               {
                  status = _loc1_.status;
               }
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  if(_loc1_.playerId == _loc3_[_loc4_])
                  {
                     _loc2_ = items[_loc4_];
                     _loc2_.setData(_loc1_);
                  }
                  _loc4_++;
               }
               if(_loc5_ == 0)
               {
                  _loc2_.setHost();
               }
               _loc5_++;
            }
         }
         if(isHost)
         {
            mcMoreBtn.currentPage = 0;
         }
         else
         {
            mcMoreBtn.currentPage = 1 + status;
         }
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         var _loc2_:ITime = null;
         if(isHost)
         {
            if(param1.target is SimpleButton)
            {
               return;
            }
            currItem = param1.currentTarget as Item;
            this.stage.addEventListener("mouseMove",onMouseMove);
            this.stage.addEventListener("mouseUp",onMouseUP);
            if(currItem.hasRole)
            {
               TimeFactory.getIns().removeTime("time");
               _loc2_ = TimeFactory.getIns().createTime("time","down",100);
               _loc2_.setTimeStart(2);
               _loc2_.setBackFunction(downHandler);
            }
         }
      }
      
      protected function downHandler(param1:Object) : void
      {
         if(param1.value == 0)
         {
            this.createRole(currItem.data);
            if(roleDisplay)
            {
               roleDisplay.x = currItem.x + currItem.width / 2;
               roleDisplay.y = currItem.y + 175;
            }
         }
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         TimeFactory.getIns().removeTime("time");
         if(roleDisplay)
         {
            roleDisplay.startDrag();
         }
      }
      
      protected function onMouseUP(param1:MouseEvent) : void
      {
         var _loc9_:int = 0;
         var _loc4_:Item = null;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc2_:Object = null;
         TimeFactory.getIns().removeTime("time");
         this.stage.removeEventListener("mouseMove",onMouseMove);
         this.stage.removeEventListener("mouseUp",onMouseUP);
         if(roleDisplay)
         {
            this.removeRole();
            _loc9_ = 0;
            while(_loc9_ < items.length)
            {
               _loc4_ = items[_loc9_];
               _loc5_ = param1.stageX;
               _loc7_ = param1.stageY;
               _loc8_ = _loc5_ - (_loc4_.x + _loc4_.width / 2);
               _loc6_ = _loc7_ - (_loc4_.y + _loc4_.height / 2);
               _loc3_ = Math.sqrt(_loc8_ * _loc8_ + _loc6_ * _loc6_);
               if(_loc3_ < 150)
               {
                  _loc2_ = {
                     "aPos":currItem.pos,
                     "bPos":_loc4_.pos,
                     "type":"BTN_CHANGE_SWAP"
                  };
                  if(_loc2_.aPos != _loc2_.bPos)
                  {
                     this.newDispatchEvent("event-click",_loc2_);
                  }
                  return;
               }
               _loc9_++;
            }
         }
      }
      
      private function removeRole() : void
      {
         if(roleDisplay)
         {
            roleDisplay.stopDrag();
            roleDisplay.removeFromParent(true);
            roleDisplay = null;
         }
      }
      
      private function createRole(param1:Object) : void
      {
         removeRole();
         roleDisplay = new RoleDisplay();
         this.addChild(roleDisplay);
         var _loc2_:RoleConfigVO = ManModelManager.getIns().getManById(param1.charId);
         var _loc3_:UserVO = UserVO.buildFormConfigVo(_loc2_);
         _loc3_.showWing = param1.showWing;
         _loc3_.initEquipment(param1);
         roleDisplay.createRole(_loc3_);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",{
            "status":mcMoreBtn.currentPage,
            "roomId":roomId
         });
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         super.dispose();
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = items[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onSendMessage);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items.length = 0;
            items = null;
         }
      }
      
      public function get roomId() : String
      {
         return _roomId;
      }
      
      public function get dungeonId() : int
      {
         return _dungeonId;
      }
      
      public function removeAllRole() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         this.removeRole();
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = items[_loc2_];
            _loc1_.removeRole();
            _loc2_++;
         }
      }
   }
}

import com.wdcgame.engine.managers.ManModelManager;
import com.wdcgame.engine.model.RoleConfigVO;
import com.ywxgame.controller.PingRoomCmd;
import com.ywxgame.face.IClear;
import com.ywxgame.face.IData;
import flash.display.DisplayObject;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.GameData;
import models.managers.DateModelManager;
import models.proxys.RequestProxy;
import models.vo.UserVO;
import models.vo.module.HaloDungeonVo;
import modules.abc.TextName;
import modules.basic.BasicView;
import modules.tenFight.view.TenRoomView;
import modules.utils.CreateComponent;
import modules.utils.IconLoad;
import modules.utils.MenuManager;
import modules.utils.NumberCom;
import modules.utils.Unify;
import org.moon.TipsManager;
import viewers.component.ManDisplay;

class Item extends BasicView implements IData, IClear
{
   
   private var container:MovieClip;
   
   private var btnChange:SimpleButton;
   
   private var btnClose:SimpleButton;
   
   private var btnLog:SimpleButton;
   
   private var status:MovieClip;
   
   private var fightBg:MovieClip;
   
   private var txtName:TextName;
   
   private var web:MovieClip;
   
   private var roleDisplay:ManDisplay;
   
   private var uid:Number;
   
   private var fright:NumberCom;
   
   private var roleBg:MovieClip;
   
   private var iconLoad:IconLoad;
   
   private var haloDungeonVo:HaloDungeonVo;
   
   private var roomLog:RoomLog;
   
   public var pos:int;
   
   public var data:Object;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("itemRoom");
      container = mainPanel["container"];
      web = mainPanel["web"];
      btnChange = mainPanel["btnChange"];
      btnClose = mainPanel["btn_close"];
      btnLog = mainPanel["btnLog"];
      status = mainPanel["status"];
      roleBg = mainPanel["roleBg"];
      fightBg = mainPanel["fightBg"];
      mainPanel.setChildIndex(btnClose,mainPanel.numChildren - 1);
      roleBg.stop();
      status.stop();
      web.stop();
      Unify.hide(status,btnClose,btnLog);
      txtName = new TextName(47,3,178,25,18);
      this.addChild(txtName);
      fright = CreateComponent.getFightNumber(117,242,this);
      iconLoad = new IconLoad();
      iconLoad.x = 38;
      iconLoad.y = -60;
      mainPanel.addChild(iconLoad);
      btnClose.addEventListener("click",onClick);
      btnChange.addEventListener("click",onClick);
      btnLog.addEventListener("click",onClick);
      roomLog = new RoomLog(this.moduleName);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      switch(param1.currentTarget)
      {
         case btnChange:
            this.newDispatchEvent("event-click",{
               "pos":pos,
               "type":"BTN_CHANGE"
            });
            break;
         case btnClose:
            this.newDispatchEvent("event-click",{
               "targetPlayerId":uid,
               "type":"BTN_KICK"
            });
            break;
         case btnLog:
            this.stage.addChild(roomLog);
            roomLog.setData(data.rid);
      }
   }
   
   public function setData(param1:Object) : void
   {
      roleBg.gotoAndStop(1);
      this.data = param1;
      uid = param1.playerId;
      txtName.text = Unify.getSimpleString(param1.name);
      Unify.show(web,txtName,fright,fightBg,btnLog);
      Unify.hide(status,btnClose,btnChange);
      if(param1.status == 1)
      {
         Unify.show(status);
         status.gotoAndStop(2);
      }
      fright.number = param1.fightPower;
      createRole();
      if(TenRoomView.isHost)
      {
         if(uid != GameData.uid)
         {
            Unify.show(btnClose);
         }
      }
      parent.addChild(btnClose);
      parent.addChild(btnLog);
      btnClose.x = this.x + 218;
      btnLog.x = this.x + 201;
      btnClose.y = this.y + 0;
      btnLog.y = this.y + 30;
   }
   
   public function set dungeonId(param1:int) : void
   {
      var _loc2_:int = 0;
      var _loc3_:String = null;
      if(haloDungeonVo == null)
      {
         _loc2_ = param1;
         haloDungeonVo = Unify.vo(_loc2_,"HaloDungeon");
         _loc3_ = haloDungeonVo["icon" + (int(pos + 1))];
         iconLoad.clearData();
         iconLoad.load(iconLoad.getIconUrlByType("tenFight",_loc3_));
      }
   }
   
   private function removeEvent() : void
   {
      btnClose.removeEventListener("click",onClick);
      btnChange.removeEventListener("click",onClick);
      btnLog.removeEventListener("click",onClick);
   }
   
   public function clearData() : void
   {
      removeRole();
      Unify.hide(status,btnClose,web,txtName,fright,fightBg,btnLog);
      Unify.show(btnChange);
   }
   
   public function updateWeb(param1:Object) : void
   {
      if(uid == param1.uid)
      {
         PingRoomCmd.setWeb(web,param1);
      }
   }
   
   public function setHost() : void
   {
      Unify.show(status);
      status.gotoAndStop(1);
   }
   
   public function removeRole() : void
   {
      if(roleDisplay)
      {
         if(container.contains(roleDisplay.gameObject))
         {
            roleDisplay.gameObject.removeEventListener("click",createMenu);
            roleDisplay.gameObject.removeEventListener("mouseOver",mouseOver);
            container.removeChild(roleDisplay.gameObject);
         }
         roleDisplay.Destroy();
         roleDisplay = null;
      }
   }
   
   private function createRole() : void
   {
      removeRole();
      var _loc1_:RoleConfigVO = ManModelManager.getIns().getManById(this.data.charId);
      var _loc2_:UserVO = UserVO.buildFormConfigVo(_loc1_);
      _loc2_.showWing = this.data.showWing;
      _loc2_.initEquipment(this.data);
      roleDisplay = new ManDisplay(this.data.charId,_loc2_,0,0);
      container.addChild(roleDisplay.gameObject);
      if(Unify.uidIsMySelf(uid) == false)
      {
         roleDisplay.gameObject.addEventListener("click",createMenu);
         roleDisplay.gameObject.addEventListener("mouseOver",mouseOver);
      }
   }
   
   protected function mouseOver(param1:MouseEvent) : void
   {
      TipsManager.getIns().showSimple("UID：" + uid + "\n单击查看个人资料",param1.target as DisplayObject);
   }
   
   protected function createMenu(param1:MouseEvent) : void
   {
      var rid:String;
      var index:int;
      var cid:String;
      var e:MouseEvent = param1;
      MenuManager.getIns().lookPersonMenu(txtName);
      rid = this.data.rid || "0";
      index = 0;
      if(this.data.hasOwnProperty("cid"))
      {
         cid = this.data.cid;
         index = Number(cid.substr(cid.length - 1,1));
      }
      MenuManager.getIns().backFunction = (function():*
      {
         var callBack:Function;
         return callBack = function(param1:Object):void
         {
            if(param1 == 0)
            {
               Unify.sendNotification("CMD_PERSON_SHOW",{
                  "uid":uid,
                  "rid":rid,
                  "index":index
               },"person");
            }
            else if(param1 == 1)
            {
               Unify.sendNotification("CMD_PERSON_SHOW",{
                  "uid":uid,
                  "rid":rid,
                  "index":0
               },"personalShow");
            }
         };
      })();
      TipsManager.getIns().removeTips();
   }
   
   public function get hasRole() : Boolean
   {
      return roleDisplay != null;
   }
   
   override public function dispose() : void
   {
      this.removeRole();
      this.removeEvent();
      if(roomLog)
      {
         roomLog.dispose();
         roomLog = null;
      }
      super.dispose();
   }
}

class RoomLog extends BasicView
{
   
   private var items:Array = [];
   
   public function RoomLog(param1:String)
   {
      var _loc3_:int = 0;
      var _loc2_:LogItem = null;
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("roomLog");
      this.addBtnEventByName("btn_close");
      _loc3_ = 0;
      while(_loc3_ < 10)
      {
         _loc2_ = new LogItem(param1);
         this.addChild(_loc2_);
         items.push(_loc2_);
         _loc3_++;
      }
      Unify.displayRank(items,1,0,0,276,130);
      this.createTitleText(569,500,137,"",1073,"right",16);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.removeFromParent();
   }
   
   public function setData(param1:String) : void
   {
      var _loc2_:RequestProxy = new RequestProxy();
      _loc2_.sendMessage("scene.haloHandler.getHaloDungeonLog",callBack,{"rid":param1});
   }
   
   private function callBack(param1:Object) : void
   {
      var _loc4_:int = 0;
      var _loc3_:LogItem = null;
      var _loc2_:Array = param1.log;
      Unify.hide(items);
      _loc4_ = 0;
      while(_loc4_ < _loc2_.length)
      {
         _loc3_ = items[_loc4_];
         _loc3_.visible = true;
         _loc3_.setData(_loc2_[_loc4_]);
         _loc4_++;
      }
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn_close");
      items = null;
      super.dispose();
   }
}

class LogItem extends BasicView
{
   
   private var txtTime:TextField;
   
   private var txtValue:TextField;
   
   private var txtScore:TextField;
   
   public function LogItem(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("logItem");
      txtTime = this.createTextField(5,6,128,25,"left",18,0);
      txtValue = this.createTextField(158,6,128,25,"center",18);
      txtScore = this.createTextField(309,6,128,25,"left",18);
   }
   
   public function setData(param1:String) : void
   {
      var _loc3_:Array = ["勇气挑战","记忆挑战","生存挑战"];
      var _loc2_:Array = param1.split(",");
      var _loc4_:String = DateModelManager.getIns().getFullDateTimeHz(Number(_loc2_[0]));
      _loc4_ = _loc4_.split("年")[1];
      txtTime.text = _loc4_;
      txtValue.text = _loc3_[_loc2_[2]];
      var _loc5_:int = int(_loc2_[1]);
      if(_loc5_ == 0)
      {
         txtScore.text = "失败";
      }
      else
      {
         txtScore.text = "获得" + _loc5_ + "分";
      }
   }
}
