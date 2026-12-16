package modules.wing.view
{
   import com.ywxgame.models.manager.WingManager;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class WashFeatherView extends BasicView
   {
      
      private var itemValue:ItemValue;
      
      private var itemProps:Array = [];
      
      private var curItemProp:ItemProp;
      
      private var txtName:TextField;
      
      private var itemVo:ItemVo;
      
      private var wingVo:WingVo;
      
      private var txtMoney:TextField;
      
      private var txtTicket:TextField;
      
      private var money:int;
      
      private var mcBtn:McMoreButton;
      
      private var tabbar:McTabBar;
      
      public var featherItemVo:ItemVo;
      
      public function WashFeatherView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("washPanel");
         super.render();
         txtMoney = this.createTextField(150,521,82,23);
         txtTicket = this.createTextField(670,521,82,23);
         this.mcBtn = this.createMcMoreButton("btnWash");
         this.propMessage = this.createPropBodyMessage(438,131);
         this.txtName = this.createTextField(336,72,205,28,"center",20,15553536);
         this.createItemVale();
         this.createItemProp();
         this.updateView();
         this.updateMoney();
         tabbar = this.getMcTabBar(["b1","b2","b3"]);
         Unify.hideTabberMove(tabbar,2);
         tabbar.tabbarIndex = 0;
         if(!VipModelManager.getIns().vipVo.isFeatherWash)
         {
            mainPanel["b1"].x = 364;
            mainPanel["b2"].x = 473;
            mainPanel["b3"].visible = false;
         }
         if(VipModelManager.getIns().freeFeatherResetNum == 0)
         {
            tabbar.tabbarIndex = 1;
         }
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1118);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         itemValue.updateText(tabbar.tabbarIndex);
         updateTxtMoney();
      }
      
      protected function updateTxtMoney() : void
      {
         var _loc1_:Object = null;
         if(tabbar && tabbar.tabbarIndex == 2)
         {
            _loc1_ = itemValue.itemWashData;
            this.txtMoney.text = _loc1_.name + "：" + _loc1_.bagNum;
         }
         else
         {
            this.txtMoney.text = "羽枝：" + Unify.getItemNumById(101026002);
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         if(tabbarIndex == 0)
         {
            if(VipModelManager.getIns().freeFeatherResetNum == 0)
            {
               alert(0,"免费次数已经用完");
               return;
            }
         }
         else if(tabbarIndex == 2)
         {
            if(itemValue.washConfigVo.washTicket == 0)
            {
               alert(0,"此品质不支持点券洗炼");
               return;
            }
         }
         if(itemValue.checkIsShowTips())
         {
            againSure(333).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  sendMessage();
               };
            })();
         }
         else
         {
            sendMessage();
         }
      }
      
      public function get tabbarIndex() : int
      {
         return tabbar.tabbarIndex;
      }
      
      private function sendMessage() : void
      {
         var washDa:Object;
         var send:* = function():void
         {
            updateMoney();
            newDispatchEvent("event-click");
         };
         var needCount:int = int(itemValue.money);
         if(tabbarIndex == 1)
         {
            if(Unify.checkBagItemIsEnough(101026002,needCount))
            {
               send();
            }
            else
            {
               fastBuyItem({
                  "itemId":101026002,
                  "totalNum":needCount,
                  "backFun":send,
                  "cancelFunction":updateMoney
               });
            }
         }
         else if(tabbarIndex == 2)
         {
            washDa = itemValue.itemWashData;
            if(Unify.checkBagItemIsEnough(washDa.id,needCount))
            {
               send();
            }
            else
            {
               fastBuyItem({
                  "itemId":washDa.id,
                  "backFun":send,
                  "totalNum":needCount
               });
            }
         }
         else
         {
            send();
         }
      }
      
      public function updateMoney() : void
      {
         if(this.txtMoney)
         {
            this.txtTicket.text = "点券：" + Unify.ticket;
         }
         updateTxtMoney();
      }
      
      private function createItemVale() : void
      {
         itemValue = new ItemValue(this.moduleName);
         this.addChild(itemValue);
      }
      
      private function createItemProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemProp = null;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            _loc1_ = new ItemProp(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            this.itemProps.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(this.itemProps,2,360,-1,136,86);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemProp = null;
         curItemProp = param1.currentTarget as ItemProp;
         _loc3_ = 0;
         while(_loc3_ < this.itemProps.length)
         {
            _loc2_ = this.itemProps[_loc3_];
            _loc2_.removeLightSelect();
            _loc3_++;
         }
         featherItemVo = param1.data as ItemVo;
         itemValue.setData(featherItemVo);
         propMessage.propBodys[0].addPropByItemVo(featherItemVo);
      }
      
      private function updateView() : void
      {
         var _loc6_:int = 0;
         var _loc2_:ItemProp = null;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:ItemVo = null;
         if(this.itemVo)
         {
            this.wingVo = WingManager.getIns().getWingVo(itemVo.id,itemVo.level);
            _loc6_ = 0;
            while(_loc6_ < this.itemProps.length)
            {
               _loc2_ = this.itemProps[_loc6_];
               _loc2_.close();
               _loc6_++;
            }
            _loc3_ = int(this.wingVo.hole);
            _loc1_ = -1;
            _loc6_ = 0;
            while(_loc6_ < _loc3_)
            {
               _loc2_ = this.itemProps[_loc6_];
               _loc2_.open();
               _loc4_ = 0;
               while(_loc4_ < itemVo.inlayInfo.length)
               {
                  _loc5_ = itemVo.inlayInfo[_loc4_];
                  if(_loc6_ == _loc5_.pos)
                  {
                     _loc2_.setData(_loc5_);
                     if(_loc1_ == -1)
                     {
                        _loc1_ = _loc6_;
                     }
                  }
                  _loc4_++;
               }
               _loc6_++;
            }
            this.itemProps[_loc1_].selectFirst();
         }
      }
      
      private function updateMcBtn() : void
      {
         var _loc1_:int = VipModelManager.getIns().freeFeatherResetNum;
         mcBtn.currentPage = _loc1_ > 0 ? 1 : 0;
      }
      
      public function update() : void
      {
         this.itemVo = WingManager.getIns().currWingItemVo;
         this.updateView();
         this.updateMcBtn();
         this.updateMoney();
      }
      
      public function updateFeather(param1:Object) : void
      {
         curItemProp.updateFeather(param1);
         itemValue.updateItemVo(param1);
         this.updateMoney();
         this.updateMcBtn();
         if(tabbarIndex == 0)
         {
            featherItemVo = new ItemVo();
            featherItemVo.buildFromObject(param1);
         }
      }
      
      public function get param() : Object
      {
         var _loc1_:Object = this.itemValue.param;
         _loc1_["index"] = tabbar.tabbarIndex;
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import com.ywxgame.face.IData;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.abc.AttrManager;
import modules.basic.BasicView;
import modules.basic.BasicViewWash;
import modules.utils.MaterialManager;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropColor;
import org.moon.TextManager;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class ItemValue extends BasicViewWash
{
   
   public function ItemValue(param1:String)
   {
      super(param1);
   }
   
   override protected function createTxt() : void
   {
      txtMoney = TextManager.createTextMultiline(314,462,322,50,16,0);
      this.addChild(txtMoney);
   }
}

class ItemProp extends BasicView implements IData
{
   
   protected var propBody:PropBody;
   
   protected var txtName:TextField;
   
   protected var txtValue:TextField;
   
   private var lightSelect:MovieClip;
   
   private var lightMove:MovieClip;
   
   private var currPropBody:PropBody;
   
   private var itemVo:ItemVo;
   
   private var values:Array;
   
   public function ItemProp(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = addMovieClip("washItem2");
      lightSelect = MaterialManager.getIns().getMovieClip("selectLight");
      lightSelect.gotoAndStop(2);
      lightMove = MaterialManager.getIns().getMovieClip("selectLight");
      lightMove.gotoAndStop(1);
      lightMove.mouseEnabled = false;
      this.propMessage = this.createPropBodyMessage(0,26,1);
      this.propBody = this.propMessage.propBodys[0];
      this.txtName = this.createTextField(22,1,103,23,"center",16,0,true);
      this.txtValue = TextManager.createTextMultiline(64,25,100,118,14,6233605,true,0,3);
      this.addChild(txtValue);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:String = null;
      var _loc5_:Number = NaN;
      itemVo = param1 as ItemVo;
      removePropBodyAll(propMessage);
      propBody.addPropByItemVo(itemVo);
      addPropBodyEvent(propMessage);
      this.txtName.text = itemVo.name;
      this.txtName.textColor = propBody.prop.Quality.color;
      var _loc4_:Array = [];
      var _loc2_:IIterator = AttrManager.iterator;
      _loc2_.reset();
      values = [];
      while(_loc2_.hasNext())
      {
         _loc3_ = String(_loc2_.next());
         _loc5_ = Number(itemVo[_loc3_]);
         if(_loc5_ > 0)
         {
            values.push(AttrManager.attributeToName(_loc3_) + ": " + _loc5_);
            _loc4_.push(PropColor.getColorByValue(_loc3_,_loc5_));
         }
      }
      txtValue.htmlText = TipsManager.selectColors(values,_loc4_,true);
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop)
      {
         if(param1.type == "click")
         {
            this.selectProp(_loc2_);
         }
         else if(param1.type == "mouseOver")
         {
            propMessage.addChild(lightMove);
            lightMove.x = _loc2_.x;
            lightMove.y = _loc2_.y;
            _loc2_.addEventListener("mouseOut",onOut);
         }
      }
   }
   
   protected function removeLight(param1:MovieClip) : void
   {
      if(param1.parent)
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
   
   protected function selectProp(param1:PropBody) : void
   {
      currPropBody = param1;
      this.newDispatchEvent("event-click",itemVo);
      propMessage.addChild(lightSelect);
      lightSelect.x = param1.x;
      lightSelect.y = param1.y;
   }
   
   public function removeLightSelect() : void
   {
      this.removeLight(lightSelect);
   }
   
   public function selectFirst() : void
   {
      this.selectProp(propMessage.propBodys[0]);
   }
   
   public function open() : void
   {
      propBody.removeIcon();
   }
   
   public function close() : void
   {
      propBody.removeProp();
      txtName.text = "";
      txtValue.text = "";
      propBody.addIcon(MaterialManager.getIns().getBitmap("lock"),10,10);
   }
   
   public function updateFeather(param1:Object) : void
   {
      var _loc2_:ItemVo = new ItemVo();
      _loc2_.buildFromObject(param1);
      setData(_loc2_);
   }
}
