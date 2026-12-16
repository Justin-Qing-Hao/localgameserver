package modules.wing
{
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.WingManager;
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.EquipmentParam;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import models.vo.wing.FeatherVo;
   import models.vo.wing.WingIdVo;
   import models.vo.wing.WingSkillVo;
   import models.vo.wing.WingVo;
   import modules.BasicModule;
   import modules.abc.TextAttrManager;
   import modules.utils.MarkLabel;
   import modules.utils.MaterialManager;
   import modules.utils.RoleDisplay;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import modules.wing.utils.WingConst;
   import modules.wing.view.item.AttributePanel;
   import modules.wing.view.item.WingControl;
   import modules.wing.view.item.WingSelect;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class WingModule extends BasicModule
   {
      
      private var attrPanel:AttributePanel;
      
      private var control:WingControl;
      
      private var select:WingSelect;
      
      private var markLabel:MarkLabel;
      
      private var tabbar:McTabBar;
      
      private var pNum:MovieClip;
      
      private var txtName:TextField;
      
      protected var roleDisplay:RoleDisplay;
      
      private var _userVo:UserVO;
      
      private var wingVo:WingVo;
      
      private var wingItemVo:ItemVo;
      
      private var tm:TextAttrManager;
      
      protected var skillIconMin:PropBody;
      
      protected var btnSz:McMoreButton;
      
      protected var btns:Vector.<McButton> = new Vector.<McButton>();
      
      private var red:Sprite;
      
      public function WingModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         red = Unify.redSprite;
         red.visible = false;
         this.getMc("btn3").addChild(red);
         roleDisplay = new RoleDisplay();
         skillIconMin = new PropBody(new MovieClip());
         skillIconMin.x = 280;
         skillIconMin.y = 290;
         skillIconMin.scaleX = skillIconMin.scaleY = 0.5;
         skillIconMin.addEventListener("mouseOver",onSkillTip);
         mainPanel.addChild(skillIconMin);
         this.createRole(userVo);
         pNum = mainPanel["pNum"];
         pNum.gotoAndStop(pNum.totalFrames);
         txtName = this.createTextField(300,76,130,25,"center",18);
         onePageNum = 6;
         propMessage = createPropBodyMessage(204,104,onePageNum,2,210,10);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            _loc1_.data["pos"] = _loc2_;
            _loc2_++;
         }
         this.attrPanel = new AttributePanel(mainPanel["attributeWing"],mainPanel["attributeFeather"]);
         this.control = new WingControl(mainPanel["controlPanel"]);
         this.control.newAddEventListener("event-click",onControl);
         this.select = new WingSelect(mainPanel);
         this.select.newAddEventListener("event-click",onSelectWing);
         this.select.selectFirst();
         tabbar = getMcTabBar(["btn1","btn2","btn3","btn4"]);
         tabbar.tabbarIndex = 0;
         tm = new TextAttrManager(this);
         tm.createRect(315,305,125,320);
         btnSz = createMcMoreButton("btn_sz",mainPanel);
         btnSz.currentPage = userVo.showWing;
         markLabel = new MarkLabel(this.moduleName);
         markLabel.setPropMessage(select.getPropMessage());
         this.addChild(markLabel);
      }
      
      protected function onSkillTip(param1:MouseEvent) : void
      {
         var _loc2_:int = 931 + ClickRoleHead.index;
         var _loc3_:WingSkillVo = Unify.vo(wingItemVo ? wingItemVo.wingSkillId : wingVo.originalWingSkillId,"WingSkill");
         TipsManager.getIns().showSimple(Unify.tip(_loc2_,[_loc3_.name,_loc3_.describe]),skillIconMin);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         btnSz.currentPage = 1 - btnSz.currentPage;
         this.newDispatchEvent("change role",btnSz.currentPage);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = tabbar.tabbarIndex;
         attrPanel.hideShow(_loc2_);
         this.newDispatchEvent("change",_loc2_);
      }
      
      public function changeWingFacade(param1:Object) : void
      {
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.buildFromObject(wingItemVo.cloneToObject());
         _loc2_.wingFacade = Number(param1);
         updateBodyWing(_loc2_,_loc2_.id);
      }
      
      public function updateBodyWing(param1:ItemVo, param2:int) : void
      {
         var _loc4_:String = param1.part;
         var _loc3_:EquipmentParam = new EquipmentParam();
         if(param2 > 0)
         {
            _userVo.equipments.addItem(param1);
         }
         else
         {
            _userVo.equipments.removeItem(param1);
         }
         _loc3_.ChangeYf_Mz_Wp_Cb(_userVo.userId,_userVo.ps,_loc4_,param2);
         roleDisplay.ChangeEquipment(_loc3_);
      }
      
      private function updateBodyFeather(param1:ItemVo) : void
      {
         var _loc6_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = 0;
         var _loc5_:ItemVo = null;
         var _loc4_:FeatherVo = null;
         removePropBodyAll(propMessage);
         if(param1.inlayInfo.length > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < onePageNum)
            {
               _loc2_ = propMessage.propBodys[_loc6_];
               _loc3_ = 0;
               while(_loc3_ < param1.inlayInfo.length)
               {
                  _loc5_ = param1.inlayInfo[_loc3_];
                  if(_loc2_.data.pos == _loc5_.pos)
                  {
                     _loc2_.addPropByItemVo(_loc5_);
                     _loc4_ = Unify.vo(_loc5_.id,"Feather");
                     if(_loc4_.isAdvance == 1)
                     {
                        addRefineBtn(_loc2_,_loc5_);
                     }
                  }
                  _loc3_++;
               }
               _loc6_++;
            }
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            this.newDispatchEvent("event-click",{
               "entityId":wingItemVo.entityId,
               "i":_loc2_.data.pos
            },4);
         }
      }
      
      private function createRole(param1:UserVO) : void
      {
         _userVo = roleDisplay.createUser(param1);
         roleDisplay.createRole(_userVo);
         this.mainPanel["roleContainer"].addChild(roleDisplay);
      }
      
      protected function onControl(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      protected function onSelectWing(param1:MoonEvent) : void
      {
         var _loc2_:WingIdVo = param1.data as WingIdVo;
         wingItemVo = WingManager.getIns().getWingItemVo(_loc2_.id);
         if(wingItemVo)
         {
            WingManager.getIns().currWingItemVo = wingItemVo;
         }
         else
         {
            WingManager.getIns().currWingItemVo = null;
            wingItemVo = new ItemVo();
            wingItemVo.id = _loc2_.id;
            wingItemVo.level = 1;
            wingItemVo.part = "wing";
            wingItemVo.pos = -1;
            wingItemVo.wingFacade = WingManager.getIns().getWingVo(_loc2_.id,_loc2_.level).wingFacade;
         }
         updateBodyWing(wingItemVo,wingItemVo.id);
         updateBodyFeather(wingItemVo);
         updateAttrPanelFeather();
         pNum.gotoAndStop(wingItemVo.pos > 0 ? wingItemVo.pos : pNum.totalFrames);
         wingVo = WingManager.getIns().getWingVo(_loc2_.id,wingItemVo.level);
         control.update(wingVo);
         txtName.text = wingVo.name;
         this.updateLock();
         this.updateSkillIcon();
         this.updateMark();
         this.newDispatchEvent("UPDATE_SELECT_WING",wingVo);
      }
      
      public function updateSkillIcon() : void
      {
         var _loc1_:Object = null;
         this.skillIconMin.removeProp();
         if(wingItemVo.wingSkillId > 0)
         {
            _loc1_ = Unify.vo(wingItemVo.wingSkillId,"WingSkill");
            this.skillIconMin.addProp(new Prop(_loc1_.originalWingSkillId));
         }
      }
      
      private function updateLock() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:int = int(wingVo.hole);
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            _loc1_.removeIcon();
            _loc3_++;
         }
         _loc3_ = _loc2_;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            _loc1_.addIcon(MaterialManager.getIns().getBitmap("lock"),10,10);
            _loc3_++;
         }
      }
      
      public function updateMark() : void
      {
         markLabel && markLabel.update();
         var _loc1_:Boolean = WingManager.getIns().checkWingFacade(WingManager.getIns().currWingItemVo);
         red.visible = _loc1_;
      }
      
      public function update(param1:Object) : void
      {
         select.update(param1);
         attrPanel.updateWing();
         this.updateMark();
      }
      
      public function updateRole() : void
      {
         if(this.mainPanel)
         {
            this.createRole(userVo);
            select.updateRole();
            this.updateMark();
         }
      }
      
      public function updateYuZhi() : void
      {
         control.updateYuZhi();
      }
      
      public function updateWingSkill() : void
      {
         select.updateWingSkill();
      }
      
      public function updateFeather(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:ItemVo = null;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc4_];
            if(_loc2_.prop)
            {
               if(_loc2_.prop.itemVo.entityId == param1.entityId)
               {
                  _loc3_ = new ItemVo();
                  _loc3_.buildFromObject(param1);
                  _loc2_.addPropByItemVo(_loc3_);
               }
            }
            _loc4_++;
         }
      }
      
      public function updateEquipment(param1:EquipmentParam) : void
      {
         if(param1.type != 6)
         {
            return;
         }
         if(this._userVo.userId == param1.userId && param1.pNum == this._userVo.ps)
         {
            this._userVo.showWing = 0;
            if(param1.isShow)
            {
               this._userVo.showWing = 1;
            }
            roleDisplay.ChangeEquipment(param1);
         }
      }
      
      public function updateAdvance(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ItemVo = null;
         if(wingItemVo.inlayInfo.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < wingItemVo.inlayInfo.length)
            {
               _loc3_ = wingItemVo.inlayInfo[_loc2_];
               if(_loc3_.entityId == param1.entityId)
               {
                  _loc3_.buildFromObject(param1);
               }
               _loc2_++;
            }
         }
         updateBodyFeather(wingItemVo);
      }
      
      override protected function removePropBodyAll(param1:PropMessage) : void
      {
         super.removePropBodyAll(param1);
         for each(var _loc2_:McButton in btns)
         {
            _loc2_.data = null;
            _loc2_.newRemoveEventListener("event-up",onRefineHandler);
            _loc2_.newRemoveEventListener("event-over",onRefineHandler);
            param1.removeChild(_loc2_.buttonmc);
            _loc2_.dispose();
            _loc2_ = null;
         }
         btns.length = 0;
      }
      
      protected function addRefineBtn(param1:PropBody, param2:ItemVo) : void
      {
         var _loc3_:McButton = new McButton();
         var _loc4_:MovieClip = MaterialManager.getIns().getMovieClip("btn_upgrade_arrow");
         _loc3_.buttonmc = _loc4_;
         _loc3_.addEvent();
         _loc3_.isButtonModel = true;
         _loc3_.newAddEventListener("event-up",onRefineHandler);
         _loc3_.newAddEventListener("event-over",onRefineHandler);
         _loc3_.data = param2;
         propMessage.addChild(_loc4_);
         btns.push(_loc3_);
         _loc4_.x = param1.x + 36;
         _loc4_.y = param1.y + 35;
         trace(_loc4_.visible,_loc4_.parent);
      }
      
      protected function onRefineHandler(param1:MoonEvent) : void
      {
         var _loc3_:ItemVo = null;
         var _loc4_:int = 0;
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(param1.type == "event-up")
         {
            _loc3_ = _loc2_.data as ItemVo;
            _loc4_ = 0;
            while(_loc4_ < wingItemVo.inlayInfo.length)
            {
               if(_loc3_.entityId == wingItemVo.inlayInfo[_loc4_].entityId)
               {
                  _loc3_ = wingItemVo.inlayInfo[_loc4_];
                  break;
               }
               _loc4_++;
            }
            EventManager.emit(WingConst.OPEN_UPDATE,_loc3_);
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "event-over")
         {
            TipsManager.getIns().showSimple(TipsManager.common("点击可进阶羽毛"),_loc2_.buttonmc);
         }
      }
      
      public function updateAttrPanelFeather() : void
      {
         attrPanel.updateFeather(wingItemVo.id);
      }
      
      public function get index() : int
      {
         return pNum.currentFrame - 1;
      }
      
      override public function dispose() : void
      {
         if(isActivity)
         {
            skillIconMin.removeEventListener("mouseOver",onSkillTip);
            tm.dispose();
            tabbar.dispose();
            attrPanel.dispose();
            control.dispose();
            select.dispose();
            tabbar = null;
            tm = null;
            attrPanel = null;
            control = null;
            select = null;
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

