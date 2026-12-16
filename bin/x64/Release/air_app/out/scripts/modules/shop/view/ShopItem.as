package modules.shop.view
{
   import com.ywxgame.face.IData;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.JudgmentManager;
   import com.ywxgame.models.manager.MCardManager;
   import com.ywxgame.models.manager.ShopMallManager;
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.ShopVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.mall.utils.MallConst;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McNumberBar;
   
   public class ShopItem extends BasicView implements IData
   {
      
      public static const BUY:String = "buy";
      
      public var vo:ShopVo;
      
      public var data:Object;
      
      protected var shopLabel:MovieClip;
      
      protected var propBody:PropBody;
      
      protected var numLimit:int;
      
      protected var txtName:TextField;
      
      protected var txtPrice:TextField;
      
      protected var txtOldPrice:TextField;
      
      protected var txtOpenItem:TextField;
      
      protected var txtTimeItem:TextField;
      
      protected var txtLimitCount:TextField;
      
      protected var txtLabel:TextField;
      
      protected var bgOpenItem:MovieClip;
      
      protected var bgTimeItem:MovieClip;
      
      protected var line:MovieClip;
      
      protected var mcBtn:McMoreButton;
      
      protected var shopType:int;
      
      protected var mcNumberBar:McNumberBar;
      
      public function ShopItem(param1:String, param2:int = -1)
      {
         this.moduleName = param1;
         this.shopType = param2;
         super();
      }
      
      protected function setPosByShopType() : void
      {
         if(shopType == 3)
         {
            propMessage.x = 26;
            propMessage.y = 27;
            txtName = createTextField(96,15,155,26,"left",18,0);
            txtPrice = createTextField(96,41,155,26,"left",16,6233605);
         }
         else if(shopType == 8)
         {
            propMessage.x = 67;
            propMessage.y = 14;
            mcBtn.x = 53;
            mcBtn.y = 136;
            txtName = createTextField(20,79,155,26,"center",18,0);
            txtPrice = createTextField(20,108,155,26,"center",16,6233605);
            this.createMcNumberBar();
         }
         else
         {
            txtName = createTextField(78,6,155,26,"left",18,0);
            txtPrice = createTextField(78,30,155,26,"left",16,6233605);
            this.createMcNumberBar();
         }
      }
      
      override protected function initialization() : void
      {
         tipType = "mall";
         mainPanel = getMovieClip("shopItem");
         this.addChild(mainPanel);
         shopLabel = MaterialManager.getIns().getMovieClip("shopLabel");
         mainPanel.addChild(shopLabel);
         line = mainPanel["line"];
         bgOpenItem = mainPanel["openItem"];
         bgTimeItem = mainPanel["timeItem"];
         bgOpenItem.y = bgTimeItem.y;
         txtOpenItem = createTextField(0,2,215,23,"center",16,6233605);
         bgOpenItem.addChild(txtOpenItem);
         txtTimeItem = createTextField(0,2,150,23,"left",16,15553536);
         this.addChild(txtTimeItem);
         txtTimeItem.x = bgTimeItem.x + 10;
         txtTimeItem.y = bgTimeItem.y + 4;
         mcBtn = createMcMoreButton("btnBuy",null,null,true);
         propMessage = createPropBodyMessage(13,9,1);
         mainPanel.addChildAt(propMessage,1);
         propBody = propMessage.propBodys[0];
         this.setPosByShopType();
         txtOldPrice = createTextField(184,30,60,26,"center",16,6233605);
         txtLimitCount = this.createTextField(1,30,19,18,"center",13,16777215);
         mainPanel.addChild(txtLimitCount);
         txtLabel = this.createTextField(5,2,13,20,"center",14,16777215);
         mainPanel.addChild(txtLabel);
         Unify.hide(bgOpenItem,bgTimeItem);
         initNext();
      }
      
      protected function initNext() : void
      {
      }
      
      protected function createMcNumberBar() : void
      {
         var txt:TextField;
         var numMc:MovieClip;
         var createMcButton:*;
         if(mainPanel["numMc"])
         {
            createMcButton = function(param1:String, param2:MovieClip):McButton
            {
               var _loc3_:McButton = new McButton();
               _loc3_.buttonmc = param2[param1];
               return _loc3_;
            };
            mcNumberBar = new McNumberBar();
            txt = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
            numMc = mainPanel["numMc"];
            numMc.addChild(txt);
            txt.text = "1";
            mcNumberBar.addMcItem(createMcButton("btn_remove",numMc),"remove");
            mcNumberBar.addMcItem(createMcButton("btn_add",numMc),"add");
            mcNumberBar.addTextItem(txt);
            mcNumberBar.setLongDown();
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var id:int;
         var name1:String;
         var num1:int;
         var name2:String;
         var num2:int;
         var e:MoonEvent = param1;
         var sendMessage:* = function():void
         {
            if(vo.type == 3)
            {
               newDispatchEvent("event-click",{
                  "shopId":vo.id,
                  "count":count
               });
            }
            else if(ConsumeManager.getIns().checkNodeEnough(vo))
            {
               newDispatchEvent("event-click",{
                  "shopId":vo.id,
                  "count":count
               });
            }
            else
            {
               tips = "";
               if(vo.consume_type == "coin")
               {
                  tips = Unify.getMoneyName(vo.consume_subType,false) + "不足";
               }
               else if(vo.consume_type == "item")
               {
                  tips = "道具不足";
               }
               alert(0,tips);
            }
         };
         var count:int = 1;
         var tips:String = "";
         if(mcNumberBar)
         {
            count = mcNumberBar.currentPage;
         }
         if(ShopMallManager.getIns().isLimit(vo))
         {
            if(numLimit == 0)
            {
               CreateComponent.createAutoWarnBar("",3,146);
               return;
            }
         }
         if(vo.typeIdCount && vo.typeIdCount != "-1")
         {
            if(JudgmentManager.getIns().checkShopNoBuyByTypeIdCount(vo))
            {
               tips = ItemVoManager.getIns().getTipIdAndReplaces(386,"num",[vo.name,vo.typeIdCount.split(";")[2]]);
               alert(0,tips);
               return;
            }
         }
         if(vo.isSecondSure)
         {
            id = int(vo.consume_subType);
            name1 = ItemVoManager.getIns().getPropName(id);
            if(vo.consume_subType == "unionMoney")
            {
               name1 = "人贡献";
            }
            num1 = Number(vo.consume_count) * count;
            name2 = vo.name;
            num2 = count;
            this.againSure(0,Unify.tip(1091,[num1,name1,num2,name2])).backFunction = sendMessage;
         }
         else
         {
            sendMessage();
         }
      }
      
      public function setData(param1:Object) : void
      {
         if(mcNumberBar)
         {
            mcNumberBar.reset();
         }
         vo = ShopVo(param1);
         var _loc3_:int = vo.label == 0 ? 10 : vo.label;
         shopLabel.gotoAndStop(_loc3_);
         shopLabel.visible = vo.label != 0;
         txtLabel.text = "";
         if(vo.discount > 0)
         {
            txtLabel.text = "" + vo.discount;
         }
         if(vo.originalPrice > 0)
         {
            if(line)
            {
               Unify.show(txtOldPrice,line);
            }
            txtOldPrice.text = "" + vo.originalPrice;
         }
         else if(line)
         {
            Unify.hide(txtOldPrice,line);
         }
         txtName.text = vo.name;
         removePropBodyAll(propMessage);
         switch(vo.consume_type)
         {
            case "coin":
               setMoney();
               break;
            case "item":
               setItem();
         }
         var _loc4_:ItemVo = new ItemVo();
         var _loc2_:int = int(vo.sell_subType);
         _loc4_.setItemIdNum(_loc2_,0);
         checkIsFasion(vo.sell_type,_loc4_);
         propBody.addPropByItemVo(_loc4_);
         if(vo.consume_subType == "ticket")
         {
            MallConst.moduleName = "mall";
            propBody.prop.data.YB = vo.consume_count;
         }
         addPropBodyEvent(propMessage);
         checkShopLimit();
         checkShopTime();
      }
      
      protected function checkIsFasion(param1:String, param2:ItemVo) : void
      {
         var _loc5_:FashionVo = null;
         var _loc4_:Object = null;
         if(param1 == "fashion")
         {
            _loc5_ = ItemVoManager.getIns().getConfigVoById(param2.id,"Fashion") as FashionVo;
            _loc4_ = _loc5_.cloneToObject();
            param2.exp = _loc5_.fashionExp;
            for(var _loc3_:String in _loc4_)
            {
               if(param2.hasOwnProperty(_loc3_))
               {
                  if(int(_loc4_[_loc3_]) > 0)
                  {
                     param2[_loc3_] = _loc4_[_loc3_];
                  }
               }
            }
         }
      }
      
      protected function setMoney() : void
      {
         txtPrice.text = Unify.getMoneyName(vo.consume_subType) + vo.consume_count;
         mcBtn.currentPage = 1;
      }
      
      protected function setItem() : void
      {
         var _loc1_:int = int(vo.consume_subType);
         txtPrice.text = "兑换：" + ItemVoManager.getIns().getPropName(_loc1_) + "x" + vo.consume_count;
         txtPrice.scaleX = txtPrice.scaleY = 1;
         if(txtPrice.text.length >= 12)
         {
            txtPrice.scaleX = txtPrice.scaleY = 0.95;
         }
      }
      
      protected function checkShopTime() : void
      {
         var _loc1_:int = 0;
         var _loc2_:String = null;
         txtTimeItem.text = "";
         mcBtn.buttonmc.visible = true;
         if(vo.shelfTime == "-1")
         {
            Unify.hide(bgTimeItem);
         }
         else
         {
            Unify.show(bgTimeItem);
            txtTimeItem.text = DateModelManager.getIns().getTimeString(vo.underTime) + " 后下架";
         }
         if(vo.type == 13)
         {
            if(vo.showUnionLevel > UnionManager.getIns().unionLevel)
            {
               Unify.show(bgTimeItem);
               txtTimeItem.text = vo.showUnionLevel + "级联盟开放";
               mcBtn.buttonmc.visible = false;
            }
         }
         else if(vo.type == 25)
         {
            _loc1_ = vo.isOpenMonsterCardId;
            if(_loc1_ > 0 && MCardManager.getIns().getBossLevel(_loc1_) == 0)
            {
               mcBtn.buttonmc.visible = false;
               _loc2_ = MCardManager.getIns().getMonsterCardLevelVo(_loc1_).name;
               txtTimeItem.text = Unify.tip(625,_loc2_);
            }
         }
      }
      
      public function getNumLimit() : Number
      {
         return numLimit;
      }
      
      public function checkShopLimit() : void
      {
         if(ShopMallManager.getIns().isLimit(vo))
         {
            numLimit = ShopMallManager.getIns().getLimitCount(vo);
            txtLimitCount.text = "" + numLimit;
         }
         else
         {
            txtLimitCount.text = "";
         }
         var _loc1_:String = ShopMallManager.getIns().isCanBuy(vo,false);
         if(_loc1_ == "noBuy")
         {
            shopLabel.visible = true;
            shopLabel.gotoAndStop(10);
            if(txtLabel)
            {
               txtLabel.text = "";
            }
            if(txtLimitCount)
            {
               txtLimitCount.text = "";
            }
         }
      }
      
      override public function dispose() : void
      {
         if(mcBtn)
         {
            mcBtn.removeEvent();
            mcBtn = null;
         }
         vo = null;
         data = null;
      }
   }
}

