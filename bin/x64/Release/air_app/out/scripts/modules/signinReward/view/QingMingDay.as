package modules.signinReward.view
{
   import com.ywxgame.models.manager.SignInRewardManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SignInVo;
   import modules.signinReward.iface.ISignin;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class QingMingDay extends SigninBasic implements ISignin
   {
      
      private var items:Array = [];
      
      private var mcBtn:McButton;
      
      private var currDay:String;
      
      public function QingMingDay()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("qingMingDay");
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
         if(mainPanel["btnShop"])
         {
            btnShop = mainPanel["btnShop"];
            btnShop.addEventListener("click",onClick);
         }
         mcBtn = this.createMcButton("btnGetReward");
         this.createItem();
         this.createTitleText(374,517,191,"",367,"center",18,0);
         var _loc3_:TextField = TextManager.createTextMultiline(272,205,395,60,18,0);
         var _loc1_:String = ItemVoManager.getIns().getTipsContentById(364);
         _loc3_.htmlText = TipsManager.align(_loc1_);
         this.addChild(_loc3_);
         var _loc2_:int = DateModelManager.getIns().getServeDate().date;
         if(_loc2_ <= 6)
         {
            _loc2_ = 365;
         }
         else
         {
            _loc2_ = 366;
         }
         this.createTitleText(317,315,305,"",_loc2_,"center",18,0);
         update();
      }
      
      protected function createItem() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         currDay = DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
         var _loc1_:String = String(int(currDay) + 1);
         var _loc3_:Object = ItemVoManager.getIns().getConfigVoById(currDay,"SignIn") as SignInVo;
         if(_loc3_)
         {
            _loc1_ = _loc3_.nextId;
         }
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            _loc2_ = new Item(mainPanel["item_" + _loc4_]);
            _loc2_.newAddEventListener("event-click",onSignIn);
            this.items.push(_loc2_);
            _loc4_++;
         }
         this.setItemData(items[0],currDay);
         this.setItemData(items[1],_loc1_);
      }
      
      protected function setItemData(param1:Item, param2:String) : void
      {
         var _loc3_:MovieClip = null;
         var _loc4_:Object = ItemVoManager.getIns().getConfigVoById(param2,"SignIn") as SignInVo;
         if(_loc4_)
         {
            param1.setData(_loc4_);
         }
         else
         {
            param1.getMainPanel().visible = false;
            _loc3_ = items[0].getMainPanel();
            _loc3_.x = 406;
            _loc3_.y = 343;
            mcBtn.buttonmc.x = 423;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.onSignIn(param1);
      }
      
      protected function onSignIn(param1:MoonEvent) : void
      {
         this.callSignIn({});
      }
      
      override public function update() : void
      {
         var _loc1_:Object = SignInRewardManager.getIns().day;
         if(_loc1_.hasOwnProperty(currDay))
         {
            removeMcBtnEvent(mcBtn);
            mcBtn.buttonmc.gotoAndStop(4);
         }
      }
      
      override public function callGoShop() : void
      {
         if(Boolean(goShopHandler))
         {
            goShopHandler(14);
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(btnClose)
         {
            btnClose.removeEventListener("click",onClick);
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.dispose();
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         if(btnShop)
         {
            btnShop.removeEventListener("click",onClick);
            btnShop = null;
         }
         if(mcBtn)
         {
            removeMcBtnEvent(mcBtn);
            mcBtn.dispose();
            mcBtn = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.display.MovieClip;
import models.vo.module.SignInVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.prop.PropBody;

class Item extends BasicView implements IData
{
   
   protected var vo:SignInVo;
   
   protected var propBody:PropBody;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as SignInVo;
      startLoad();
   }
   
   private function startLoad() : void
   {
      propMessage = this.createPropBodyMessage();
      propBody = propMessage.propBodys[0];
      propBody.x = propBody.y = 38;
      mainPanel.addChild(propBody);
      propBody.addPropByItemVo(new ItemVo(int(vo.subType),int(vo.count)));
      addPropBodyEvent(propMessage);
   }
   
   override public function dispose() : void
   {
      if(propMessage)
      {
         removePropBodyAll(propMessage);
         propMessage = null;
      }
      vo = null;
      super.dispose();
   }
}
