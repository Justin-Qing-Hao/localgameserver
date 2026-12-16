package modules.abasicGame
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.proxys.RequestProxy;
   
   public class BMProxy extends RequestProxy
   {
      
      public static const NAME:String = "BMProxy";
      
      protected var routeStart:String = "";
      
      protected var routeStartTicket:String = "";
      
      protected var routeOver:String = "";
      
      protected var routeRank:String = "";
      
      protected var routeMyRank:String = "";
      
      protected var againTicket:int = 100;
      
      public function BMProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function start(param1:Object) : void
      {
         sendMessage(routeStart,startBack,param1);
      }
      
      protected function startBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("OPEN_GAME_RANK",1);
      }
      
      public function startTicket(param1:Object) : void
      {
         var data:Object = param1;
         var ticket:int = againTicket;
         var str:String = "确定花费" + ticket + "点券再次挑战吗？";
         againSure(0,str).backFunction = (function():*
         {
            var back:Function;
            return back = function():void
            {
               sendMessage(routeStartTicket,startTicketBack,data);
            };
         })();
      }
      
      protected function startTicketBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         startBack(param1);
      }
      
      public function gameOver(param1:Object) : void
      {
         sendMessage(routeOver,gameOverBack,{"score":param1});
      }
      
      protected function gameOverBack(param1:Object) : void
      {
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM_GAME_OVER",param1);
      }
      
      public function rank(param1:Object) : void
      {
         sendMessage(routeRank,rankBack,{"page":param1});
      }
      
      protected function rankBack(param1:Object) : void
      {
         facade.sendNotification("OPEN_MIN_RANK",param1);
      }
      
      public function myRank(param1:Object) : void
      {
         sendMessage(routeMyRank,myRankBack,{"page":param1});
      }
      
      protected function myRankBack(param1:Object) : void
      {
         facade.sendNotification("SHOW_MY_RANK",param1);
      }
   }
}

