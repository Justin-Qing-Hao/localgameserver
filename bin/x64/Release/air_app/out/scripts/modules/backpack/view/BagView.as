package modules.backpack.view
{
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.JudgmentManager;
   import controllers.ClickRoleHead;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getQualifiedClassName;
   import localfix.LocalBagCapacityUI;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.OpenPackVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.MenuManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   import org.moon.sun.McTabBar;
   
   public class BagView extends BasicViewNumPage implements IUpdate
   {
      
      protected var tabbar:McTabBar;
      
      protected var clickPropBody:PropBody;
      
      protected var bm:BagModelManager = BagModelManager.getIns();
      
      protected var txtSpirit:TextField;
      
      protected var types:Array;
      
      protected var typeNames:Array;
      
      protected var hasLock:Boolean;
      
      protected var mouseOverTips:String = "";
      
      protected var openBackIndex:int = 1;
      
      protected var numberBar:McNextPrevNumBar;
      
      public function BagView()
      {
         super();
         onePageNum = 25;
         hasLock = true;
         types = ["equipment","item common","item use","fashion"];
         typeNames = ["装备背包","材料背包","消耗品背包","时装背包"];
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("bagPanel");
         super.render();
         propMessage = createPropBodyMessage(483,103,onePageNum,5,5,5);
         tabbar = getMcTabBar(["btn_0","btn_1","btn_2","btn_3"],mainPanel);
         tabbar.tabbarIndex = 0;
         txtSpirit = createTextField(539,511,147,22,"left",16,6233605,false);
         updateSpirit();
         mainPanel["btn_ldl"].y = mainPanel["btn_szhc"].y = mainPanel["btn_yjcs"].y = mainPanel["btn_ajsz"].y;
      }
      
      protected function createBarNum() : void
      {
         LocalBagCapacityUI.select(this.bm,this.types,this.tabbar);
         var _loc1_:int = bm.itemMax + 25;
         _loc1_ = _loc1_ > CommonConfig.packMaxNum ? CommonConfig.packMaxNum : _loc1_;
         this.createNumPageBarNew(_loc1_,668,428);
      }
      
      protected function createNumPageBarNew(param1:*, param2:int, param3:int) : void
      {
         if(numberBar)
         {
            numberBar.removeFromParent(true);
            numberBar.newRemoveEventListener("change",onNumberBarChange);
            numberBar = null;
         }
         numberBar = new McNextPrevNumBar();
         numberBar.newAddEventListener("change",onNumberBarChange);
         numberBar.setPageNum(8);
         numberBar.setData(Math.floor(param1 / 25));
         numberBar.createPageBar(param2,param3);
         this.addChild(numberBar);
      }
      
      protected function onNumberBarChange(param1:MoonEvent) : void
      {
         recordPage = int(param1.data) - 1;
         this.updateViewer(recordPage);
      }
      
      public function updateEquipment() : void
      {
         if(tabbar.tabbarIndex == 0)
         {
            updateViewer(recordPage);
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.hides(["btn_ajsz","btn_yjcs","btn_szhc","btn_ldl"]);
         bm.type = types[tabbar.tabbarIndex];
         createBarNum();
         if(tabbar.tabbarIndex == 0)
         {
            mainPanel["btn_yjcs"].visible = true;
         }
         else if(tabbar.tabbarIndex == 2)
         {
            mainPanel["btn_ajsz"].visible = true;
         }
         else if(tabbar.tabbarIndex == 3)
         {
            mainPanel["btn_szhc"].visible = true;
         }
         else
         {
            this.show("btn_ldl");
         }
         if(numPagebar && numPagebar.tabbarIndex != 0)
         {
            numPagebar.tabbarIndex = 0;
         }
         else
         {
            updateViewer(0);
         }
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         LocalBagCapacityUI.select(this.bm,this.types,this.tabbar);
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:ItemVo = null;
         var _loc2_:PropBody = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         removePropBodyAll(propMessage);
         _loc7_ = 0;
         while(_loc7_ < onePageNum)
         {
            _loc6_ = _loc7_ + onePageNum * param1;
            _loc5_ = bm.getItemVoIndex(_loc6_);
            _loc2_ = propMessage.propBodys[_loc7_];
            _loc2_.removeIcon();
            _loc2_.removeEventListener("mouseOver",onOpenBagHandler);
            _loc2_.removeEventListener("mouseOut",onOpenBagHandler);
            _loc2_.removeEventListener("mouseUp",onOpenBagHandler);
            if(_loc5_)
            {
               _loc2_.addPropByItemVo(_loc5_);
               checkEquip(_loc2_);
            }
            if(_loc6_ >= bm.itemMax && hasLock)
            {
               _loc2_.addIcon(MaterialManager.getIns().getBitmap("lock"),10,10);
               _loc3_ = _loc6_ + 1;
               _loc4_ = _loc3_ >= 100 ? "" + _loc3_ : "0" + _loc3_;
               _loc2_.data = this.getIndexData(_loc4_);
               _loc2_.buttonMode = true;
               _loc2_.addEventListener("mouseOver",onOpenBagHandler);
               _loc2_.addEventListener("mouseOut",onOpenBagHandler);
               _loc2_.addEventListener("mouseUp",onOpenBagHandler);
            }
            _loc7_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      protected function getIndexData(param1:String) : String
      {
         return int(tabbar.tabbarIndex + openBackIndex) + param1;
      }
      
      private function checkEquip(param1:PropBody) : void
      {
         var checkPart:*;
         var propBody:PropBody = param1;
         propBody.removeIcon();
         if(bm.type == "equipment")
         {
            checkPart = function(param1:String):void
            {
               var _loc2_:int = 0;
               if(propBody.prop.itemVo.part == param1)
               {
                  _loc2_ = propBody.prop.equipmentVo.roleConditions;
                  if(_loc2_ == 0 || _loc2_ == Unify.getRoleFrame(ClickRoleHead.userVo.charId))
                  {
                     if(JudgmentManager.getIns().hasEquipByPart(param1))
                     {
                        propBody.addIcon(MaterialManager.getIns().getBitmap("kzb_icon"),-2,-2);
                     }
                  }
               }
            };
            if(userVo.equipments.armor == null)
            {
               checkPart("armor");
            }
            if(userVo.equipments.weapon == null)
            {
               checkPart("weapon");
            }
            if(userVo.equipments.ornament == null)
            {
               checkPart("ornament");
            }
            if(userVo.equipments.helmet == null)
            {
               checkPart("helmet");
            }
         }
      }
      
      protected function removePropLight() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            if(_loc1_.prop == null)
            {
               _loc1_.getPropBg().gotoAndStop(1);
            }
            _loc2_++;
         }
      }
      
      protected function addPropLight(param1:PropBody) : void
      {
         param1.getPropBg().gotoAndStop(param1.getPropBg().totalFrames);
      }
      
      protected function get typesIndex() : String
      {
         return types[tabbar != null ? tabbar.tabbarIndex : 0];
      }
      
      protected function get namesIndex() : String
      {
         return typeNames[tabbar != null ? tabbar.tabbarIndex : 0];
      }
      
      protected function getBagType(param1:int) : String
      {
         var _loc2_:int = 1;
         if(String(param1).length == 5)
         {
            _loc2_ = 2;
         }
         return String(param1).substr(0,_loc2_);
      }
      
      protected function onOpenBagHandler(param1:MouseEvent) : void
      {
         var propBody:PropBody;
         var openId:int;
         var vo:OpenPackVo;
         var tips:String;
         var arr:Array;
         var itemName:String;
         var count:int;
         var total:int;
         var len:int;
         var totalStr:String;
         var max:String;
         var start:int;
         var i:int;
         var j:int;
         var e:MouseEvent = param1;
         if(e.type == "mouseOut")
         {
            removePropLight();
            return;
         }
         bm.type = typesIndex;
         propBody = e.currentTarget as PropBody;
         openId = int(propBody.data);
         if(ItemVoManager.getIns().hasConfigVoById(openId,"OpenPack"))
         {
            vo = ItemVoManager.getIns().getConfigVoById(openId,"OpenPack") as OpenPackVo;
            tips = ItemVoManager.getIns().getTipsContentById(212 + (e.type == "mouseOver" ? 0 : 1));
            arr = tips.split("openBag");
            itemName = ItemVoManager.getIns().getPropName(vo.consume_subType);
            count = 0;
            total = int(String(openId).substr(1));
            len = total - bm.itemMax;
            max = bm.itemMax >= 100 ? "" + bm.itemMax : "0" + bm.itemMax;
            start = int(getBagType(openId) + max) + 1;
            i = 0;
            while(i < len)
            {
               vo = ItemVoManager.getIns().getConfigVoById(start + i,"OpenPack") as OpenPackVo;
               count += vo.consume_count;
               i += 1;
            }
            if(len == 1)
            {
               totalStr = String(total);
            }
            else
            {
               totalStr = int(bm.itemMax + 1) + "-" + total;
            }
            if(e.type == "mouseOver")
            {
               tips = arr[0] + namesIndex + arr[1] + totalStr + arr[2] + count + "个" + itemName;
            }
            else
            {
               tips = arr[0] + count + "个" + itemName + arr[1] + namesIndex + arr[2] + totalStr + arr[3];
            }
            if(e.type == "mouseOver")
            {
               TipsManager.getIns().showSimple(tips,propBody);
               mouseOverTips = tips;
               removePropLight();
               if(recordPage * onePageNum < bm.itemMax)
               {
                  i = bm.itemMax;
                  while(i < total)
                  {
                     j = i - recordPage * onePageNum;
                     j = Math.abs(j);
                     addPropLight(propMessage.propBodys[j]);
                     i += 1;
                  }
               }
               else
               {
                  i = 0;
                  while(i < onePageNum)
                  {
                     j = i + recordPage * onePageNum;
                     if(j < total)
                     {
                        addPropLight(propMessage.propBodys[i]);
                     }
                     i += 1;
                  }
               }
            }
            else
            {
               TipsManager.getIns().removeTips();
               if(BagModelManager.getIns().getUseItemNumById(vo.consume_subType) >= count)
               {
                  CreateComponent.createWarnBar(tips).backFunction = (function():*
                  {
                     var backFun:Function;
                     return backFun = function():void
                     {
                        newDispatchEvent("BAG_EXTEND",{
                           "type":int(getBagType(openId)),
                           "count":len
                        });
                     };
                  })();
               }
               else
               {
                  fastBuyItem({
                     "itemId":vo.consume_subType,
                     "tips":mouseOverTips,
                     "totalNum":count,
                     "backFun":newDispatchEvent,
                     "params":["BAG_EXTEND",{
                        "type":int(getBagType(openId)),
                        "count":len
                     }]
                  });
               }
            }
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            clickPropBody = _loc2_;
            this.createMenu();
         }
      }
      
      protected function createMenu() : void
      {
         MenuManager.getIns().backpackMenu(clickPropBody,clickPropBody.prop);
         MenuManager.getIns().backFunction = menuBackFunction;
         TipsManager.getIns().removeTips();
      }
      
      protected function menuBackFunction(param1:String) : void
      {
         var _loc2_:* = null;
         var _loc3_:Prop = clickPropBody.prop;
         if(_loc3_.propType == 1015)
         {
            if(CommonConfig.levelMax == userVo.level)
            {
               CreateComponent.createAutoWarnBar("已经满级",3,171);
               return;
            }
         }
         this.newDispatchEvent("event-click",{
            "type":param1,
            "itemVo":_loc3_.itemVo
         });
      }
      
      public function checkLock(param1:Object) : void
      {
         var _loc2_:ItemVo = null;
         if(clickPropBody)
         {
            clickPropBody.prop.checkLock();
            _loc2_ = bm.getItemByEntityId(param1.entityId,false);
            _loc2_.lock = param1.lock;
            clickPropBody.removeProp();
            clickPropBody.addPropByItemVo(_loc2_);
         }
      }
      
      override protected function showTipsManager(param1:PropBody) : void
      {
         var _loc3_:ItemVo = null;
         var _loc6_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc5_:String = param1.prop.part;
         var _loc4_:Vector.<ItemVo> = _loc5_.indexOf("_1") >= 0 ? ClickRoleHead.userVo.equipments.itemVos : ClickRoleHead.userVo.equipments.realEquip;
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
         TipsManager.getIns().ShowPropTwoTips(param1.prop,param1,_loc3_);
      }
      
      protected function updateSpirit() : void
      {
         txtSpirit.text = UserModelManager.getIns().getCurretPlayerInfo().spirit + "";
         if(getQualifiedClassName(this) == "modules.backpack.view::BagView")
         {
            txtSpirit.autoSize = "left";
            txtSpirit.scaleX = 1;
            txtSpirit.setTextFormat(new TextFormat(null,txtSpirit.text.length > 13 ? 13 : 16));
            txtSpirit.scaleX = Math.min(1,143 / (txtSpirit.textWidth + 4));
         }
      }
      
      public function get textSpirit() : TextField
      {
         return txtSpirit;
      }
      
      public function updateItem() : void
      {
         updateSpirit();
         var _loc1_:int = recordPage;
         createBarNum();
         recordPage = _loc1_;
         if(numPagebar)
         {
            numPagebar.tabbarIndex = recordPage;
         }
         else
         {
            numberBar.setCurrentPaget(recordPage + 1);
         }
         updateViewer(recordPage);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = propMessage.propBodys[_loc2_];
               _loc1_.removeIcon();
               _loc1_.removeEventListener("mouseOver",onOpenBagHandler);
               _loc1_.removeEventListener("mouseOut",onOpenBagHandler);
               _loc1_.removeEventListener("mouseUp",onOpenBagHandler);
               _loc2_++;
            }
         }
         super.dispose();
      }
   }
}

