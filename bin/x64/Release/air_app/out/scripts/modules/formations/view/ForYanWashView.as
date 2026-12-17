package modules.formations.view
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.module.FormationVo;
   import models.vo.players.ItemVo;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class ForYanWashView extends ForBagView
   {
      
      protected var data:Object;
      
      public var itemValue:ItemValue;
      
      private var lightSelect:MovieClip;
      
      private var lightMove:MovieClip;
      
      private var noEquip:MovieClip;
      
      private var noWash:MovieClip;
      
      private var tabbar:McTabBar;
      
      private var txtMoney:TextField;
      
      private var txtTicket:TextField;
      
      public var flagItemVo:ItemVo;
      
      public function ForYanWashView()
      {
         super();
      }
      
      override protected function render() : void
      {
         super.render();
         iconLoad.setXY(0,0);
         this.getMc("item").addChild(iconLoad);
         this.txtName = this.createTextField(675,240,124,25,"center",18,0);
         this.txtMoney = this.createTextField(569,541,100,24,"center",15);
         this.txtTicket = this.createTextField(687,541,116,24,"center",15);
         lightSelect = MaterialManager.getIns().getMovieClip("selectLightCircle");
         lightSelect.gotoAndStop(2);
         lightMove = MaterialManager.getIns().getMovieClip("selectLightCircle");
         lightMove.gotoAndStop(1);
         lightMove.mouseEnabled = false;
         noEquip = this.getMovieClip("noEquip");
         noEquip.gotoAndStop(2);
         noWash = this.getMovieClip("noWash");
         noWash.gotoAndStop(2);
         this.createItemVale();
         this.updateMoney();
         if(data != null)
         {
            this.update(data);
         }
      }
      
      override protected function createProp() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         this.propMessage = this.createPropBodyMessage(0,0,4);
         this.createCirclePropBody(this.propMessage,597,143);
         this.createCirclePropBody(this.propMessage,825,143);
         var _loc2_:Array = ["血魄","智魄","力魄","骨魄","阴","阳"];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = this.propMessage.propBodys[_loc3_];
            _loc1_.addEquipName(_loc2_[_loc3_]);
            _loc1_.visible = _loc3_ >= 4;
            if(_loc3_ >= 4)
            {
               _loc1_.removeIcon();
               _loc1_.addIcon(getYYText(_loc2_[_loc3_]),13,13);
            }
            _loc3_++;
         }
      }
      
      override protected function addMainPanel() : void
      {
         mainPanel = addMovieClipAt("washYanPanel");
      }
      
      override protected function createBtn() : void
      {
      }
      
      override protected function createBag() : void
      {
      }
      
      override protected function createTxt() : void
      {
         this.txtName = this.createTextField(686,246,104,22);
      }
      
      private function createItemVale() : void
      {
         itemValue = new ItemValue(this.moduleName);
         this.addChild(itemValue);
         if(VipModelManager.getIns().vipVo.isFormationTicketReset == 0)
         {
            this.hide("b3");
         }
         if(VipModelManager.getIns().vipVo.formation2ResetNum == 0)
         {
            this.hide("b1");
         }
         if(getMc("b1").visible == true && getMc("b2").visible == true && getMc("b3").visible == false)
         {
            getMc("b1").x = getMc("b1").x + 60;
            getMc("b2").x = getMc("b2").x + 60;
         }
         else if(getMc("b2").visible == true && getMc("b3").visible == true && getMc("b1").visible == false)
         {
            getMc("b2").x = getMc("b2").x - 60;
            getMc("b3").x = getMc("b3").x - 60;
         }
         tabbar = this.getMcTabBar(["b1","b2","b3"]);
         Unify.hideTabberMove(tabbar,2,100);
         tabbar.tabbarIndex = freeNum > 0 ? 0 : 1;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         itemValue.updateText(tabbar.tabbarIndex);
         this.updateTxtMoney();
      }
      
      public function get tabbarIndex() : int
      {
         return tabbar.tabbarIndex;
      }
      
      override public function update(param1:Object) : void
      {
         this.data = param1;
         if(txtName)
         {
            vo = param1 as FormationVo;
            txtName.text = vo.name;
            iconLoad.load(iconLoad.getIconUrlByType("formation",vo.icon));
            updateFlag();
            this.removeLight(lightSelect);
            updateLight();
         }
      }
      
      override public function updateMoney() : void
      {
         this.updateTxtMoney();
         this.txtTicket.text = "点券  " + Unify.ticket;
      }
      
      protected function updateTxtMoney() : void
      {
         var _loc1_:Object = null;
         if(tabbar && tabbar.tabbarIndex == 2)
         {
            _loc1_ = itemValue.itemWashData;
            if(_loc1_.id != 0)
            {
               this.txtMoney.text = _loc1_.name + "  " + _loc1_.bagNum;
            }
         }
         else
         {
            this.txtMoney.text = "魄心  " + Unify.getItemNumById(101026004);
         }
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
            _loc3_ = 4;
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
               noEquip.x = 564;
               noEquip.y = 286;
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
         var _loc2_:ItemVo = param1.prop.itemVo;
         this.txtName.text = param1.prop.Name;
         itemValue.setData(_loc2_);
         flagItemVo = _loc2_;
         if(param1.prop.formationFlagVo.isWash == 0)
         {
            this.addChild(noWash);
            noWash.x = 564;
            noWash.y = 327;
         }
         else if(noWash.parent)
         {
            noWash.parent.removeChild(noWash);
         }
      }
      
      public function get freeNum() : Number
      {
         return int(VipModelManager.getIns().vipVo.formation2ResetNum - EveryDaySetting.getIns().formation2ResetNum);
      }
      
      public function updateNewItem(param1:Object) : void
      {
         var _loc2_:ItemVo = param1 as ItemVo;
         flagItemVo = _loc2_;
         itemValue.updateItemVo(_loc2_.cloneToObject());
      }
      
      public function get param() : Object
      {
         var _loc1_:Object = this.itemValue.param;
         var _loc2_:Array = [2,0,1];
         _loc1_["index"] = _loc2_[tabbar.tabbarIndex];
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.EveryDaySetting;
import com.ywxgame.utils.ColorConst;
import models.managers.VipModelManager;
import models.vo.module.FormationFlagVo;
import models.vo.module.ItemVoManager;
import modules.basic.BasicViewWash;
import modules.utils.Unify;
import org.moon.TipsManager;

class ItemValue extends BasicViewWash
{
   
   public function ItemValue(param1:String)
   {
      super(param1);
   }
   
   override protected function initialization() : void
   {
      this.color = ColorConst.string(6233605);
      this.hasFilters = false;
      super.initialization();
   }
   
   override protected function startRank() : void
   {
      Unify.displayRank(this.items,1,0,0,608,265);
   }
   
   override protected function setConfigVo(param1:int) : void
   {
      configVo = Unify.vo(itemVo.id,"FormationFlag") as FormationFlagVo;
   }
   
   override protected function createTxt() : void
   {
      txtMoney = this.createTextField(605,470,264,22,"center",16,0);
   }
   
   override public function updateText(param1:int) : void
   {
      var _loc3_:int = 0;
      this.index = param1;
      if(!configVo)
      {
         return;
      }
      var _loc2_:int = int([844,741,1169][param1]);
      var _loc4_:Array = [];
      if(param1 == 0)
      {
         _loc3_ = VipModelManager.getIns().vipVo.formation2ResetNum - EveryDaySetting.getIns().formation2ResetNum;
      }
      else if(param1 == 1)
      {
         _loc3_ = configVo.washNum * (1 + this.lock.length);
      }
      else if(param1 == 2)
      {
         if(FormationFlagVo(configVo).itemWashNumLock)
         {
            _loc3_ = int(FormationFlagVo(configVo).itemWashNumLock[this.lock.length]);
         }
      }
      money = _loc3_;
      _loc4_.push(_loc3_);
      var _loc5_:String = ItemVoManager.getIns().getTipReplaces(_loc2_,_loc4_);
      txtMoney.htmlText = TipsManager.align(_loc5_);
      this.updateAttr();
   }
}
