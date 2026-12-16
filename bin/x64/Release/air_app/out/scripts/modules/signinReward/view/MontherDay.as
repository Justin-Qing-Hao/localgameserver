package modules.signinReward.view
{
   import com.ywxgame.models.manager.SignInRewardManager;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SignInVo;
   import models.vo.players.ItemVo;
   import modules.signinReward.iface.ISignin;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class MontherDay extends SigninBasic implements ISignin
   {
      
      private var mcBtn:McButton;
      
      private var currDay:String;
      
      public function MontherDay()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("montherDay");
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
         if(mainPanel["btnShop"])
         {
            btnShop = mainPanel["btnShop"];
            btnShop.addEventListener("click",onClick);
         }
         mcBtn = this.createMcButton("btnGetReward");
         this.createItem();
         update();
      }
      
      protected function createItem() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         currDay = DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
         propMessage = this.createPropBodyMessage(440,353,1,1);
         var _loc4_:SignInVo = ItemVoManager.getIns().getConfigVoById(currDay,"SignIn") as SignInVo;
         if(!_loc4_)
         {
            _loc4_ = ItemVoManager.getIns().getConfigVoById(20180508,"SignIn") as SignInVo;
            mcBtn.buttonIsEnabled(false);
         }
         if(_loc4_)
         {
            _loc1_ = Unify.getItemIdByString(_loc4_.subType);
            _loc2_ = Unify.getItemIdByString(_loc4_.count);
            _loc3_ = 0;
            while(_loc3_ < 1)
            {
               propBody = propMessage.propBodys[_loc3_];
               propBody.addPropByItemVo(new ItemVo(int(_loc1_[_loc3_]),int(_loc2_[_loc3_])));
               _loc3_++;
            }
            addPropBodyEvent(propMessage);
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
         if(btnClose)
         {
            btnClose.removeEventListener("click",onClick);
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

