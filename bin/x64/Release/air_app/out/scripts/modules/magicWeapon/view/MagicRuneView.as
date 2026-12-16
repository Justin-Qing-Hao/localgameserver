package modules.magicWeapon.view
{
   import com.ywxgame.models.manager.MagicweaponManager;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponEffectVo;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.RuneVo;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class MagicRuneView extends MagicAttributeView
   {
      
      protected var bag:Bag;
      
      protected var textOpen:TextField;
      
      protected var propSkill:PropBody;
      
      protected var unOpen:MovieClip;
      
      protected var names:Array = ["天市","紫微","太微"];
      
      protected var tabbar:McTabBar;
      
      public function MagicRuneView()
      {
         super();
         setPosition(0,0);
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:MovieClip = null;
         mainPanel = addMovieClip("runePanel");
         isActivity = true;
         if(Boolean(renderComplete))
         {
            this.renderComplete();
         }
         bag = new Bag();
         bag.newAddEventListener("event-click",onClick);
         bag.newAddEventListener("BAG_EXTEND",onBagExtend);
         this.addChild(bag);
         onePageNum = 3;
         propMessage = createPropBodyMessage(0,0,onePageNum,1,0,17);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            _loc1_.data.i = _loc4_;
            _loc2_ = this.getMc("stoneBg" + _loc4_);
            _loc1_.x = _loc2_.x + 9;
            _loc1_.y = _loc2_.y + 10;
            _loc4_++;
         }
         propSkill = createPropBodyMessage().propBodys[0];
         propSkill.x = 237;
         propSkill.y = 448;
         txtSkillMain = TextManager.createTextMultiline(300,440,230,90,16,6233605);
         this.addChild(txtSkillMain);
         textOpen = this.createTextField(260,511,185,23,"center",16,15553536);
         fightPower = CreateComponent.getFightNumber(664,85,this);
         fightPower.number = 123;
         tm = new TextAttrManager(mainPanel);
         tm.magicweaponRun(591,157);
         unOpen = this.addMovieClip("unOpen");
         var _loc3_:TextField = this.createTitleText(96,33,152,"",1066);
         unOpen.addChild(_loc3_);
         unOpen.x = 197;
         unOpen.y = 434;
         unOpen.visible = false;
         this.updateView();
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
      }
      
      public function initTabbar() : void
      {
         if(tabbar)
         {
            tabbar.tabbarIndex = 0;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:SimpleButton = this.getBtn("btn_yjcs");
         if(tabbar.tabbarIndex == 0)
         {
            Unify.show(bag,_loc2_);
         }
         else
         {
            Unify.hide(bag,_loc2_);
         }
         this.newDispatchEvent("change",{
            "itemVo":currentItemVo,
            "type":tabbar.tabbarIndex
         });
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      protected function onBagExtend(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function get hole() : int
      {
         return mwVo ? mwVo.hole : 0;
      }
      
      public function updateSkill() : void
      {
         var _loc1_:int = 0;
         var _loc4_:MagicweaponEffectVo = null;
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc7_:Array = mwVo.passivitySkill;
         var _loc6_:Array = mwVo.passivitySkillOpen;
         var _loc5_:int = int(_loc7_[0]);
         if(_loc5_ > 0 && itemVo)
         {
            _loc4_ = MagicweaponManager.getIns().getPassivityEffect(itemVo);
            if(_loc4_ == null)
            {
               _loc1_ = 0;
               _loc4_ = Unify.vo(_loc5_,"MagicweaponEffect") as MagicweaponEffectVo;
            }
            else
            {
               _loc1_ = _loc4_.level;
            }
            _loc5_ = _loc4_.id;
            propSkill.addProp(new Prop(_loc5_));
            _loc2_ = _loc4_.name + "\n" + _loc4_.describe;
            if(_loc4_.describe.length > 30)
            {
               _loc2_ = TextManager.line(_loc2_,0);
               txtSkillMain.y = 438;
               txtSkillMain.htmlText = TextManager.size(_loc2_,13);
            }
            else
            {
               txtSkillMain.y = 440;
               txtSkillMain.text = _loc2_;
            }
            if(_loc1_ < _loc7_.length)
            {
               _loc3_ = _loc4_.name.split("Lv")[0] + "Lv" + (_loc1_ + 1);
               textOpen.text = Unify.tip(654,[_loc6_[_loc1_],_loc3_]);
            }
            else
            {
               textOpen.text = "";
            }
         }
         else
         {
            _loc5_ = -1;
         }
         unOpen.visible = _loc5_ < 0;
      }
      
      override protected function updateView() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         itemVo = currentItemVo;
         mwVo = ItemVoManager.getIns().getConfigVoById(moVo.id,"Magicweapon") as MagicweaponVo;
         if(propMessage && mwVo)
         {
            fightPower.number = 0;
            if(hole == 0 || itemVo == null)
            {
               this.removePropBodyAll(propMessage);
               _loc2_ = 0;
               while(_loc2_ < onePageNum)
               {
                  _loc1_ = propMessage.propBodys[_loc2_];
                  _loc1_.addIcon(MaterialManager.getIns().getBitmap("lock"),10,10);
                  _loc2_++;
               }
               this.addPropBodyEvent(propMessage);
               this.showValue(MagicweaponManager.getIns().getInlayRuneData(itemVo),tm);
            }
            else
            {
               updateInlay();
            }
            this.updateSkill();
         }
         this.newDispatchEvent("CALL_WASH_ITEMVO",currentItemVo);
      }
      
      override protected function removePropBodyAll(param1:PropMessage) : void
      {
         var _loc2_:PropBody = null;
         var _loc4_:int = 0;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            _loc2_.removeEvent();
            if(_loc2_.icon)
            {
               _loc2_.removeIcon();
            }
            this.removeArrow(_loc2_);
            _loc2_.newRemoveEventListener("click",onMousePropHandler);
            _loc2_.newRemoveEventListener("mouseOver",onMousePropHandler);
            _loc4_++;
         }
         param1.removePropAll();
      }
      
      override protected function addPropBodyEvent(param1:PropMessage) : void
      {
         var _loc2_:PropBody = null;
         var _loc4_:int = 0;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            if(_loc2_.prop || _loc2_.icon)
            {
               _loc2_.addEvent();
               _loc2_.newAddEventListener("click",onMousePropHandler);
               _loc2_.newAddEventListener("mouseOver",onMousePropHandler);
               if(!_loc2_.prop)
               {
                  _loc2_.buttonMode = false;
                  _loc2_.useHandCursor = false;
               }
            }
            _loc4_++;
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "mouseOver")
         {
            if(_loc2_.prop)
            {
               TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
            }
            else if(_loc2_.icon is Bitmap)
            {
               TipsManager.getIns().showSimpleById(653,_loc2_);
            }
         }
         else if(_loc2_.prop)
         {
            if(bag.hasEmpty)
            {
               _loc3_ = {
                  "i":_loc2_.data.i,
                  "entityId":itemVo.entityId
               };
               this.newDispatchEvent("remove",_loc3_);
            }
            else
            {
               this.alert(0,"灵符背包已满");
            }
         }
      }
      
      public function updateBag() : void
      {
         if(bag)
         {
            bag.updateItem();
         }
      }
      
      private function addArrow(param1:PropBody) : void
      {
         var _loc4_:RuneVo = null;
         var _loc2_:McButton = null;
         var _loc3_:MovieClip = null;
         if(param1.prop)
         {
            _loc4_ = Unify.vo(param1.prop.ID,"Rune");
            if(_loc4_.inheritTiket > 0)
            {
               _loc2_ = this.createMcButton(null,null,"btn_upgrade");
               _loc3_ = _loc2_.buttonmc;
               _loc2_.newRemoveEventListener("event-down",onMoonHandler);
               param1.data.arrow = _loc2_;
               _loc2_.newAddEventListener("event-up",onOpenFathion);
               _loc2_.newAddEventListener("event-over",onOpenFathion);
               _loc2_.data = param1.prop.itemVo;
               this.addChild(_loc3_);
               _loc3_.x = propMessage.x + param1.x + 36;
               _loc3_.y = propMessage.y + param1.y + 35;
            }
         }
      }
      
      private function removeArrow(param1:PropBody) : void
      {
         var _loc2_:McButton = null;
         if(param1.data.arrow)
         {
            _loc2_ = param1.data.arrow;
            _loc2_.newRemoveEventListener("event-up",onOpenFathion);
            _loc2_.newRemoveEventListener("event-over",onOpenFathion);
            _loc2_.dispose();
            param1.data.arrow = null;
         }
      }
      
      protected function onOpenFathion(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(param1.type == "event-up")
         {
            Unify.sendNotification("OPEN_INHERIT_RUNE",_loc2_.data);
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "event-over")
         {
            TipsManager.getIns().showSimple(TipsManager.common("点击打开灵符继承"),_loc2_.buttonmc);
         }
      }
      
      public function updateInlay() : void
      {
         var _loc1_:PropBody = null;
         var _loc5_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc4_:int = 0;
         this.removePropBodyAll(propMessage);
         var _loc3_:int = 0;
         if(itemVo)
         {
            _loc5_ = 0;
            while(_loc5_ < itemVo.inlayInfo.length)
            {
               _loc2_ = itemVo.inlayInfo[_loc5_];
               _loc4_ = int(_loc2_.part);
               _loc1_ = propMessage.propBodys[_loc4_];
               _loc1_.addPropByItemVo(_loc2_);
               this.addArrow(_loc1_);
               _loc3_ += getFightPower(_loc2_);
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
         this.showValue(MagicweaponManager.getIns().getInlayRuneData(itemVo),tm);
         fightPower.number = _loc3_;
         this.addPropBodyEvent(propMessage);
      }
      
      protected function showValue(param1:Object, param2:TextAttrManager) : void
      {
         var _loc4_:Object = param2.cloneToObject();
         for(var _loc3_:String in _loc4_)
         {
            if(_loc3_ !== "name" && _loc4_[_loc3_] is TextField)
            {
               if(param1.hasOwnProperty(_loc3_))
               {
                  _loc4_[_loc3_].text = param1[_loc3_]["num"];
               }
               else
               {
                  _loc4_[_loc3_].text = 0;
               }
            }
         }
      }
   }
}

import models.configs.CommonConfig;
import models.vo.players.ItemVo;
import modules.magicWeapon.view.MagicRuneView;
import modules.utils.MenuManager;
import modules.utils.NumPageArrow;
import modules.utils.Unify;
import modules.utils.prop.Prop;
import modules.utils.prop.PropBody;
import modules.wing.view.WingFeatherView;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class Bag extends WingFeatherView
{
   
   protected var numPageArrow:NumPageArrow;
   
   public var father:MagicRuneView;
   
   public function Bag()
   {
      super();
   }
   
   override protected function render() : void
   {
      types = ["rune"];
      typeNames = ["灵符背包"];
      this.onePageNum = 12;
      this.propMessage = this.createPropBodyMessage(560,280,onePageNum,4,5,2);
      this.createBarNum();
      father = this.parent as MagicRuneView;
   }
   
   override protected function createBarNum() : void
   {
      bm.type = types[0];
      var _loc1_:int = bm.itemMax + CommonConfig.runePackageNum;
      _loc1_ = _loc1_ > CommonConfig.runeMaxNum ? CommonConfig.runeMaxNum : _loc1_;
      numPageArrow = new NumPageArrow();
      numPageArrow.createMcNumberBar(540,480);
      numPageArrow.totalPage = Math.ceil(_loc1_ / onePageNum);
      numPageArrow.newAddEventListener("change",onChange);
      numPageArrow.hideStartEndBtn();
      this.addChild(numPageArrow);
      updateItem();
   }
   
   protected function onChange(param1:MoonEvent) : void
   {
      recordPage = int(param1.data);
      updateItem();
   }
   
   override protected function getIndexData(param1:String) : String
   {
      return 8 + param1;
   }
   
   override public function updateItem() : void
   {
      bm.type = types[0];
      updateViewer(recordPage);
   }
   
   override protected function menuBackFunction(param1:String) : void
   {
      var target:PropBody;
      var data:Object;
      var str:String = param1;
      var prop:Prop = clickPropBody.prop;
      if(int(str) == 22 || int(str) == 23)
      {
         target = clickPropBody;
         Unify.lock({
            "entityId":prop.itemVo.entityId,
            "type":prop.itemVo.type
         },function(param1:Object):void
         {
            var _loc2_:Object = param1.equip;
            var _loc3_:ItemVo = bm.runes.getItemByEntityId(_loc2_.entityId,false);
            _loc3_.lock = _loc2_.lock;
            target.removeProp();
            target.addPropByItemVo(_loc3_);
         });
         return;
      }
      this.newDispatchEvent("event-click",{
         "type":str,
         "itemVo":prop.itemVo,
         "i":prop.runeVo.part
      });
   }
   
   override protected function createMenu() : void
   {
      MenuManager.getIns().backpackMenu(clickPropBody,clickPropBody.prop,"backpack");
      MenuManager.getIns().backFunction = menuBackFunction;
      TipsManager.getIns().removeTips();
   }
   
   override protected function showTipsManager(param1:PropBody) : void
   {
      var _loc4_:Array = null;
      var _loc3_:ItemVo = null;
      var _loc6_:int = 0;
      var _loc2_:ItemVo = null;
      var _loc5_:String = param1.prop.part;
      if(father.getItemVo())
      {
         _loc4_ = father.getItemVo().inlayInfo;
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc6_];
            if(_loc2_.part == _loc5_)
            {
               _loc3_ = _loc2_;
               break;
            }
            _loc6_++;
         }
      }
      TipsManager.getIns().ShowPropTwoTips(param1.prop,param1,_loc3_);
   }
   
   public function get hasEmpty() : Boolean
   {
      return bm.hasEmptyNum > 0;
   }
}
