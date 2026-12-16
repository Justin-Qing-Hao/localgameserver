package modules.redPacket.view
{
   import com.ywxgame.models.manager.RedPacketManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class KaiHuLuView extends BasicView
   {
      
      private var tabbar:McTabBar;
      
      private var txtTip:TextField;
      
      private var txtNum:TextField;
      
      private var tipView:RedPacHelpView;
      
      private var shopView:ShopView;
      
      public function KaiHuLuView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("kaiHuLuPanel");
         super.render();
         this.createTitleText(295,118,380,"",1149,"center",20,10805590,true,26112);
         this.createTitleText(270,529,380,"",1152,"center",18,15265664,true,26112);
         txtTip = this.createTitleText(295,282,380,"",1150,"center",18,16777215,true,26112);
         txtNum = this.createTitleText(295,470,380,"",1153,"center",18,16771584,true,26112);
         shopView = new ShopView(getMc("shopView"));
         shopView.newAddEventListener("event-click",onShop);
         this.addChild(shopView);
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         this.tipView = new RedPacHelpView();
         this.getBtn("btn_help").addEventListener("mouseOver",onOver);
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         tipView.setTips(1155 + tabbar.tabbarIndex);
         TipsManager.getIns().showSimpleCustom(tipView,DisplayObject(param1.target));
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 1;
         while(_loc2_ <= 5)
         {
            mainPanel.main["m" + _loc2_].gotoAndStop(tabbar.tabbarIndex + 1);
            _loc2_++;
         }
         txtTip.text = Unify.tip(1150 + tabbar.tabbarIndex);
         this.hides(["btnFree","btnOne","btnMore"]);
         if(tabbar.tabbarIndex == 0)
         {
            this.shows(["btnFree"]);
         }
         else
         {
            this.shows(["btnOne","btnMore"]);
         }
         shopView.visible = tabbar.tabbarIndex == 0;
         update();
      }
      
      private function onShop(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function play() : void
      {
         mainPanel.main.gotoAndPlay(2);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         if(tabbar.tabbarIndex == 0)
         {
            _loc2_ = RedPacketManager.getIns().minNum;
         }
         else
         {
            _loc2_ = RedPacketManager.getIns().maxNum;
         }
         var _loc1_:String = Unify.tip(1153 + tabbar.tabbarIndex,_loc2_);
         txtNum.htmlText = TextManager.align(_loc1_);
         shopView.update();
         checkPoint();
      }
      
      private function checkPoint() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc2_ = tabbar.buttonmcs[_loc3_];
            _loc1_ = 0;
            if(_loc2_.red)
            {
               _loc2_.removeChild(_loc2_.red);
               _loc2_.red = null;
            }
            if(_loc3_ == 0)
            {
               _loc1_ = RedPacketManager.getIns().minNum;
               if(_loc1_ == 0 && shopView.isRedPoint > 0)
               {
                  _loc1_ = 1;
               }
            }
            else
            {
               _loc1_ = RedPacketManager.getIns().maxNum;
            }
            if(_loc1_ > 0)
            {
               _loc2_.red = Unify.redSprite;
               _loc2_.red.x = 20;
               _loc2_.addChild(_loc2_.red);
            }
            _loc3_++;
         }
      }
      
      public function get hasNum1() : Boolean
      {
         if(RedPacketManager.getIns().minNum < 1)
         {
            this.alert(0,"次数不足");
            return false;
         }
         return true;
      }
      
      public function get hasNum2() : Boolean
      {
         if(RedPacketManager.getIns().maxNum < 1)
         {
            this.alert(0,"次数不足");
            return false;
         }
         return true;
      }
      
      override public function dispose() : void
      {
         if(tabbar)
         {
            this.getBtn("btn_help").removeEventListener("mouseOver",onOver);
            tabbar.dispose();
            tabbar = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.ConsumeManager;
import com.ywxgame.models.manager.RedPacketManager;
import com.ywxgame.models.manager.ShopMallManager;
import com.ywxgame.models.vo.ConsumeVo;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ShopVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;

class ShopView extends BasicView
{
   
   protected var targetProp:PropBody;
   
   protected var allNum:int = 5;
   
   protected var counts:Array;
   
   protected var txtNum:TextField;
   
   protected var svo:ShopVo;
   
   public var isRedPoint:Boolean;
   
   public function ShopView(param1:MovieClip)
   {
      var _loc4_:int = 0;
      var _loc2_:PropBody = null;
      super();
      this.mainPanel = param1;
      this.addChild(this.mainPanel);
      propMessage = this.createPropBodyMessage(287,320,allNum,allNum,8);
      targetProp = propMessage.array[allNum - 1];
      targetProp.x = 324;
      txtNum = this.createTextField(613,381,55,21,"center",14,0);
      svo = Unify.vo(RedPacketManager.getIns().helpVo.shopId,"Shop");
      var _loc3_:Array = svo.consume_subType.split(",");
      counts = svo.consume_count.split(",");
      _loc3_.push(svo.sell_subType);
      _loc4_ = 0;
      while(_loc4_ < allNum)
      {
         _loc2_ = propMessage.propBodys[_loc4_];
         _loc2_.addPropByItemVo(new ItemVo(_loc3_[_loc4_],1));
         _loc4_++;
      }
      this.addPropBodyEvent(propMessage);
      this.addBtnEventByName("btn");
      update();
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:Object = {
         "shopId":svo.id,
         "count":1
      };
      this.newDispatchEvent("event-click",_loc2_);
   }
   
   public function update() : void
   {
      var _loc7_:int = 0;
      var _loc4_:PropBody = null;
      var _loc1_:Number = NaN;
      var _loc6_:ConsumeVo = null;
      var _loc5_:int = 0;
      var _loc2_:int = allNum - 1;
      _loc7_ = 0;
      while(_loc7_ < _loc2_)
      {
         _loc4_ = propMessage.propBodys[_loc7_];
         _loc1_ = _loc4_.prop.ID;
         _loc6_ = ConsumeManager.getIns().getConsumeVoById(_loc1_,counts[_loc7_]);
         _loc4_.addFenShu(_loc6_.numFormat,_loc6_.colorItem);
         if(_loc6_.hasItem)
         {
            _loc5_++;
         }
         _loc7_++;
      }
      var _loc3_:int = ShopMallManager.getIns().getShopLimitNumById(svo.id);
      _loc3_ = svo.purchaseMaxNum - _loc3_;
      txtNum.text = "剩余：" + _loc3_;
      if(_loc3_ > 0)
      {
         this.buttonIsGray(getBtn("btn"),_loc5_ != _loc2_);
         isRedPoint = _loc5_ == _loc2_;
      }
      else
      {
         this.buttonIsGray(getBtn("btn"),true);
         isRedPoint = false;
      }
   }
}
