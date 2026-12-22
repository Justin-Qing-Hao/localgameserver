package modules.backpack.view
{
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.JudgmentManager;
   import controllers.ClickRoleHead;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getQualifiedClassName;
   import localfix.LocalBagCapacityUI;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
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
      
      private var saleButton:Sprite;
      
      private var salePanel:Sprite;
      
      private var saleOptions:Array = [];
      
      private var saleQualities:Array = [];
      
      private var saleLabels:Array = ["白装","绿装","蓝装","紫装","黄装","红装","橙装","粉装","黑装","黑红装"];
      
      private var saleStatus:TextField;
      
      private var salePreviewButton:Sprite;
      
      private var saleCommitButton:Sprite;
      
      private var saleCloseButton:Sprite;
      
      private var saleToken:String = "";
      
      private var saleCount:int = 0;
      
      private var saleBusy:Boolean = false;
      
      private var saleClosed:Boolean = false;
      
      private var saleProxy:RequestProxy;
      
      private var salePlayer:Object;
      
      private var saleIndex:int = 0;
      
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
         createSaleButton();
         mainPanel["btn_ldl"].y = mainPanel["btn_szhc"].y = mainPanel["btn_yjcs"].y = mainPanel["btn_ajsz"].y;
      }
      
      private function saleText(parent:Sprite, text:String, xPos:Number, yPos:Number, widthValue:Number, heightValue:Number, size:int = 16) : TextField
      {
         var field:TextField = new TextField();
         field.defaultTextFormat = new TextFormat("Microsoft YaHei",size,6436623,true);
         field.x = xPos;
         field.y = yPos;
         field.width = widthValue;
         field.height = heightValue;
         field.selectable = false;
         field.mouseEnabled = false;
         field.multiline = true;
         field.wordWrap = true;
         field.text = text;
         parent.addChild(field);
         return field;
      }
      
      private function saleControl(parent:Sprite, label:String, xPos:Number, yPos:Number, widthValue:Number, handler:Function) : Sprite
      {
         var button:Sprite = new Sprite();
         button.x = xPos;
         button.y = yPos;
         button.graphics.lineStyle(2,11037989);
         button.graphics.beginFill(16371576);
         button.graphics.drawRoundRect(0,0,widthValue,30,8,8);
         button.graphics.endFill();
         var text:TextField = saleText(button,label,2,3,widthValue - 4,25,14);
         var format:TextFormat = text.defaultTextFormat;
         format.align = "center";
         text.defaultTextFormat = format;
         text.setTextFormat(format);
         button.buttonMode = true;
         button.mouseChildren = false;
         button.addEventListener(MouseEvent.CLICK,handler);
         parent.addChild(button);
         return button;
      }
      
      private function createSaleButton() : void
      {
         if(getQualifiedClassName(this) != "modules.backpack.view::BagView")
         {
            return;
         }
         txtSpirit.autoSize = "left";
         saleButton = saleControl(this,"批量出售",711,508,82,openSalePanel);
         saleButton.visible = !tabbar || tabbar.tabbarIndex == 0;
         updateSpirit();
      }
      
      private function openSalePanel(event:MouseEvent) : void
      {
         if(salePanel || saleBusy || saleClosed)
         {
            return;
         }
         if(parent)
         {
            parent.setChildIndex(this,parent.numChildren - 1);
         }
         salePlayer = UserModelManager.getIns().playerUserVo1;
         saleIndex = ClickRoleHead.index;
         saleQualities = [];
         saleOptions = [];
         saleToken = "";
         saleCount = 0;
         salePanel = new Sprite();
         salePanel.graphics.beginFill(0,0.35);
         salePanel.graphics.drawRect(0,0,940,590);
         salePanel.graphics.endFill();
         salePanel.graphics.lineStyle(3,1474185);
         salePanel.graphics.beginFill(16109995);
         salePanel.graphics.drawRoundRect(250,140,470,310,18,18);
         salePanel.graphics.endFill();
         saleText(salePanel,"按品质批量出售装备",277,155,400,30,22);
         saleText(salePanel,"选择品质，可出售背包所有分页的对应装备",277,193,420,25,15);
         var i:int = 0;
         while(i < saleLabels.length)
         {
            var option:Sprite = saleControl(salePanel,"□ " + saleLabels[i],277 + i % 5 * 84,228 + int(i / 5) * 40,76,onSaleQuality);
            option.name = String(i);
            saleOptions.push(option);
            i++;
         }
         saleText(salePanel,"跳过穿戴、锁定、淬炼、强化受限及不可出售装备。",277,310,420,25,14);
         saleStatus = saleText(salePanel,"请先选择品质，再点击预览。",277,342,420,42,15);
         salePreviewButton = saleControl(salePanel,"预览",277,400,115,onSalePreview);
         saleCommitButton = saleControl(salePanel,"确认出售",412,400,135,onSaleCommit);
         saleCloseButton = saleControl(salePanel,"关闭",572,400,115,onSaleClose);
         addChild(salePanel);
         updateSaleControls();
      }
      
      private function onSaleQuality(event:MouseEvent) : void
      {
         if(saleBusy)
         {
            return;
         }
         var quality:int = int(event.currentTarget.name);
         var existing:int = saleQualities.indexOf(quality);
         if(existing < 0)
         {
            saleQualities.push(quality);
         }
         else
         {
            saleQualities.splice(existing,1);
         }
         saleQualities.sort(Array.NUMERIC);
         saleToken = "";
         saleCount = 0;
         saleStatus.text = "已选 " + saleQualities.length + " 种品质，请点击预览核对。";
         updateSaleControls();
      }
      
      private function updateSaleControls() : void
      {
         var i:int = 0;
         while(i < saleOptions.length)
         {
            var option:Sprite = saleOptions[i] as Sprite;
            var field:TextField = option.getChildAt(0) as TextField;
            field.text = (saleQualities.indexOf(i) >= 0 ? "■ " : "□ ") + saleLabels[i];
            option.alpha = saleBusy ? 0.5 : 1;
            option.mouseEnabled = !saleBusy;
            i++;
         }
         if(salePreviewButton)
         {
            salePreviewButton.mouseEnabled = !saleBusy && saleQualities.length > 0;
            salePreviewButton.alpha = salePreviewButton.mouseEnabled ? 1 : 0.45;
         }
         if(saleCommitButton)
         {
            saleCommitButton.mouseEnabled = !saleBusy && saleToken.length > 0 && saleCount > 0;
            saleCommitButton.alpha = saleCommitButton.mouseEnabled ? 1 : 0.45;
         }
         if(saleCloseButton)
         {
            saleCloseButton.mouseEnabled = true;
            saleCloseButton.alpha = 1;
         }
      }
      
      private function onSalePreview(event:MouseEvent) : void
      {
         if(saleBusy || saleQualities.length == 0)
         {
            return;
         }
         saleBusy = true;
         saleToken = "";
         saleCount = 0;
         saleStatus.text = "正在核对装备与售价……";
         updateSaleControls();
         saleProxy = new RequestProxy();
         saleProxy.sendMessage("scene.itemHandler.sellObject",onSalePreviewResult,{
            "mode":"preview",
            "qualities":saleQualities.concat(),
            "index":saleIndex
         },onSaleRequestResult,onSaleRequestCancelled);
      }
      
      private function onSalePreviewResult(data:Object) : void
      {
         saleBusy = false;
         if(saleClosed || !salePanel || UserModelManager.getIns().playerUserVo1 !== salePlayer)
         {
            return;
         }
         saleCount = int(data.count);
         saleToken = data.token ? String(data.token) : "";
         saleStatus.text = saleCount > 0 ? "共 " + saleCount + " 件，预计获得 " + data.spirit + " 灵魂。\n确认后出售，其他品质装备保留。" : "没有符合条件的可出售装备。";
         updateSaleControls();
      }
      
      private function onSaleCommit(event:MouseEvent) : void
      {
         if(saleBusy || saleToken.length == 0 || saleCount <= 0)
         {
            return;
         }
         if(UserModelManager.getIns().playerUserVo1 !== salePlayer || ClickRoleHead.index != saleIndex)
         {
            saleToken = "";
            saleStatus.text = "角色已切换，请关闭后重新预览。";
            updateSaleControls();
            return;
         }
         var token:String = saleToken;
         saleToken = "";
         saleBusy = true;
         saleStatus.text = "正在出售并保存……";
         updateSaleControls();
         saleProxy = new RequestProxy();
         saleProxy.sendMessage("scene.itemHandler.sellObject",onSaleCommitResult,{
            "mode":"commit",
            "qualities":saleQualities.concat(),
            "token":token,
            "index":saleIndex
         },onSaleRequestResult,onSaleRequestCancelled);
      }
      
      private function onSaleCommitResult(data:Object) : void
      {
         saleBusy = false;
         saleToken = "";
         saleCount = 0;
         if(UserModelManager.getIns().playerUserVo1 !== salePlayer)
         {
            return;
         }
         var oldType:String = bm.type;
         bm.type = "equipment";
         if(data.sales is Array)
         {
            for each(var sold:Object in data.sales)
            {
               if(sold.type == "equipment")
               {
                  bm.removeItemByEntityId(String(sold.id),int(sold.count));
               }
            }
         }
         bm.type = oldType;
         Unify.sendNotification("CMD_GIVE_ITEM",data);
         Unify.sendNotification("CMD_SHOW_ITEM",data);
         Unify.sendNotification("UPDATE_ITEM");
         if(saleClosed || !salePanel)
         {
            return;
         }
         saleStatus.text = "已出售 " + data.count + " 件，获得 " + data.spirit + " 灵魂。\n已保存当前存档。";
         updateSaleControls();
      }
      
      private function onSaleRequestResult(data:Object) : void
      {
         if(data && int(data.code) == 200)
         {
            return;
         }
         saleBusy = false;
         saleToken = "";
         saleCount = 0;
         if(saleClosed || !salePanel)
         {
            return;
         }
         saleStatus.text = data && data.error ? String(data.error) : "出售未完成，请重新预览。";
         updateSaleControls();
      }
      
      private function onSaleRequestCancelled(data:Object = null) : void
      {
         onSaleRequestResult(data);
      }
      
      private function onSaleClose(event:MouseEvent) : void
      {
         closeSalePanel();
      }
      
      private function closeSalePanel() : void
      {
         if(salePanel && salePanel.parent)
         {
            salePanel.parent.removeChild(salePanel);
         }
         salePanel = null;
         saleOptions = [];
         saleToken = "";
         saleCount = 0;
         salePreviewButton = null;
         saleCommitButton = null;
         saleCloseButton = null;
         saleStatus = null;
      }
      
      protected function createBarNum() : void
      {
         LocalBagCapacityUI.select(this.bm,this.types,this.tabbar);
         var _loc1_:int = bm.itemMax + 25;
         _loc1_ = _loc1_ > CommonConfig.packMaxNum ? CommonConfig.packMaxNum : _loc1_;
         this.createNumPageBarNew(_loc1_,645,431);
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
         if(saleButton)
         {
            saleButton.visible = tabbar.tabbarIndex == 0;
         }
         closeSalePanel();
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
         var _loc4_:Vector.<ItemVo> = ClickRoleHead.userVo.equipments.realEquip;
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
         if(saleButton)
         {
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
         if(salePanel && salePanel.parent == this)
         {
            setChildIndex(salePanel,numChildren - 1);
         }
      }
      
      override public function dispose() : void
      {
         saleClosed = true;
         closeSalePanel();
         if(saleButton)
         {
            saleButton.removeEventListener(MouseEvent.CLICK,openSalePanel);
         }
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

