package modules.wardRobe
{
   import com.ywxgame.models.manager.WardRobeManager;
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import localfix.EntranceBurst;
   import models.vo.module.TitleVo;
   import models.vo.module.WardRobeVo;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.mall.view.SeekItemView;
   import modules.utils.RoleDisplay;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class WardRobeModule extends BasicModule
   {
      
      private var roleDisplay:RoleDisplay;
      
      private var tabbar:McTabBar;
      
      private var tempEquip:Equipment;
      
      protected var seekView:SeekItemView;
      
      public function WardRobeModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(748);
         help.tip.addDisplayEvent("btnReset",750);
         this.createRole();
         this.createProp();
         this.createTabbar();
         this.createText();
         this.updateUserVo();
         seekView = new SeekItemView(mainPanel["seekPanel"]);
         seekView.newAddEventListener("complete",onSeekCom);
      }
      
      protected function onSeekCom(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_.type == 0)
         {
            this.newDispatchEvent("change",param1.data);
         }
         else
         {
            this.onTabbarChange(null);
         }
      }
      
      private function createText() : void
      {
         this.createTitleText(87,407,272,"单击图标可进行装备试穿",752,"center",20,16737792,true,0);
         this.createTitleText(72,510,314,"角色外观有限显示规则：衣柜>时装>装备",751,"center",16);
         this.createTitleText(690,551,222,"单击可以试穿",753,"right",16);
      }
      
      private function createTabbar() : void
      {
         // 新版第五页是登场特效，第六页是已激活。隐藏的页签也要先停止时间轴。
         tabbar = this.getMcTabBar(["btn1","btn2","btn3","btn4","btn5","btn6"]);
         tabbar.tabbarIndex = 0;
         refreshActiveTab();
      }

      public function refreshActiveTab() : void
      {
         if(!tabbar) return;
         var available:Boolean = WardRobeManager.getIns().getVosByIndex(5).length > 0;
         mainPanel.btn6.visible = available;
         if(!available && tabbar.tabbarIndex == 5)
         {
            tabbar.tabbarIndex = 0;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      private function createRole() : void
      {
         roleDisplay = new RoleDisplay();
         roleDisplay.x = 230;
         roleDisplay.y = 370;
         this.addChild(roleDisplay);
         roleDisplay.isInitWardRobe = true;
      }
      
      public function updateUserVo() : void
      {
         if(roleDisplay)
         {
            refreshActiveTab();
            EntranceBurst.clear(roleDisplay);
            roleDisplay.createRole(userVo);
            tempEquip = roleDisplay.tempEquip;
            this.updateProp();
         }
      }
      
      protected function createProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         onePageNum = 6;
         this.propMessage = this.createPropBodyMessage(106,440,onePageNum,onePageNum,1);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            switch(_loc2_)
            {
               case 0:
                  _loc1_.data = "wardRobeWeapon";
                  _loc1_.addEquipName("武器");
                  break;
               case 1:
                  _loc1_.data = "wardRobeArmor";
                  _loc1_.addEquipName("防具");
                  break;
               case 2:
                  _loc1_.data = "wardRobeHelmet";
                  _loc1_.addEquipName("头盔");
                  break;
               case 3:
                  _loc1_.data = "wardRobeWing";
                  _loc1_.addEquipName("翅膀");
                  break;
               case 4:
                  _loc1_.data = "wardRobeTitle";
                  _loc1_.addEquipName("");
                  _loc1_.getPropBg().visible = false;
                  _loc1_.x = 92;
                  _loc1_.y = -286;
                  break;
               case 5:
                  _loc1_.data = "wardRobeEntranceEffect";
                  _loc1_.addEquipName("");
                  _loc1_.getPropBg().visible = false;
                  _loc1_.x = 200;
                  _loc1_.y = -250;
            }
            _loc2_++;
         }
      }
      
      public function updateProp(param1:Object = null) : void
      {
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:PropBody = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         if(param1 == null)
         {
            _loc4_ = userVo.equipments.wardRobe;
            _loc6_ = 0;
            for(; _loc6_ < onePageNum; _loc6_++)
            {
               _loc3_ = propMessage.propBodys[_loc6_];
               _loc2_ = int(_loc4_[_loc6_]);
               if(_loc3_.prop)
               {
                  if(_loc2_ == _loc3_.prop.ID)
                  {
                     continue;
                  }
               }
               this.removeProp(_loc3_);
               if(_loc2_ > 0)
               {
                  this.addProp(_loc3_,_loc2_);
               }
            }
         }
         else
         {
            _loc2_ = int(param1.id);
            _loc5_ = int(param1.type);
            _loc6_ = 0;
            while(_loc6_ < onePageNum)
            {
               _loc3_ = propMessage.propBodys[_loc6_];
               if(_loc3_.data == param1.part)
               {
                  if(_loc5_ == -1)
                  {
                     this.removeProp(_loc3_);
                  }
                  else
                  {
                     this.addProp(_loc3_,_loc2_);
                  }
               }
               _loc6_++;
            }
         }
      }
      
      private function removeProp(param1:PropBody) : void
      {
         if(param1.prop)
         {
            param1.icon.visible = true;
            param1.removeProp();
            tempEquip[param1.data] = -1;
            if(param1.data == "wardRobeEntranceEffect") EntranceBurst.clear(roleDisplay);
            this.removePBEvent(param1);
            roleDisplay.updateEquipmentWardRobe();
            this.updateReset();
         }
      }
      
      private function addProp(param1:PropBody, param2:int) : void
      {
         var _loc4_:TitleVo = null;
         var _loc5_:Prop = null;
         var _loc3_:MovieClip = null;
         tempEquip[param1.data] = param2;
         param1.addPropByItemVo(new ItemVo(param2,0));
         param1.icon.visible = false;
         this.removePBEvent(param1);
         this.addPBEvent(param1);
         if(param1.data === "wardRobeTitle")
         {
            if(Unify.vo(param2,"WardRobe").name === "VIP")
            {
               _loc4_ = WardRobeManager.getIns().getVipTitle();
               if(_loc4_)
               {
                  param1.prop.getIcon().visible = false;
                  _loc5_ = new Prop(_loc4_.id);
                  param1.prop.addChild(_loc5_);
               }
            }
            if(WardRobeManager.getIns().inBodyWardBore(param2) == false)
            {
               _loc3_ = this.getMovieClip("equip");
               _loc3_.x = -20;
               _loc3_.y = 0;
               param1.prop.addChild(_loc3_);
            }
         }
         else if(WardRobeManager.getIns().inBodyWardBore(param2) == false)
         {
            _loc3_ = this.getMovieClip("equip");
            _loc3_.x = _loc3_.y = -5;
            param1.prop.addChild(_loc3_);
         }
         roleDisplay.updateEquipmentWardRobe();
         if(param1.data === "wardRobeEntranceEffect")
         {
            EntranceBurst.play(roleDisplay,param2);
         }
         this.updateReset();
      }
      
      public function updateTryOn(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:PropBody = null;
         var _loc2_:int = int(param1.id);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = propMessage.propBodys[_loc4_];
            if(_loc3_.data == param1.part)
            {
               this.addProp(_loc3_,_loc2_);
            }
            _loc4_++;
         }
      }
      
      private function updateReset() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            if(_loc1_.prop)
            {
               if(WardRobeManager.getIns().inBodyWardBore(_loc1_.prop.ID) == false)
               {
                  _loc2_++;
               }
            }
            _loc3_++;
         }
         if(_loc2_ > 0)
         {
            show("btnReset");
         }
         else
         {
            hide("btnReset");
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         var _loc7_:String = null;
         var _loc5_:Object = null;
         var _loc3_:Boolean = false;
         var _loc9_:WardRobeVo = null;
         var _loc8_:String = null;
         var _loc6_:String = null;
         var _loc4_:PropBody = param1.currentTarget as PropBody;
         if(_loc4_.prop)
         {
            _loc2_ = _loc4_.prop.ID;
            if(param1.type == "click")
            {
               _loc7_ = String(_loc4_.data);
               if(userVo.equipments[_loc7_] == _loc2_)
               {
                  _loc5_ = {
                     "index":ClickRoleHead.index,
                     "type":"wardrobe",
                     "part":_loc7_
                  };
                  this.newDispatchEvent("event-click",_loc5_);
               }
               this.removeProp(_loc4_);
               _loc3_ = WardRobeManager.getIns().inBodyWardBore(_loc2_);
               if(_loc3_ == false)
               {
                  _loc2_ = WardRobeManager.getIns().inBodyWardBoreByPart(_loc7_);
                  if(_loc2_ > 0)
                  {
                     this.addProp(_loc4_,_loc2_);
                  }
               }
            }
            else
            {
               _loc9_ = Unify.vo(_loc2_,"WardRobe");
               _loc8_ = _loc9_ ? _loc9_.name : "VIP";
               _loc6_ = "名称：" + _loc8_;
               TipsManager.getIns().showSimple(_loc6_ + "\n单击可卸下",_loc4_);
            }
         }
      }
      
      override public function dispose() : void
      {
         if(roleDisplay)
         {
            EntranceBurst.clear(roleDisplay);
            roleDisplay.dispose();
            roleDisplay = null;
         }
         super.dispose();
      }
   }
}

