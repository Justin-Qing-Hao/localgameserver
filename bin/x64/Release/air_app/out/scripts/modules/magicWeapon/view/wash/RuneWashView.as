package modules.magicWeapon.view.wash
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.module.RuneVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class RuneWashView extends BasicView
   {
      
      public var itemValue:ItemValue;
      
      private var lightSelect:MovieClip;
      
      private var lightMove:MovieClip;
      
      private var noEquip:MovieClip;
      
      private var tabbar:McTabBar;
      
      private var txtName:TextField;
      
      private var txtMoney:TextField;
      
      private var txtTicket:TextField;
      
      private var txtTip:TextField;
      
      protected var names:Array = ["天市","紫微","太微"];
      
      private var vo:RuneVo;
      
      private var onePageNum:int = 3;
      
      private var magicItemVo:ItemVo;
      
      public var itemVo:ItemVo;
      
      public function RuneWashView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("washPanel");
         super.render();
         this.txtName = this.createTextField(650,281,70,25,"center",16,0);
         this.txtMoney = this.createTextField(558,494,88,20,"left",16);
         this.txtTicket = this.createTextField(699,494,88,20,"left",16);
         this.txtTip = this.createTextField(555,422,265,23,"center",15,0);
         this.createItemVale();
         this.createProp();
         lightSelect = MaterialManager.getIns().getMovieClip("selectLight");
         lightSelect.gotoAndStop(2);
         lightMove = MaterialManager.getIns().getMovieClip("selectLight");
         lightMove.gotoAndStop(1);
         lightMove.mouseEnabled = false;
         noEquip = this.getMovieClip("noEquip");
         this.updateMoney();
         if(magicItemVo)
         {
            this.updateInlay();
         }
      }
      
      private function createProp() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:MovieClip = null;
         propMessage = createPropBodyMessage(0,0,onePageNum,1,0,17);
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            _loc1_.data = _loc3_;
            _loc2_ = this.getMc("stoneBg" + _loc3_);
            _loc1_.x = _loc2_.x + 9;
            _loc1_.y = _loc2_.y + 10;
            _loc3_++;
         }
      }
      
      private function createItemVale() : void
      {
         itemValue = new ItemValue();
         this.addChild(itemValue);
         var _loc2_:int = 0;
         if(VipModelManager.getIns().vipVo.isRuneTicketReset == 0)
         {
            this.hide("b2");
            _loc2_++;
         }
         if(VipModelManager.getIns().vipVo.runeResetNum == 0)
         {
            this.hide("b3");
            _loc2_++;
         }
         if(_loc2_ == 1)
         {
            this.getMc("b1").x = 599;
            this.getMc("b2").x = 686;
         }
         tabbar = this.getMcTabBar(["b1","b2","b3"]);
         Unify.hideTabberMove(tabbar,1);
         var _loc1_:int = VipModelManager.getIns().vipVo.runeResetNum - EveryDaySetting.getIns().runeResetNum;
         if(_loc1_ > 0)
         {
            tabbar.tabbarIndex = 2;
         }
         else
         {
            tabbar.tabbarIndex = 0;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         updateTip();
      }
      
      protected function updateTxtMoney() : void
      {
         var _loc1_:Object = null;
         if(tabbar && tabbar.tabbarIndex == 1)
         {
            _loc1_ = itemValue.itemWashData;
            this.txtMoney.text = _loc1_.name + "  " + _loc1_.bagNum;
         }
         else
         {
            this.txtMoney.text = "符魂  " + Unify.getItemNumById(101026006);
         }
      }
      
      private function updateTip() : void
      {
         var _loc4_:Object = null;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:String = null;
         if(itemValue.vo)
         {
            _loc4_ = itemValue.itemWashData;
            _loc3_ = int(tabbar.tabbarIndex == 0 ? itemValue.money : _loc4_.num);
            _loc1_ = 789 + tabbar.tabbarIndex;
            if(tabbarIndex == 2)
            {
               _loc1_ = 944;
               _loc3_ = VipModelManager.getIns().vipVo.runeResetNum - EveryDaySetting.getIns().runeResetNum;
            }
            _loc2_ = Unify.tip(_loc1_,_loc3_);
            txtTip.text = _loc2_;
            updateTxtMoney();
         }
      }
      
      public function get tabbarIndex() : int
      {
         return tabbar.tabbarIndex;
      }
      
      public function updateInlay() : void
      {
         var _loc1_:PropBody = null;
         var _loc5_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc4_:int = 0;
         this.removePropBodyAll(propMessage);
         var _loc3_:int = 0;
         if(magicItemVo)
         {
            _loc5_ = 0;
            while(_loc5_ < magicItemVo.inlayInfo.length)
            {
               _loc2_ = magicItemVo.inlayInfo[_loc5_];
               _loc4_ = int(_loc2_.part);
               _loc1_ = propMessage.propBodys[_loc4_];
               _loc1_.addPropByItemVo(_loc2_);
               _loc5_++;
            }
            _loc5_ = 0;
            while(_loc5_ < onePageNum)
            {
               _loc1_ = propMessage.propBodys[_loc5_];
               if(_loc1_.prop == null)
               {
                  _loc1_.addEquipName(names[_loc5_]);
               }
               _loc5_++;
            }
         }
         this.addPropBodyEvent(propMessage);
      }
      
      public function update(param1:Object) : void
      {
         if(txtName)
         {
            vo = param1 as RuneVo;
            txtName.text = vo.name;
            this.removeLight(lightSelect);
            updateLight();
         }
      }
      
      public function updateMoney() : void
      {
         this.txtTicket.text = "点券  " + Unify.ticket;
         this.updateTip();
         updateTxtMoney();
      }
      
      public function updateLight() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         updateMoney();
         if(lightSelect)
         {
            this.removeLight(lightSelect);
            _loc2_ = int(propMessage.propBodys.length);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc1_ = propMessage.propBodys[_loc3_];
               if(_loc1_.prop)
               {
                  selectFla(_loc1_);
                  break;
               }
               _loc3_++;
            }
            if(lightSelect.parent == null)
            {
               this.addChild(noEquip);
               noEquip.x = 552;
               noEquip.y = 274;
            }
            else if(noEquip.parent)
            {
               noEquip.parent.removeChild(noEquip);
            }
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            showTipsManager(_loc2_);
            this.addLight(lightMove,_loc2_);
            _loc2_.addEventListener("mouseOut",onOut);
         }
         else
         {
            selectFla(_loc2_);
         }
      }
      
      protected function addLight(param1:MovieClip, param2:PropBody) : void
      {
         propMessage.addChild(param1);
         param1.x = param2.x;
         param1.y = param2.y;
      }
      
      protected function removeLight(param1:MovieClip) : void
      {
         if(param1 && param1.parent)
         {
            param1.parent.removeChild(param1);
         }
      }
      
      private function onOut(param1:MouseEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         _loc2_.removeEventListener("mouseOut",onOut);
         this.removeLight(lightMove);
      }
      
      protected function selectFla(param1:PropBody) : void
      {
         this.addLight(lightSelect,param1);
         itemVo = param1.prop.itemVo;
         this.txtName.text = param1.prop.Name;
         itemValue.setData(itemVo);
         this.updateTip();
      }
      
      public function updateItemVo(param1:Object) : void
      {
         magicItemVo = param1 as ItemVo;
         if(propMessage)
         {
            this.updateInlay();
            this.updateLight();
         }
      }
      
      public function updateNewItem(param1:Object) : void
      {
         itemVo.buildFromObject(param1);
         itemValue.setData(itemVo);
      }
      
      public function get param() : Object
      {
         var _loc1_:Object = {};
         _loc1_["entityId"] = itemVo.entityId;
         _loc1_["type"] = tabbar.tabbarIndex;
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.text.TextField;
import models.vo.module.RuneVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.AttributeValue;
import modules.utils.Unify;

class ItemValue extends BasicView
{
   
   private var txtTop:TextField;
   
   private var txt1:TextField;
   
   private var txt2:TextField;
   
   public var vo:RuneVo;
   
   public function ItemValue()
   {
      super();
      txtTop = this.createTextField(608,312,162,20,"center",14,16711680);
      txt1 = this.createTextField(608,340,162,20,"center",14);
      txt2 = this.createTextField(608,367,162,20,"center",14);
   }
   
   public function setData(param1:ItemVo) : void
   {
      var _loc5_:int = 0;
      vo = Unify.vo(param1.id);
      var _loc6_:Object = AttributeValue.getFeatherVoConfigValues(vo);
      var _loc4_:Object = _loc6_[0];
      var _loc3_:String = Unify.tip(652,_loc4_.num);
      txtTop.text = _loc3_;
      _loc6_ = AttributeValue.getNameValues(param1);
      var _loc2_:Array = [txt1,txt2];
      _loc5_ = 0;
      while(_loc5_ < _loc6_.length)
      {
         if(_loc5_ < _loc2_.length)
         {
            _loc4_ = _loc6_[_loc5_];
            _loc2_[_loc5_].text = _loc4_.name + _loc4_.sign + _loc4_.num;
         }
         _loc5_++;
      }
   }
   
   public function get money() : Number
   {
      return Number(vo.consume_count);
   }
   
   public function get ticket() : Number
   {
      return Number(vo.ticket);
   }
   
   public function get itemWashData() : Object
   {
      return Unify.getWashItem(vo.itemWash);
   }
}
