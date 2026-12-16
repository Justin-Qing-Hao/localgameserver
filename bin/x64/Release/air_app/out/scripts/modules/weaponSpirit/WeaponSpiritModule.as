package modules.weaponSpirit
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.vo.OrderVo;
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.RoleIconVo;
   import models.vo.module.WeaponSpiritVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.abc.TextAttrManager;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.MaterialManager;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.weaponSpirit.model.WSpiritProxy;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class WeaponSpiritModule extends BasicModule
   {
      
      protected var tabbar:McTabBar;
      
      private var total:int = 0;
      
      protected var btns:Array = [];
      
      protected var datas:Array = [];
      
      protected var btnEquip:McMoreButton;
      
      protected var mcbuttons:Array = [];
      
      protected var mcBtnTabbar:McTabBar;
      
      protected var txtManager:TextAttrManager;
      
      protected var fightPower:NumberCom;
      
      protected var minIcon:IconLoad;
      
      protected var showProp:ShowProp;
      
      protected var maxIcon:IconLoad;
      
      protected var equipIcon:MovieClip;
      
      protected var btnSz:McMoreButton;
      
      public var currentItemVo:ItemVo;
      
      protected var currId:int;
      
      protected var currData:Object;
      
      public function WeaponSpiritModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         btns.push(this.getBtn("btnActive"),this.getBtn("btnUpgrade"));
         btns[1].y = btns[0].y;
         btnEquip = this.createMcMoreButton("btnEquip");
         fightPower = CreateComponent.getFightNumber(659,291,this.mainPanel);
         minIcon = new IconLoad();
         minIcon.x = 431;
         minIcon.y = 152;
         this.addChild(minIcon);
         equipIcon = this.getMc("equipIcon");
         equipIcon.visible = false;
         showProp = new ShowProp();
         this.addChild(showProp);
         onePageNum = 6;
         propMessage = createPropBodyMessage(119,115,onePageNum,1,5,5);
         txtManager = new TextAttrManager(this);
         txtManager.commonSix(555,118,695);
         createMcBtnTabbar();
         tabbar = getMcTabBar(["btnUp","btnDown"]);
         tabbar.tabbarIndex = 0;
         this.hides(["btnUp","btnDown"]);
         btnSz = createMcMoreButton("btn_sz",mainPanel);
         btnSz.currentPage = userVo ? userVo.showWeaponSpirit : 0;
         initData();
      }
      
      private function createMaxIcon(param1:String) : void
      {
         if(maxIcon)
         {
            maxIcon.removeFromParent(true);
            maxIcon = null;
         }
         maxIcon = new IconLoad();
         this.getMc("animation").addChild(maxIcon);
         maxIcon.addCartoon(param1,"idle");
      }
      
      public function createMinIcon() : void
      {
         var _loc1_:int = userVo.charId;
         var _loc3_:RoleIconVo = Unify.vo(Unify.getRoleIdChange(_loc1_),"RoleIcon");
         var _loc2_:String = _loc3_.weaponSpiritIcon;
         minIcon.load(minIcon.getIconUrlByType("role",_loc2_));
      }
      
      public function initData() : void
      {
         if(!tabbar)
         {
            return;
         }
         if(!mcBtnTabbar)
         {
            return;
         }
         datas = WSpiritProxy.data;
         total = Math.ceil(datas.length / onePageNum);
         if(total == 1)
         {
            tabbar.removeAllEvent();
         }
         recordPage = 0;
         updateViewer(recordPage);
         tabbar.tabbarIndex = 0;
         mcBtnTabbar.tabbarIndex = 0;
         putOnDown();
         createMinIcon();
         updateCurrItem();
      }
      
      public function updateCurrItem() : void
      {
         clickMcBtnTabbar();
         updateRedPoint();
      }
      
      public function updateValue(param1:Object) : void
      {
         var _loc2_:WeaponSpiritVo = null;
         currData = param1;
         Unify.hide(btns);
         btns[param1.entityId ? 1 : 0].visible = true;
         var _loc4_:WeaponSpiritVo = Unify.vo(param1.id,"WeaponSpirit");
         var _loc5_:ItemVo = new ItemVo();
         _loc5_.buildFromObject(_loc4_.cloneToObject());
         txtManager.updateCommon(_loc5_);
         fightPower.number = FightPowerManager.getIns().getFightPowerByItemVo(_loc5_);
         createMaxIcon(_loc4_.showSwf);
         this.btnEquip.buttonmc.visible = !!param1.entityId;
         var _loc3_:Boolean = false;
         if(param1.entityId)
         {
            _loc3_ = _loc4_.nextId <= 0;
            btns[1].visible = !_loc3_;
         }
         if(this.btnEquip.buttonmc.visible)
         {
            _loc2_ = Unify.vo(_loc4_.nextId,"WeaponSpirit");
         }
         showProp.showProp(_loc4_,_loc2_);
         showProp.setIsMax(_loc3_);
      }
      
      private function createMcBtnTabbar() : void
      {
         var _loc5_:int = 0;
         var _loc2_:PropBody = null;
         var _loc1_:MovieClip = null;
         var _loc4_:MovieClip = null;
         var _loc3_:McButton = null;
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc5_];
            _loc1_ = MaterialManager.getIns().getMovieClip("selectLight_FB");
            _loc1_.gotoAndStop(3);
            this.addChild(_loc1_);
            _loc1_.x = propMessage.x + _loc2_.x;
            _loc1_.y = propMessage.y + _loc2_.y;
            mcbuttons.push(_loc1_);
            _loc5_++;
         }
         mcBtnTabbar = new McTabBar();
         _loc5_ = 0;
         while(_loc5_ < mcbuttons.length)
         {
            _loc4_ = mcbuttons[_loc5_];
            _loc3_ = new McButton();
            _loc3_.buttonmc = _loc4_;
            mcBtnTabbar.addMcItem(_loc3_);
            _loc5_++;
         }
         mcBtnTabbar.newAddEventListener("change",onTabbarChange);
         mcBtnTabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:Array = null;
         if(param1.currentTarget == tabbar)
         {
            _loc2_ = tabbar.buttonmcs;
            tabbar.addAllEvent();
            this.imageIsGray(_loc2_[0],false);
            this.imageIsGray(_loc2_[1],false);
            if(tabbar.tabbarIndex == 0)
            {
               recordPage = recordPage - 1;
            }
            else if(tabbar.tabbarIndex == 1)
            {
               recordPage = recordPage + 1;
            }
            if(recordPage <= 0)
            {
               recordPage = 0;
               tabbar.removeBtnEvent(0);
               this.imageIsGray(_loc2_[0],true);
            }
            else if(recordPage >= total - 1)
            {
               recordPage = total - 1;
               tabbar.removeBtnEvent(1);
               this.imageIsGray(_loc2_[1],true);
            }
            updateViewer(recordPage);
            mcBtnTabbar.tabbarIndex = -1;
         }
         else if(param1.currentTarget == mcBtnTabbar)
         {
            clickMcBtnTabbar();
         }
      }
      
      protected function clickMcBtnTabbar() : void
      {
         if(mcBtnTabbar.tabbarIndex == -1)
         {
            return;
         }
         var _loc1_:Object = mcBtnTabbar.getMcButtonByIndex(mcBtnTabbar.tabbarIndex).buttonmc.data;
         if(_loc1_)
         {
            if(_loc1_.entityId == null)
            {
               currentItemVo = BagModelManager.getIns().weaponSpirits.getItemById(_loc1_.id);
               if(currentItemVo && currentItemVo.index == ClickRoleHead.index)
               {
                  _loc1_.entityId = currentItemVo.entityId;
               }
            }
            else
            {
               currentItemVo = BagModelManager.getIns().weaponSpirits.getItemByEntityId(_loc1_.entityId);
               if(!currentItemVo)
               {
                  currentItemVo = userVo.equipments.weaponSpirit;
               }
            }
            currId = _loc1_.id;
            updateValue(_loc1_);
            putOnDown();
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc3_:PropBody = null;
         var _loc4_:OrderVo = null;
         var _loc5_:ItemVo = null;
         if(datas)
         {
            Unify.hide(mcbuttons);
            removePropBodyAll(propMessage);
            _loc7_ = 0;
            while(_loc7_ < propMessage.propBodys.length)
            {
               _loc6_ = _loc7_ + param1 * onePageNum;
               _loc2_ = mcbuttons[_loc7_];
               _loc2_.data = null;
               if(_loc6_ < datas.length)
               {
                  _loc3_ = propMessage.propBodys[_loc7_];
                  _loc4_ = datas[_loc6_];
                  _loc5_ = new ItemVo();
                  _loc5_.setItemIdNum(_loc4_.id,0);
                  _loc3_.addPropByItemVo(_loc5_);
                  _loc2_.data = _loc4_;
                  _loc2_.visible = true;
               }
               _loc7_++;
            }
         }
      }
      
      private function checkIcon(param1:UserVO) : void
      {
         if(param1 == UserModelManager.getIns().playerUserVo1)
         {
            equipIcon.gotoAndStop(2);
         }
         else if(param1 == UserModelManager.getIns().playerUserVo2)
         {
            equipIcon.gotoAndStop(3);
         }
         else
         {
            equipIcon.gotoAndStop(1);
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.currentTarget;
         if(_loc2_ == btnSz)
         {
            btnSz.currentPage = 1 - btnSz.currentPage;
            this.newDispatchEvent("change role",btnSz.currentPage);
         }
         else
         {
            this.newDispatchEvent("event-click",{"type":btnEquip.currentPage});
            if(btnEquip.currentPage == 0)
            {
               this.newDispatchEvent("event-click",{
                  "type":"CMD_PUT_ON_ITEM",
                  "itemVo":currentItemVo
               });
            }
            else
            {
               this.newDispatchEvent("event-click",{
                  "type":"CMD_PUT_DOWN_ITEM",
                  "itemVo":currentItemVo
               });
            }
         }
      }
      
      public function putOnDown() : void
      {
         var _loc1_:ItemVo = userVo.equipments.weaponSpirit;
         if(_loc1_ && _loc1_.id == currId)
         {
            btnEquip.currentPage = 1;
            Unify.show(equipIcon);
         }
         else
         {
            btnEquip.currentPage = 0;
            Unify.hide(equipIcon);
         }
         checkIcon(userVo);
      }
      
      public function updateItemVo(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc3_:PropBody = null;
         var _loc2_:MovieClip = null;
         var _loc5_:OrderVo = null;
         var _loc4_:ItemVo = null;
         _loc6_ = 0;
         while(_loc6_ < propMessage.propBodys.length)
         {
            _loc3_ = propMessage.propBodys[_loc6_];
            _loc2_ = mcbuttons[_loc6_];
            _loc5_ = _loc2_.data;
            if(_loc5_ && (_loc5_.id == param1.id || _loc5_.entityId && _loc5_.entityId == param1.entityId))
            {
               _loc2_.data.id = param1.id;
               _loc4_ = new ItemVo();
               _loc4_.buildFromObject(param1);
               _loc3_.addPropByItemVo(_loc4_);
            }
            _loc6_++;
         }
         updateCurrItem();
      }
      
      protected function updateRedPoint() : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         var _loc1_:Number = NaN;
         var _loc4_:Array = WSpiritProxy.redPoint(datas);
         _loc5_ = 0;
         while(_loc5_ < propMessage.propBodys.length)
         {
            _loc3_ = _loc5_ + recordPage * onePageNum;
            _loc2_ = propMessage.propBodys[_loc5_];
            if(_loc2_.data.redpoint)
            {
               _loc2_.removeChild(_loc2_.data.redpoint);
               _loc2_.data.redpoint = null;
            }
            if(_loc3_ < datas.length)
            {
               _loc1_ = Number(_loc4_[_loc3_]);
               if(_loc1_ > 0)
               {
                  _loc2_.data.redpoint = this.getMovieClip("markLabel");
                  _loc2_.data.redpoint.x = -47;
                  _loc2_.data.redpoint.gotoAndStop(_loc1_);
                  _loc2_.addChild(_loc2_.data.redpoint);
               }
            }
            _loc5_++;
         }
      }
      
      public function get param() : Object
      {
         return {
            "id":currId,
            "index":ClickRoleHead.index
         };
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.wdcgame.engine.model.SkillConfigVO;
import com.ywxgame.models.manager.ConsumeManager;
import com.ywxgame.models.vo.ConsumeVo;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.WeaponSpiritVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.Prop;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;

class ShowProp extends BasicView
{
   
   protected var skillMessage:PropMessage;
   
   protected var txtName:TextField;
   
   protected var txtSkillName:TextField;
   
   public function ShowProp()
   {
      super();
      var _loc1_:int = 3;
      propMessage = this.createPropBodyMessage(360,401,_loc1_,_loc1_,11);
      skillMessage = this.createPropBodyMessage(661,411,1);
      txtName = this.createTextField(291,81,150,28,"center",20);
      txtSkillName = this.createTextField(630,485,128,23,"center",16,0);
   }
   
   public function showProp(param1:WeaponSpiritVo, param2:WeaponSpiritVo = null) : void
   {
      var _loc9_:int = 0;
      var _loc4_:ConsumeVo = null;
      var _loc7_:ItemVo = null;
      var _loc3_:PropBody = null;
      var _loc8_:SkillConfigVO = null;
      this.txtName.text = param1.name;
      this.removePropBodyAll(propMessage);
      this.removePropBodyAll(skillMessage);
      Unify.hide(propMessage.array);
      var _loc10_:String = param1.openSubType;
      var _loc5_:String = param1.openCount;
      if(param2)
      {
         _loc10_ = param2.openSubType;
         _loc5_ = param2.openCount;
      }
      var _loc6_:Vector.<ConsumeVo> = ConsumeManager.getIns().getShowValues({
         "consume_type":"item",
         "consume_subType":_loc10_,
         "consume_count":_loc5_
      });
      propMessage.setCenterRank(_loc6_.length);
      _loc9_ = 0;
      while(_loc9_ < _loc6_.length)
      {
         _loc4_ = _loc6_[_loc9_];
         _loc7_ = new ItemVo(_loc4_.id);
         _loc3_ = propMessage.propBodys[_loc9_];
         _loc3_.addPropByItemVo(_loc7_);
         _loc3_.addFenShu(_loc4_.numFormat,_loc4_.colorItem);
         _loc3_.visible = true;
         _loc9_++;
      }
      if(param1.skillId > 0)
      {
         _loc8_ = ItemVoManager.getIns().getSkillVo(param1.skillId);
         _loc3_ = skillMessage.propBodys[0];
         _loc3_.addProp(new Prop(_loc8_.id));
         _loc3_.prop.skillVo = _loc8_;
         txtSkillName.text = _loc8_.name;
      }
      this.addPropBodyEvent(propMessage);
      this.addPropBodyEvent(skillMessage);
   }
   
   public function setIsMax(param1:Boolean) : void
   {
      propMessage.visible = !param1;
   }
}
