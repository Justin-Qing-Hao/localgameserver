package modules.tool.view
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Back;
   import com.ywxgame.models.manager.RechargeManager;
   import controllers.createModule.CreateGmCmd;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import localfix.LocalTopPolicy;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RechargeActivityVo;
   import modules.EventMediator;
   import modules.tool.model.ToolManager;
   import modules.tool.model.ToolProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ToolTopMediator extends EventMediator
   {
      
      private var viewer:ToolTopView = new ToolTopView();
      
      private var proxy:ToolProxy;
      
      public function ToolTopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         if(GameData.isDevelopLocal)
         {
            viewer.visible = true;
            viewer.mouseChildren = true;
            viewer.mouseEnabled = true;
         }
         proxy = facade.retrieveProxy("ToolProxy") as ToolProxy;
      }
      
      private function checkBtnShow() : void
      {
         var _loc1_:* = null;
         checkRechargeActivity();
      }
      
      override protected function addSimpleteButtonEvent() : void
      {
         var _loc3_:int = 0;
         var _loc1_:SimpleButton = null;
         removeSimpleteButtonEvent();
         var _loc2_:Vector.<SimpleButton> = basicView.simpleteButtons;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_];
            if(ToolManager.isOverOpen(_loc1_.name))
            {
               _loc1_.addEventListener("mouseOver",onOverHandler);
            }
            else
            {
               _loc1_.addEventListener("click",onBtnClick);
            }
            _loc3_++;
         }
      }
      
      private function onOverHandler(param1:MouseEvent) : void
      {
         var _loc3_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc2_:String = String(param1.currentTarget.name);
         if(_loc2_ == "starBox")
         {
            viewer.openFightFun(_loc3_);
         }
         else if(_loc2_ == "dailyFight")
         {
            viewer.openFightDaily(_loc3_);
         }
      }
      
      private function checkRechargeActivity() : void
      {
         var _loc1_:String = null;
         var _loc5_:int = 0;
         var _loc4_:RechargeActivityVo = null;
         var _loc2_:Object = null;
         var _loc6_:Array = ItemVoManager.getIns().getConfigVosByKey("RechargeActivity");
         var _loc3_:int = CommonConfig.firstRecharge;
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc5_];
            if(_loc4_.id == _loc3_)
            {
               _loc1_ = "btn_czlb";
               if(DateModelManager.getIns().isTimeWithinByObj(_loc4_))
               {
                  _loc2_ = RechargeManager.getIns().getDataById(_loc3_);
                  if(_loc2_ == null || _loc2_.status != 2)
                  {
                     viewer.buttonShowHide(_loc1_,true);
                  }
               }
               else
               {
                  viewer.buttonShowHide(_loc1_,false);
               }
            }
            _loc5_++;
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(!LocalTopPolicy.allowed(param1))
         {
            return;
         }
         viewer.closeFightMenu();
         Unify.log("打开:" + param1);
         switch(param1)
         {
            case "btn_hd":
               if(Unify.isOpen)
               {
                  proxy.openModule("activity");
               }
               return;
            case "starSeal":
               proxy.openModule("starSeal");
               return;
            case "nineTower":
               proxy.openModule("nineTower");
               return;
            case "btn_7tdl":
               proxy.openModule("loginReward","eight_day");
               return;
            case "btn_czlb":
               proxy.openModule("recharge","first");
               return;
            case "union":
               proxy.openModule("union");
               return;
            case "btn_fls":
               proxy.openModule("fuLuShou");
               return;
            case "forest":
               proxy.openModule("forest");
               return;
            case "btn_zqbb":
               proxy.openModule("midAutumn");
               return;
            case "btn_czsl":
               proxy.openModule("recharge","total");
               return;
            case "btn_czhk":
               proxy.openModule("recharge","alone");
               return;
            case "btn_sgzz":
               proxy.openModule("timeBoat");
               return;
            case "btn_s11_0":
               proxy.openModule("double11",0);
               return;
            case "btn_s11_1":
               proxy.openModule("double11",1);
               return;
            case "growth":
               proxy.openModule("growth",0);
               return;
            case "cardHouse":
               proxy.openModule("npcTalk",{"npcId":2510});
               return;
            case "signinReward":
               proxy.openModule("signinReward",CommonConfig.signInType);
               return;
            case "giftBag":
               proxy.openModule("giftBag","SCHOOL_OPEN_OPEN");
               return;
            case "springGift":
               proxy.openModule("giftBag",param1);
               return;
            case "duanWuGift":
               proxy.openModule("giftBag",param1);
               return;
            case "zm5Year3":
               proxy.openModule("giftBag",param1);
               return;
            case "helpFight":
               proxy.openModule("giftBag",param1);
               return;
            case "zmYear10":
               proxy.openModule("giftBag",param1);
               return;
            case "xiaoFeiDeYuanBao":
               proxy.openModule("giftBag",param1);
               return;
            case "integral":
               proxy.openModule("recharge",param1);
               return;
            case "total5":
               proxy.openModule("recharge",param1);
               return;
            case "rechargeTehui":
               proxy.openModule("recharge",param1);
               return;
            case "everyDayRecharge":
               proxy.openModule("recharge",param1);
               return;
            case "rechargeYuanbao":
               proxy.openModule("recharge",param1);
               return;
            case "rechargeYuanbao2":
               proxy.openModule("recharge",param1);
               return;
            case "rechargeDraw":
               proxy.openModule("recharge",param1);
               return;
            case "nianShou":
               proxy.openModule("activityAlone",param1);
               return;
            case "bullKing":
               proxy.openModule("activityAlone",param1);
               return;
            case "christmas":
               proxy.openModule("activityAlone",param1);
               return;
            case "xingTian":
               proxy.openModule("activityAlone",param1);
               return;
            case "xiongShou":
               proxy.openModule("activityAlone",param1);
               return;
            case "zhongYuanJie":
               proxy.openModule("activityAlone",param1);
               return;
            case "moLong":
               proxy.openModule("activityAlone",param1);
               return;
            case "catch_chick":
               proxy.openModule("activityAlone",param1);
               return;
            case "fightGm":
               proxy.openModule("activityAlone",param1);
               return;
            case "fightGm2":
               proxy.openModule("activityAlone",param1);
               return;
            case "xieWukong":
               proxy.openModule("activityAlone",param1);
               return;
            case "xieTangSeng":
               proxy.openModule("activityAlone",param1);
               return;
            case "midAutFight":
               proxy.openModule("activityAlone",param1);
               return;
            case "xieLongnv":
               proxy.openModule("activityAlone",param1);
               return;
            case "xieYangjian":
               proxy.openModule("activityAlone",param1);
               return;
            case "xieBajie":
               proxy.openModule("activityAlone",param1);
               return;
            case "xieShaseng":
               proxy.openModule("activityAlone",param1);
               return;
            case "login_three":
               proxy.openModule("loginReward","login_three");
               return;
            case "child_day":
               proxy.openModule("loginReward",param1);
               return;
            case "eight_year":
               proxy.openModule("loginReward",param1);
               return;
            case "min_year":
               proxy.openModule("loginReward",param1);
               return;
            case "mayDaySign":
               proxy.openModule("signinReward",param1);
               return;
            case "montherDay":
               proxy.openModule("loginReward",param1);
               return;
            case "thank_day":
               proxy.openModule("loginReward",param1);
               return;
            case "newYear":
               proxy.openModule("loginReward",param1);
               return;
            case "loverDayReward":
               proxy.openModule("signinReward",param1);
               return;
            case "maxYear_1":
               proxy.openModule("loginReward",param1);
               return;
            case "maxYear_2":
               proxy.openModule("loginReward",param1);
               return;
            case "newRecord":
               proxy.openModule("oldRecordReturn",param1);
               return;
            case "oldRecord":
               proxy.openModule("oldRecordReturn",param1);
               return;
            case "rechargeThank":
               proxy.openModule("rechargeThank2");
               return;
            case "levelBag":
               proxy.openModule("levelBag");
               return;
            default:
               var _loc2_:Array = param1.split("__");
               if(_loc2_.length == 2)
               {
                  proxy.openModule(_loc2_[0],_loc2_[1]);
               }
               else
               {
                  proxy.openModule(param1);
               }
               return;
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["BTN_REFINE","BTN_REFINE_ALL","UPDATE_LIGHT_EFFECT",Const.NF_START_GAME,"UPDATE_RECHARGE","UPDATE_TASK_NAVIGATE","OPEN_OLD_ACTIVITY","CLOSE_MODULE_BTN","SHOW_HIDE_TOPTOOL"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         if(CreateGmCmd.showMVC)
         {
            Unify.log("showMVC：" + param1.getName());
            Unify.log(param1.getBody());
         }
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "BTN_REFINE":
               viewer.buttonShowHide(_loc2_.name,_loc2_.value);
               break;
            case "BTN_REFINE_ALL":
               viewer.buttonShowHideBtns(_loc2_);
               break;
            case "UPDATE_LIGHT_EFFECT":
               viewer.updateLight();
               break;
            case Const.NF_START_GAME:
               checkBtnShow();
               break;
            case "UPDATE_RECHARGE":
               checkRechargeActivity();
               viewer.updateLight();
               break;
            case "UPDATE_TASK_NAVIGATE":
               viewer.updateLight();
               break;
            case "OPEN_OLD_ACTIVITY":
               this.buttonHandler(String(_loc2_));
               break;
            case "CLOSE_MODULE_BTN":
               this.hideBtnByName(String(_loc2_));
               break;
            case "SHOW_HIDE_TOPTOOL":
               TweenMax.to(viewer,0.5,{
                  "y":Number(_loc2_) * -200,
                  "ease":Back.easeInOut
               });
         }
      }
      
      private function hideBtnByName(param1:String) : void
      {
         viewer.buttonShowHide(param1,false);
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         super.onRemove();
      }
   }
}

