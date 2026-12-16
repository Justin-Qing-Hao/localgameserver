package controllers.item
{
   import com.ywxgame.controller.BasicUICommand;
   import com.ywxgame.models.manager.ShopMallManager;
   import models.configs.CommonConfig;
   import models.vo.module.FastBuyVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.ItemAgainSure;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FastBuyItemCmd extends BasicUICommand
   {
      
      private var data:Object;
      
      private var fastVo:FastBuyVo;
      
      private var mallVo:Object;
      
      private var view:ItemAgainSure;
      
      private var itemId:int;
      
      private var money:int;
      
      private var count:int = 1;
      
      private var showTips:String = "";
      
      private var backFun:Function;
      
      private var cancelFunction:Function;
      
      private var params:Array;
      
      private var errBackFunc:Function;
      
      public function FastBuyItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_FAST_BUY_ITEM";
         data = param1.getBody();
         backFun = data.backFun;
         cancelFunction = data.cancelFunction;
         params = data.params;
         itemId = data.itemId;
         fastVo = ItemVoManager.getIns().getConfigVoById(itemId,"FastBuy") as FastBuyVo;
         if(fastVo == null)
         {
            alert(561,"道具不足无法快速购买");
            return;
         }
         if(fastVo.type == 0)
         {
            mallVo = Unify.vo(fastVo.mallId,"Mall");
         }
         else if(fastVo.type == 1)
         {
            mallVo = Unify.vo(fastVo.mallId,"Shop");
         }
         money = int(mallVo.consume_count);
         errBackFunc = data.errBackFunc;
         if(itemId == 101001001)
         {
            sendMessage("scene.shopHandler.buyMall",buyBack,{
               "shopId":mallVo.id,
               "count":data.totalNum
            },buyError,buyError);
            return;
         }
         setShowTips();
         setData(data);
      }
      
      private function setShowTips() : void
      {
         switch(itemId)
         {
            case 101018001:
            case 101704004:
            case 101026002:
            case CommonConfig.petPerksUp:
            case CommonConfig.resurrectionItem:
               extractTips();
               break;
            case 101005001:
               extractTips3();
               break;
            default:
               showTips = fastVo.describe.replace("num",money);
         }
         if(fastVo.isTwoNum == 1)
         {
            extractTips2();
         }
         if(fastVo)
         {
            if(fastVo.numCount == 4)
            {
               extractTips();
            }
         }
      }
      
      private function extractTips() : void
      {
         var _loc3_:int = getBagItemNum(itemId);
         var _loc1_:int = int(data.totalNum);
         count = _loc1_ - _loc3_;
         var _loc2_:Array = fastVo.describe.split("num");
         money *= count;
         switch(itemId - 101018001)
         {
            case 0:
               showTips = data.tips + _loc2_[0] + _loc3_ + _loc2_[1] + money + _loc2_[2] + count + _loc2_[3];
               break;
            default:
               showTips = _loc2_[0] + _loc1_ + _loc2_[1] + _loc3_ + _loc2_[2] + money + _loc2_[3] + count + _loc2_[4];
         }
      }
      
      private function extractTips2() : void
      {
         var _loc3_:int = getBagItemNum(itemId);
         var _loc1_:int = int(data.totalNum);
         count = _loc1_ - _loc3_;
         var _loc2_:Array = fastVo.describe.split("num");
         money *= count;
         showTips = _loc2_[0] + money + _loc2_[1] + count + _loc2_[2];
      }
      
      private function extractTips3() : void
      {
         count = data.needItem;
         var _loc1_:Array = fastVo.describe.split("num");
         money *= count;
         showTips = _loc1_[0] + count + _loc1_[1] + money + _loc1_[2] + count + _loc1_[3];
      }
      
      private function setData(param1:*) : void
      {
         view = new ItemAgainSure();
         view.newAddEventListener("event-click",onClick);
         view.setData({
            "itemId":itemId,
            "tips":showTips
         });
         this.addChild(view);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:int = int(mallVo.id);
         if(param1.data)
         {
            if(Unify.checkTicket(money))
            {
               sendMessage("scene.shopHandler.buyMall",buyBack,{
                  "shopId":_loc2_,
                  "count":count
               });
            }
         }
         view.removeFromParent(true);
         view = null;
      }
      
      private function buyError(param1:Object = null) : void
      {
         if(param1 && param1.code != 200 && errBackFunc != null)
         {
            errBackFunc.call(null,param1);
         }
         if(!param1 && errBackFunc != null)
         {
            errBackFunc.call(null,{});
         }
      }
      
      private function buyBack(param1:Object) : void
      {
         var warnBar:WarnBar;
         var data:Object = param1;
         facade.sendNotification("CMD_CONSUME_ITEM",data);
         facade.sendNotification("CMD_GIVE_ITEM",data);
         facade.sendNotification("CMD_SELECT_BAG");
         ShopMallManager.getIns().initData(data);
         facade.sendNotification("FAST_BUY_COMPLETE");
         if(fastVo.describe2 == "-1")
         {
            startBackFun();
         }
         else
         {
            warnBar = againSure(0,fastVo.describe2);
            warnBar.backFunction = (function():*
            {
               var backFunction:Function;
               return backFunction = function():void
               {
                  startBackFun();
               };
            })();
            warnBar.cancelFunction = (function():*
            {
               var backFunction:Function;
               return backFunction = function():void
               {
                  if(cancelFunction != null)
                  {
                     cancelFunction();
                  }
               };
            })();
         }
      }
      
      private function startBackFun() : void
      {
         if(Boolean(backFun))
         {
            if(params)
            {
               if(params.length == 1)
               {
                  backFun(params[0]);
               }
               else if(params.length == 2)
               {
                  backFun(params[0],params[1]);
               }
               else if(params.length == 3)
               {
                  backFun(params[0],params[1],params[2]);
               }
            }
            else
            {
               backFun();
            }
         }
      }
   }
}

