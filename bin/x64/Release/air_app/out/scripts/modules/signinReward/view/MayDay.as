package modules.signinReward.view
{
   import com.ywxgame.models.manager.SignInRewardManager;
   import models.configs.CommonConfig;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.signinReward.iface.ISignin;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class MayDay extends SigninBasic implements ISignin
   {
      
      private var mcBtn:McButton;
      
      private var currDay:String;
      
      private var items:Array = [];
      
      public function MayDay()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mayDay");
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
         this.createTitleText(181,136,580,"劳动节最光荣，五一登录5天，道具天天送 ！累计签到5天更有豪礼相赠 !",795,"center",18,8869939,true,16771242);
         var _loc1_:String = Unify.tip(381).split(";")[0];
         this.createTitleText(597,482,172,_loc1_,0,"center",16,14144454,true,2505307);
         mcBtn = this.createMcButton("btnGetReward");
         this.createItem();
         this.update();
      }
      
      protected function createItem() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Item = null;
         var _loc2_:Array = Unify.vos("SignIn");
         _loc2_.sortOn("id");
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc1_ = new Item(mainPanel["item_" + _loc5_]);
            _loc1_.newAddEventListener("event-click",onClickItem);
            _loc1_.setData(_loc2_[_loc5_]);
            items.push(_loc1_);
            _loc5_++;
         }
         this.propMessage = this.createPropBodyMessage(202,386,6,6,4);
         var _loc3_:int = int(CommonConfig.signInReward.split(";")[0]);
         var _loc4_:RewardVo = Unify.vo(_loc3_,"Reward") as RewardVo;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.itemIds.length)
         {
            propBody = propMessage.array[_loc5_];
            propBody.addPropByItemVo(new ItemVo(_loc4_.itemIds[_loc5_],_loc4_.itemNums[_loc5_]));
            _loc5_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      protected function onClickItem(param1:MoonEvent) : void
      {
         this.callSignIn(param1.data);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.callGetReward(param1.data);
      }
      
      override public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         this.checkMcButton();
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      protected function checkMcButton() : void
      {
         var _loc4_:int = int(CommonConfig.signInReward.split(";")[0]);
         var _loc2_:int = int(CommonConfig.signInTotal.split(";")[0]);
         var _loc1_:Object = SignInRewardManager.getIns().day;
         var _loc3_:Object = SignInRewardManager.getIns().reward;
         mcBtn.removeEvent();
         mcBtn.buttonIsEnabled(false);
         if(_loc3_.hasOwnProperty(_loc4_))
         {
            mcBtn.buttonmc.filters = null;
            mcBtn.buttonmc.gotoAndStop(mcBtn.buttonmc.totalFrames);
         }
         else if(Unify.objLength(_loc1_) == _loc2_)
         {
            mcBtn.addEvent();
            mcBtn.buttonIsEnabled(true);
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(btnClose)
         {
            btnClose.removeEventListener("click",onClick);
         }
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("event-click",onClickItem);
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
         items = null;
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

import com.ywxgame.models.manager.SignInRewardManager;
import flash.display.MovieClip;
import flash.text.TextField;
import models.GameData;
import models.configs.CommonConfig;
import models.managers.DateModelManager;
import models.vo.module.SignInVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.ResigninView;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView
{
   
   private var txtTime:TextField;
   
   private var txtName:TextField;
   
   private var iconLoad:IconLoad;
   
   private var mcBtn:McMoreButton;
   
   private var vo:SignInVo;
   
   protected var resign:ResigninView;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      txtTime = this.createTextField(0,3,110,25,"center",18);
      txtName = this.createTextField(0,83,110,25,"center",16,7423520);
      iconLoad = new IconLoad();
      iconLoad.x = 24;
      iconLoad.y = 25;
      this.mainPanel.addChild(txtTime);
      this.mainPanel.addChild(txtName);
      this.mainPanel.addChild(iconLoad);
      mcBtn = this.createMcMoreButton("btn");
      resign = new ResigninView();
      resign.shopType = CommonConfig.signInShop;
      resign.newAddEventListener("event-click",onResign);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as SignInVo;
      resign.setData(vo);
      iconLoad.load(iconLoad.getIconUrlByType("signinReward",vo.icon));
      txtTime.text = DateModelManager.getIns().getDateFormat(vo.data,1,2);
      txtName.text = Unify.vo(int(vo.subType)).name;
      this.setSignData();
   }
   
   public function update() : void
   {
      this.setSignData();
   }
   
   private function setSignData() : void
   {
      var _loc3_:String = DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
      var _loc2_:String = DateModelManager.getIns().getYearMonthDate(vo.data);
      var _loc1_:Object = SignInRewardManager.getIns().day;
      mcBtn.removeEvent();
      if(_loc1_.hasOwnProperty(_loc2_))
      {
         mcBtn.buttonmc.gotoAndStop(mcBtn.buttonmc.totalFrames);
         mcBtn.isButtonModel = false;
      }
      else if(_loc2_ < _loc3_)
      {
         mcBtn.addEvent();
         mcBtn.currentPage = 1;
      }
      else if(_loc2_ == _loc3_)
      {
         mcBtn.addEvent();
         mcBtn.currentPage = 0;
      }
      else
      {
         mcBtn.buttonIsEnabled(false);
      }
   }
   
   protected function onResign(param1:Object) : void
   {
      resign.removeFromParent();
      var _loc2_:Object = {
         "day":vo.id,
         "type":param1.data
      };
      send(_loc2_);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(mcBtn.currentPage == 0)
      {
         this.send({});
      }
      else
      {
         mainPanel.parent.parent.addChild(resign);
      }
   }
   
   protected function send(param1:Object) : void
   {
      this.newDispatchEvent("event-click",param1);
   }
   
   override public function dispose() : void
   {
      vo = null;
      resign.removeFromParent(true);
      resign = null;
      super.dispose();
   }
}
