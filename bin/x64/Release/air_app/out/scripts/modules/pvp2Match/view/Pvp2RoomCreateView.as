package modules.pvp2Match.view
{
   import flash.text.TextField;
   import models.GameData;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class Pvp2RoomCreateView extends BasicView
   {
      
      private var items:Array = [];
      
      private var txtRoomId:TextField;
      
      private var btnReady:McMoreButton;
      
      public var isRoomHost:Boolean;
      
      public function Pvp2RoomCreateView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.mainPanel = this.addMovieClip("roomCreatePanel");
         super.render();
         this.txtRoomId = this.createTextField(380,131,116,27,"center",18);
         btnReady = this.createMcMoreButton("btnReady");
         this.createItem();
      }
      
      private function onClickItem(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",{"status":1 - btnReady.currentPage},"CHANGE_STATUS");
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = new Item(this.getMc("item" + _loc2_));
            _loc1_.newAddEventListener("event-click",onClickItem);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function update(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc2_:Item = null;
         var _loc4_:Object = null;
         this.txtRoomId.text = param1.roomId;
         var _loc3_:Array = param1.players;
         _loc5_ = 0;
         while(_loc5_ < items.length)
         {
            _loc2_ = items[_loc5_];
            _loc2_.clear();
            if(_loc5_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc5_];
               _loc4_["index"] = _loc5_;
               _loc2_.setData(_loc4_);
               if(_loc4_.playerId == GameData.uid)
               {
                  btnReady.currentPage = _loc4_.status;
               }
            }
            _loc5_++;
         }
         _loc4_ = _loc3_[0];
         isRoomHost = _loc4_.playerId == GameData.uid;
         mainPanel.btnStart.visible = isRoomHost;
         mainPanel.btnReady.visible = !mainPanel.btnStart.visible;
         mainPanel.btnPassword.visible = mainPanel.btnStart.visible;
         if(mainPanel.btnStart.visible)
         {
            _loc5_ = 0;
            while(_loc5_ < items.length)
            {
               _loc2_ = items[_loc5_];
               if(_loc2_.uid == GameData.uid)
               {
                  _loc2_.btnClose.visible = false;
               }
               else if(_loc2_.hasData)
               {
                  _loc2_.btnClose.visible = true;
               }
               _loc5_++;
            }
         }
         else
         {
            _loc5_ = 0;
            while(_loc5_ < items.length)
            {
               _loc2_ = items[_loc5_];
               _loc2_.btnClose.visible = false;
               _loc5_++;
            }
         }
         _loc5_ = 0;
         while(_loc5_ < items.length)
         {
            _loc2_ = items[_loc5_];
            if(_loc2_.hasData)
            {
               if(_loc2_.index == 0)
               {
                  _loc2_.setStatus(1);
               }
               else
               {
                  _loc2_.setStatus(0);
               }
            }
            _loc5_++;
         }
      }
      
      public function get roomReady() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            if(_loc2_.hasData)
            {
               _loc1_++;
            }
            _loc3_++;
         }
         return _loc1_ == items.length;
      }
      
      public function get roomId() : String
      {
         return txtRoomId.text;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.wdcgame.engine.managers.ManModelManager;
import com.wdcgame.engine.model.RoleConfigVO;
import com.ywxgame.models.vo.PvpSeasonVo;
import flash.display.DisplayObject;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.UserVO;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.MenuManager;
import modules.utils.RoleLoad;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.TipsManager;
import viewers.component.ManDisplay;

class Item extends BasicView
{
   
   public var btnClose:SimpleButton;
   
   private var status:MovieClip;
   
   public var uid:Number;
   
   public var pos:int;
   
   private var txtDes:TextField;
   
   private var txtName:TextField;
   
   private var container:MovieClip;
   
   private var vo:PvpSeasonVo;
   
   private var roleDisplay:ManDisplay;
   
   private var data:Object;
   
   private var paiwei:IconLoad;
   
   public function Item(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.container = this.getMc("container");
      paiwei = new IconLoad();
      paiwei.y = 40;
      mainPanel.addChild(paiwei);
      this.createText();
      btnClose = mainPanel["btnClose"];
      status = mainPanel["status"];
      this.addBtnEventByName("btnClose");
      mainPanel.setChildIndex(btnClose,mainPanel.numChildren - 1);
   }
   
   public function clear() : void
   {
      this.txtDes.text = "";
      this.txtName.text = "";
      this.paiwei.clearData();
      this.removeRole();
      this.data = null;
      btnClose.visible = false;
      status.gotoAndStop(3);
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      this.uid = param1.playerId;
      this.vo = new PvpSeasonVo();
      this.vo.buildFromObject(param1.pvp2Season);
      this.addPaiweiIcon(vo.level);
      this.txtName.text = Unify.getSimpleString(param1.name);
      this.setTextDes(param1.fightPower,vo.winProgress + "%",vo.winMax,vo.score);
      this.createRole();
      if(index == 0)
      {
         paiwei.x = 74;
      }
      else
      {
         paiwei.x = 345;
      }
   }
   
   public function setStatus(param1:int) : void
   {
      if(param1 > 0)
      {
         status.gotoAndStop(param1);
      }
      else
      {
         data.status == 1 ? status.gotoAndStop(2) : status.gotoAndStop(3);
      }
   }
   
   public function get index() : int
   {
      return data.index;
   }
   
   public function get hasData() : Boolean
   {
      return data != null;
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:Object = param1.currentTarget;
      if(_loc2_ == btnClose)
      {
         this.newDispatchEvent("event-click",{"targetPlayerId":uid},"KICK_PLAYER");
      }
   }
   
   private function setTextDes(param1:*, param2:*, param3:*, param4:*) : void
   {
      txtDes.appendText("战力：" + param1 + "\n");
      txtDes.appendText("胜率：" + param2 + "\n");
      txtDes.appendText("连胜：" + param3 + "\n");
      txtDes.appendText("积分：" + param4 + "\n");
   }
   
   private function addPaiweiIcon(param1:int) : void
   {
      var _loc2_:String = vo.pvpGarde.icon;
      paiwei.load(paiwei.getIconUrlByType("pvpMatch",_loc2_));
   }
   
   private function removeRole() : void
   {
      if(roleDisplay)
      {
         if(container.contains(roleDisplay.gameObject))
         {
            container.removeChild(roleDisplay.gameObject);
            roleDisplay.gameObject.removeEventListener("click",createMenu);
            roleDisplay.gameObject.removeEventListener("mouseOver",mouseOver);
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
      _loc2_.initEquipment(this.data);
      roleDisplay = new ManDisplay(_loc2_.charId,_loc2_,0,0);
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
   
   private function loadRole(param1:RoleLoad, param2:int) : void
   {
      var _loc3_:int = Unify.getRoleIdChange(param2);
      if(param1)
      {
         param1.setIdAndName(_loc3_,"pvpRole");
      }
   }
   
   private function createText() : void
   {
      txtName = this.createTextField(173,5,142,27,"center",18);
      txtDes = TextManager.createTextMultiline(185,305,250,150,18);
      mainPanel.addChild(txtDes);
      mainPanel.addChild(txtName);
   }
   
   override public function dispose() : void
   {
      removeRole();
      super.dispose();
   }
}
