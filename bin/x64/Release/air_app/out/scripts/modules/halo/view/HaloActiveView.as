package modules.halo.view
{
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.HaloManager;
   import controllers.ClickRoleHead;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.EquipmentParam;
   import models.vo.UserVO;
   import modules.basic.BasicView;
   import modules.utils.AttributeValue;
   import modules.utils.RoleDisplay;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class HaloActiveView extends BasicView
   {
      
      private var haloVo:Object;
      
      private var txtAttr:TextField;
      
      private var txtName:TextField;
      
      private var txtTips:TextField;
      
      private var btn_up_down:McMoreButton;
      
      private var btn_show_hide:McMoreButton;
      
      private var itemActive:ItemActive;
      
      protected var roleDisplay:RoleDisplay;
      
      protected var _userVo:UserVO;
      
      protected var btnSz:McMoreButton;
      
      public function HaloActiveView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("active");
         super.render();
         txtAttr = this.createTextField(251,370,250,20,"center",17,13257728);
         txtName = this.createTextField(299,123,146,27,"center",20);
         txtTips = this.createTitleText(225,511,298,"",905,"center",14,8869168);
         btn_up_down = this.createMcMoreButton("btn_up_down");
         itemActive = new ItemActive(mainPanel.activeView);
         mainPanel.activeView.btn_active.addEventListener("click",onActive);
         roleDisplay = new RoleDisplay();
         EventManager.on("UPDATE_HALO_FACADE",updateFacade);
         btnSz = createMcMoreButton("btn_sz",mainPanel);
         btnSz.currentPage = userVo.showHalo;
      }
      
      private function onActive(param1:MouseEvent) : void
      {
         this.newDispatchEvent("event-click",{"haloId":this.haloVo.id});
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         if(param1.currentTarget == btnSz)
         {
            btnSz.currentPage = 1 - btnSz.currentPage;
            this.newDispatchEvent("change role",btnSz.currentPage);
         }
         else
         {
            _loc2_ = param1.currentTarget.name;
            _loc3_ = int(btn_up_down.currentPage == 0 ? this.haloVo.id : 0);
            this.newDispatchEvent("change",{
               "name":_loc2_,
               "haloId":_loc3_
            });
         }
      }
      
      private function updateFacade(param1:int) : void
      {
         _userVo.haloFacadeId = param1;
         if(this.roleDisplay)
         {
            this.roleDisplay.refresh();
         }
      }
      
      private function createRole(param1:UserVO) : void
      {
         _userVo = roleDisplay.createUser(param1);
         _userVo.haloId = haloVo.id;
         _userVo.haloFacadeId = HaloManager.getIns().getMyHaloFacade(_userVo.haloId);
         if(_userVo.haloFacadeId == -1)
         {
            _userVo.haloFacadeId = this.haloVo.initFacadeIdID;
         }
         roleDisplay.createRole(_userVo);
      }
      
      public function updateEquipment(param1:EquipmentParam) : void
      {
         if(!param1 || param1.type != 10 || !_userVo)
         {
            return;
         }
         if(this._userVo.userId == param1.userId && param1.pNum == this._userVo.ps)
         {
            this._userVo.showHalo = 0;
            if(param1.isShow)
            {
               this._userVo.showHalo = 1;
            }
            btnSz.currentPage = this._userVo.showHalo;
            roleDisplay.ChangeEquipment(param1);
         }
      }
      
      public function updateRole() : void
      {
         if(mainPanel)
         {
            btnSz.currentPage = ClickRoleHead.userVo.showHalo;
            this.createRole(ClickRoleHead.userVo);
            mainPanel.roleContainer.addChild(roleDisplay);
            mainPanel.roleContainer.mouseEnabled = false;
            mainPanel.roleContainer.mouseChildren = false;
            this.upDown();
         }
      }
      
      protected function onc1(param1:MouseEvent) : void
      {
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc3_:int = 0;
         this.haloVo = param1;
         this.upDown();
         itemActive.update(param1);
         txtName.text = param1.name;
         var _loc2_:Array = AttributeValue.getNameValuesByObject(param1);
         txtAttr.text = "";
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            txtAttr.appendText(_loc2_[_loc3_] + "    ");
            _loc3_++;
         }
         this.update();
      }
      
      public function update(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = HaloManager.getIns().getActiveHalo(haloVo.id) != null;
         btn_up_down.visible = _loc2_;
         txtTips.visible = _loc2_;
         mainPanel.bestHeight.visible = _loc2_;
         itemActive.visible = !_loc2_;
         if(param1)
         {
            _userVo.haloFacadeId = HaloManager.getIns().getMyHaloFacade(_userVo.haloId);
            if(this.roleDisplay)
            {
               this.roleDisplay.refresh();
            }
         }
      }
      
      public function upDown() : void
      {
         var _loc1_:Boolean = false;
         if(haloVo)
         {
            _loc1_ = HaloManager.getIns().getBody() == haloVo.id;
            this.getMc("pNum").visible = _loc1_;
            if(_loc1_)
            {
               this.getMc("pNum").gotoAndStop(ClickRoleHead.index + 1);
            }
            this.btn_up_down.currentPage = _loc1_ ? 1 : 0;
         }
      }
      
      override public function dispose() : void
      {
         EventManager.off("UPDATE_HALO_FACADE",updateFacade);
         if(mainPanel)
         {
            mainPanel.activeView.btn_active.removeEventListener("click",onActive);
         }
         if(roleDisplay)
         {
            roleDisplay.dispose();
            roleDisplay = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.ConsumeManager;
import com.ywxgame.models.vo.ConsumeVo;
import flash.display.MovieClip;
import models.vo.module.HaloVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;

class ItemActive extends BasicView
{
   
   public function ItemActive(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.propMessage = this.createPropBodyMessage(119,33);
      this.mainPanel.addChild(this.propMessage);
   }
   
   public function update(param1:Object) : void
   {
      var _loc3_:HaloVo = param1 as HaloVo;
      var _loc4_:ItemVo = new ItemVo(Number(_loc3_.consume_subType),0);
      var _loc2_:ConsumeVo = ConsumeManager.getIns().getShowValues(_loc3_)[0];
      this.removePropBodyAll(propMessage);
      propMessage.propBodys[0].addPropByItemVo(_loc4_);
      propMessage.propBodys[0].setShowConsume(_loc2_);
      this.addPropBodyEvent(propMessage);
   }
   
   override public function set visible(param1:Boolean) : void
   {
      this.mainPanel.visible = param1;
   }
}
