package models.proxys
{
   import localfix.LocalDailyUI;
   import com.wdcgame.net.AssetManager;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.manager.SecondPasswordManager;
   import com.ywxgame.models.manager.ShopMallManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import modules.utils.Open4399Filter;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.WarnBar;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class RequestProxy extends Proxy
   {
      
      protected var route:String;
      
      private var backFun:Function;
      
      private var alwaycallBackFunc:Function;
      
      protected var asset:AssetManager = AssetManager.getIns();
      
      protected var playerInfo:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
      
      protected var countdown:int = 10;
      
      private var failCallBackFunc:Function;
      
      public function RequestProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function sendMessage(param1:String, param2:Function, param3:Object = null, param4:Function = null, param5:Function = null) : void
      {
         if(param3 == null)
         {
            param3 = {};
         }
         this.route = param1;
         this.data = param3;
         this.backFun = param2;
         this.alwaycallBackFunc = param4;
         this.failCallBackFunc = param5;
         if(pauseMessage(param1))
         {
            this.alert(0,"功能优化中");
            return;
         }
         if(hasInputMessage(param1))
         {
            Open4399Filter.getIns().checkString(param3,checkCallBack);
         }
         else
         {
            this.sendMessageToServer();
         }
      }
      
      public function checkAgainSendMessage(param1:String, param2:Function, param3:Object = null, param4:String = null, param5:Function = null, param6:Function = null) : void
      {
         var route:String = param1;
         var backFun:Function = param2;
         var data:Object = param3;
         var tip:String = param4;
         var alwaycallBackFunc:Function = param5;
         var failCallBackFunc:Function = param6;
         var send:* = function():void
         {
            sendMessage(route,backFun,data,alwaycallBackFunc,failCallBackFunc);
         };
         if(tip)
         {
            this.againSure(0,tip).backFunction = send;
         }
         else
         {
            send();
         }
      }
      
      public function sendMessageToServer() : void
      {
         var callBack:* = function():void
         {
            rvo.param["password"] = SecondPasswordManager.getIns().password;
            facade.sendNotification("cmdRequestServer",rvo);
         };
         var alwayCallBack:* = function(param1:Object):void
         {
            if(param1.code == 502)
            {
               SecondPasswordManager.getIns().password = "";
               facade.sendNotification("INPUT_ERROR_CANCEL");
               failCallBackFunc && failCallBackFunc(param1);
            }
            else if(Boolean(alwaycallBackFunc))
            {
               alwaycallBackFunc(param1);
            }
         };
         var rvo:RequestVO = new RequestVO(route,data,backFun,alwayCallBack);
         facade.sendNotification("CMD_SECOND_PASSWORD",{
            "route":route,
            "callBack":callBack,
            "closeBack":this.failCallBackFunc
         },"input");
      }
      
      public function pauseMessage(param1:String) : Boolean
      {
         return false;
      }
      
      public function hasInputMessage(param1:String) : Boolean
      {
         switch(param1)
         {
            case "room.waitingRoomHandler.chat":
            case "league.leagueHandler.chat":
            case "scene.leagueHandler.changeLeagueName":
            case "scene.leagueHandler.leaveWord":
            case "league.leagueHandler.changeAnnouncement":
            case "scene.leagueHandler.createLeague":
            case "scene.leagueHandler.changeLeagueIntroduction":
            case "scene.apprenticeshipHandler.setManifesto":
            case "scene.apprenticeshipHandler.changeNotice":
            case "scene.apprenticeshipHandler.leaveWord":
            case "scene.petHandler.changeName":
            case "scene.userMazeHandler.saveMaze":
               return true;
            default:
               return false;
         }
      }
      
      private function checkCallBack(param1:Boolean) : void
      {
         if(param1)
         {
            this.sendMessageToServer();
         }
         else
         {
            this.alert(865);
         }
      }
      
      public function playEffect(param1:String, param2:String) : void
      {
         var _loc4_:Class = asset.getClass(param1,"effectPanel");
         var _loc3_:MovieClip = new _loc4_();
         facade.sendNotification("CreateEffectCmd",_loc3_,param2);
      }
      
      public function playTextEffect(param1:TextField, param2:Number, param3:Number = 1) : void
      {
         facade.sendNotification("CreateTextEffectCmd",{
            "text":param1,
            "y":param2,
            "time":param3
         });
      }
      
      public function alert(param1:int = 0, param2:String = "") : void
      {
         return Unify.alert(param1,param2);
      }
      
      public function againSure(param1:int = 0, param2:String = "", param3:Boolean = false, param4:Function = null) : WarnBar
      {
         var _loc5_:String = null;
         if(param1 > 0)
         {
            _loc5_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else
         {
            _loc5_ = param2;
         }
         return CreateComponent.createWarnBar(_loc5_,param1,param3,false,false,param4);
      }
      
      public function getTimerCountDown(param1:String, param2:int) : ITime
      {
         param2 += 1;
         var _loc3_:ITime = TimeFactory.getIns().createTime(param1);
         if(_loc3_.time == 0)
         {
            _loc3_.setTimeStart(param2);
         }
         return _loc3_;
      }
      
      public function fastBuyAndUse(param1:int, param2:String, param3:Function, param4:Object) : void
      {
         if(getBagItemNum(param1))
         {
            sendMessage(param2,param3,param4);
         }
         else
         {
            fastBuyItem({
               "itemId":param1,
               "backFun":sendMessage,
               "params":[param2,param3,param4]
            });
         }
      }
      
      public function fastBuyItem(param1:Object) : void
      {
         facade.sendNotification("CMD_FAST_BUY_ITEM",param1);
      }
      
      public function getBagItemNum(param1:int) : int
      {
         return BagModelManager.getIns().getUseItemNumById(param1);
      }
      
      public function unopened() : void
      {
         alert(0,"功能暂未开放");
      }
      
      public function updateSaveData(param1:Object) : void
      {
         if(param1)
         {
            if(param1.hasOwnProperty("consume"))
            {
               facade.sendNotification("CMD_CONSUME_ITEM",param1);
            }
            if(param1.hasOwnProperty("give"))
            {
               facade.sendNotification("CMD_GIVE_ITEM",param1);
               facade.sendNotification("CMD_SHOW_ITEM",param1);
            }
         }
      }
      
      public function openModule(param1:String, param2:Object = null, param3:Boolean = false) : void
      {
         var moduleName:String;
         var param:Object;
         var isCloseSelf:Boolean;
         var timeNum:int;
         if(["tenFight","demonTower","cyclicTrial","rebirthTower","starMaze","freeMaze","holidayWelfare","dailyFight","timeBoat","btn_sgzz","cardHouse","activityAlone","growth","levelBag","double11","threeHit","jumpOneJump","petElfLottery","monthCard","signinMonth","achieve","fightGm2","zhongYuanJie","gm","recharge"].indexOf(param1) >= 0)
         {
            return;
         }
         if((param1 == "nineTower" || param1 == "tenYama" || param1 == "treeKing" || param1 == "forest" || param1 == "fuLuShou" || param1 == "btn_fls") && LocalDailyUI.interceptModule(param1))
         {
            return;
         }
         moduleName = param1;
         param = param2;
         isCloseSelf = param3;
         switch(moduleName)
         {
            case "petHorse":
               if(PetHorseManager.getIns().getPetNames().length == 0)
               {
                  CreateComponent.createAutoWarnBar("你还没有灵宠");
                  return;
               }
               break;
            case "battle":
               facade.sendNotification("CMD_GO_TO_BATTLE_CHECK",int(param));
               return;
         }
         timeNum = 30;
         if(isCloseSelf)
         {
            facade.sendNotification("CLOSE_MODULE");
            timeNum = 500;
         }
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               facade.sendNotification("CMD_CREATE_MODULE",param,moduleName);
            };
         })(),timeNum);
      }
      
      public function closeModule(param1:String) : void
      {
         facade.sendNotification("CMD_CLOSE_MODULE",null,param1);
      }
      
      public function buyShop(param1:Object) : void
      {
         sendMessage("scene.shopHandler.buy",buyShopBack,param1);
      }
      
      public function buyShopBack(param1:Object) : void
      {
         ShopMallManager.getIns().initData(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      public function getHasEmptyBag(param1:Array) : Boolean
      {
         var _loc2_:String = BagModelManager.getIns().getHasEmptyByItemIds(param1);
         if(_loc2_ == "")
         {
            return true;
         }
         alert(0,_loc2_);
         return false;
      }
      
      public function openShop(param1:int) : void
      {
         this.openModule("shop",param1);
      }
      
      public function checkCDKey(param1:Object) : void
      {
         sendMessage("scene.activityHandler.checkCDKeyIsUsed",checkCDKeyBack,param1);
      }
      
      protected function checkCDKeyBack(param1:Object) : void
      {
         if(param1.isUsed)
         {
            alert(528);
         }
      }
      
      public function checkWord(param1:Object, param2:Function) : void
      {
         sendMessage("scene.userHandler.checkFilterword",param2,param1);
      }
      
      public function lock(param1:Object, param2:Function) : void
      {
         sendMessage("scene.equipHandler.lock",param2,param1);
      }
      
      override public function onRemove() : void
      {
         route = null;
         asset = null;
         playerInfo = null;
         super.onRemove();
      }
   }
}

