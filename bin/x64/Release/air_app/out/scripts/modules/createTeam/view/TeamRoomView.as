package modules.createTeam.view
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.ywxgame.face.IData;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class TeamRoomView extends BasicView implements IData
   {
      
      public static var isHost:Boolean;
      
      private var mcMoreBtn:McMoreButton;
      
      private var onePageNum:int = 3;
      
      private var items:Array;
      
      private var txtTitle:TextField;
      
      private var vo:LevelConfigVO;
      
      public var data:Object;
      
      private var _roomId:String;
      
      private var _dungeonId:int;
      
      private var status:int;
      
      private var tm:TextAttrManager;
      
      public function TeamRoomView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("teamRoom");
         super.render();
         mcMoreBtn = createMcMoreButton("btn_go");
         txtTitle = createTextField(349,59,235,30,"center",22,16777164);
         tm = new TextAttrManager(this);
         createItem();
         updateData();
         createTitleText(230,560,411,null,238);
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
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         _loc1_.setData(null);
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
         vo = ItemVoManager.getIns().getLevelConfigVo(dungeonId);
         updateData();
         createDropItem();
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
         propMessage = createPropBodyMessage(0,130,_loc2_,_loc2_,20);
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
         var _loc4_:int = 0;
         var _loc3_:Item = null;
         var _loc2_:Array = null;
         var _loc1_:Object = null;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = items[_loc4_];
            _loc3_.clearData();
            _loc3_.checkClose(_dungeonId);
            _loc4_++;
         }
         if(data)
         {
            _loc2_ = ["","精英","噩梦"];
            txtTitle.text = "目标：" + (_loc2_[vo.difficult] || "") + vo.name;
            _loc4_ = 0;
            while(_loc4_ < data.players.length)
            {
               _loc3_ = items[_loc4_];
               _loc1_ = data.players[_loc4_];
               if(_loc4_ == 0)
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
               _loc3_.setData(_loc1_);
               if(_loc4_ == 0)
               {
                  _loc3_.setHost();
               }
               _loc4_++;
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
      
      public function get fightName() : String
      {
         return vo.name;
      }
      
      public function removeRole() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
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
import models.GameData;
import models.vo.UserVO;
import modules.abc.TextName;
import modules.basic.BasicView;
import modules.createTeam.view.TeamRoomView;
import modules.utils.CreateComponent;
import modules.utils.MenuManager;
import modules.utils.NumberCom;
import modules.utils.Unify;
import org.moon.TipsManager;
import viewers.component.ManDisplay;

class Item extends BasicView implements IData, IClear
{
   
   private var container:MovieClip;
   
   private var btnYaoQing:SimpleButton;
   
   private var btnClose:SimpleButton;
   
   private var status:MovieClip;
   
   private var fightBg:MovieClip;
   
   private var data:Object;
   
   private var txtName:TextName;
   
   private var web:MovieClip;
   
   private var roleDisplay:ManDisplay;
   
   private var uid:Number;
   
   private var fright:NumberCom;
   
   private var roleBg:MovieClip;
   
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
      btnYaoQing = mainPanel["btn_yqhy"];
      btnClose = mainPanel["btn_close"];
      status = mainPanel["status"];
      roleBg = mainPanel["roleBg"];
      fightBg = mainPanel["fightBg"];
      mainPanel.setChildIndex(btnClose,mainPanel.numChildren - 1);
      roleBg.stop();
      status.stop();
      web.stop();
      Unify.hide(status,btnClose);
      btnYaoQing.y = 2000;
      txtName = new TextName(47,3,178,25,18);
      this.addChild(txtName);
      fright = CreateComponent.getFightNumber(117,242,this);
      this.addEvent();
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      switch(param1.currentTarget)
      {
         case btnYaoQing:
            this.newDispatchEvent("event-click",{
               "targetPlayerId":uid,
               "type":"BTN_YAOQING"
            });
            break;
         case btnClose:
            this.newDispatchEvent("event-click",{
               "targetPlayerId":uid,
               "type":"BTN_KICK"
            });
      }
   }
   
   public function setData(param1:Object) : void
   {
      roleBg.gotoAndStop(1);
      if(param1 == null)
      {
         Unify.hide(status,web,btnClose,btnYaoQing,fightBg);
         roleBg.gotoAndStop(2);
         return;
      }
      Unify.hide(btnYaoQing);
      this.data = param1;
      uid = param1.playerId;
      txtName.text = Unify.getSimpleString(param1.name);
      Unify.show(web,txtName,fright,fightBg);
      Unify.hide(status,btnClose);
      if(param1.status == 1)
      {
         Unify.show(status);
         status.gotoAndStop(2);
      }
      fright.number = param1.fightPower;
      createRole();
      if(TeamRoomView.isHost)
      {
         if(uid != GameData.uid)
         {
            Unify.show(btnClose);
         }
      }
      parent.addChild(btnClose);
      btnClose.x = this.x + 218;
      btnClose.y = this.y;
   }
   
   private function addEvent() : void
   {
      this.removeEvent();
      btnClose.addEventListener("click",onClick);
      btnYaoQing.addEventListener("click",onClick);
   }
   
   public function clearData() : void
   {
      removeRole();
      Unify.hide(status,btnClose,web,txtName,fright,fightBg);
      if(roleBg.currentFrame == 1)
      {
         Unify.show(btnYaoQing);
      }
   }
   
   public function checkClose(param1:Number) : void
   {
      var _loc2_:Array = [1200101,1200102,1200103];
      if(_loc2_.indexOf(param1) >= 0)
      {
         btnYaoQing.y = 2000;
      }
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
   
   private function removeEvent() : void
   {
      btnClose.removeEventListener("click",onClick);
      btnYaoQing.removeEventListener("click",onClick);
   }
   
   override public function dispose() : void
   {
      this.removeRole();
      this.removeEvent();
      super.dispose();
   }
}
