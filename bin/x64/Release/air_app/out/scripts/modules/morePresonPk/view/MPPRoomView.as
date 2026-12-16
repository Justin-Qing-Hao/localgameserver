package modules.morePresonPk.view
{
   import com.ywxgame.models.manager.MPPManager;
   import models.GameData;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class MPPRoomView extends BasicView
   {
      
      private var data:Object;
      
      private var items:Array;
      
      private var btnReady:McMoreButton;
      
      public function MPPRoomView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("roomPanel");
         super.render();
         btnReady = this.createMcMoreButton("btnReady");
         this.createItem();
         this.update();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.x = 10 + int(_loc2_ / 2) * (_loc1_.width + 180);
            _loc1_.y = 59 + int(_loc2_ % 2) * (_loc1_.height + 0);
            _loc1_.pos = _loc2_;
            _loc1_.newAddEventListener("event-click",onClickItem);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onClickItem(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",{"status":1 - btnReady.currentPage},"CHANGE_STATUS");
      }
      
      public function setData(param1:Object) : void
      {
         MPPManager.getIns().pushRoom(param1);
         this.data = param1;
         this.update();
      }
      
      protected function clear() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.clear();
            _loc2_++;
         }
      }
      
      protected function update() : void
      {
         var _loc6_:Array = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:Item = null;
         var _loc4_:int = 0;
         if(this.mainPanel != null && this.data != null)
         {
            _loc6_ = this.data.players;
            _loc3_ = this.data.seating;
            this.clear();
            _loc5_ = 0;
            while(_loc5_ < _loc6_.length)
            {
               _loc2_ = _loc6_[_loc5_];
               _loc1_ = items[_loc5_];
               _loc2_["index"] = _loc5_;
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  if(_loc2_.playerId == _loc3_[_loc4_])
                  {
                     _loc1_ = items[_loc4_];
                     _loc1_.setData(_loc2_);
                  }
                  _loc4_++;
               }
               if(_loc2_.playerId == GameData.uid)
               {
                  btnReady.currentPage = _loc2_.status;
               }
               _loc5_++;
            }
            _loc2_ = _loc6_[0];
            mainPanel.btnStart.visible = _loc2_.playerId == GameData.uid;
            mainPanel.btnReady.visible = !mainPanel.btnStart.visible;
            mainPanel.btnPassword.visible = mainPanel.btnStart.visible;
            if(mainPanel.btnStart.visible)
            {
               _loc5_ = 0;
               while(_loc5_ < items.length)
               {
                  _loc1_ = items[_loc5_];
                  if(_loc1_.uid != GameData.uid)
                  {
                     _loc1_.btnClose.visible = !_loc1_.btnChange.visible;
                  }
                  _loc5_++;
               }
            }
            else
            {
               _loc5_ = 0;
               while(_loc5_ < items.length)
               {
                  _loc1_ = items[_loc5_];
                  _loc1_.btnClose.visible = false;
                  _loc5_++;
               }
            }
            _loc5_ = 0;
            while(_loc5_ < items.length)
            {
               _loc1_ = items[_loc5_];
               if(_loc1_.hasData)
               {
                  if(_loc1_.index == 0)
                  {
                     _loc1_.setStatus(1);
                  }
                  else
                  {
                     _loc1_.setStatus(0);
                  }
               }
               _loc5_++;
            }
         }
      }
      
      public function get roomId() : String
      {
         return this.data.roomId;
      }
      
      override public function dispose() : void
      {
         var _loc1_:Item = null;
         var _loc2_:int = 0;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.removeRole();
               _loc2_++;
            }
         }
         super.dispose();
      }
   }
}

import com.wdcgame.engine.managers.ManModelManager;
import com.wdcgame.engine.model.RoleConfigVO;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.UserVO;
import modules.basic.BasicView;
import modules.utils.Unify;
import viewers.component.ManDisplay;

class Item extends BasicView
{
   
   private var container:MovieClip;
   
   public var btnChange:SimpleButton;
   
   public var btnClose:SimpleButton;
   
   private var status:MovieClip;
   
   private var roleDisplay:ManDisplay;
   
   private var txtName:TextField;
   
   private var data:Object;
   
   public var uid:Number;
   
   public var pos:int;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("roomItem");
      container = mainPanel["container"];
      btnChange = mainPanel["btnChange"];
      btnClose = mainPanel["btnClose"];
      status = mainPanel["status"];
      mainPanel.setChildIndex(btnClose,mainPanel.numChildren - 1);
      txtName = this.createTextField(97,2,179,25);
      this.addBtnEventByName("btnChange");
      this.addBtnEventByName("btnClose");
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      this.txtName.text = Unify.getSimpleString(param1.name);
      this.uid = param1.playerId;
      this.createRole();
      this.btnChange.visible = false;
   }
   
   public function clear() : void
   {
      this.data = null;
      this.txtName.text = "";
      this.removeRole();
      btnChange.visible = true;
      btnClose.visible = false;
      status.gotoAndStop(3);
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
      else if(_loc2_ == btnChange)
      {
         this.newDispatchEvent("event-click",{"pos":pos},"CHANGE_SEAT");
      }
   }
   
   public function removeRole() : void
   {
      if(roleDisplay)
      {
         if(container.contains(roleDisplay.gameObject))
         {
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
      _loc2_.initEquipment(this.data);
      roleDisplay = new ManDisplay(_loc2_.charId,_loc2_,0,0);
      container.addChild(roleDisplay.gameObject);
   }
   
   override public function dispose() : void
   {
      this.data = null;
      this.removeBtnEventByName("btnChange");
      this.removeBtnEventByName("btnClose");
      super.dispose();
   }
}
