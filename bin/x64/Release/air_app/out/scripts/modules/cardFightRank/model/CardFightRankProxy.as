package modules.cardFightRank.model
{
   import models.managers.CommandModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class CardFightRankProxy extends RequestProxy
   {
      
      public static const NAME:String = "CardFightRankProxy";
      
      private static var recommendData:Object;
      
      public function CardFightRankProxy(param1:String = null, param2:Object = null)
      {
         super("CardFightRankProxy",param2);
         countdown = 70;
      }
      
      public function getRecommend(param1:Object) : void
      {
         if(getTimerCountDown("getRecommend",countdown).time == countdown)
         {
            sendMessage("scene.cardHandler.getRecommend",getRecommendBack,param1);
         }
         else
         {
            getRecommendBack(recommendData);
         }
      }
      
      private function getRecommendBack(param1:Object) : void
      {
         recommendData = param1;
         facade.sendNotification("DATA_INIT_COMPLETE",recommendData.recommend);
      }
      
      public function getBattleByEntityId(param1:Object) : void
      {
         sendMessage("scene.cardHandler.getPublishLandform",getBattleBack,param1);
      }
      
      private function getBattleBack(param1:Object) : void
      {
         var name:String;
         var str:String;
         var data:Object = param1;
         if(data.data)
         {
            name = data.data.userdata.username || Unify.defaultName;
            str = ItemVoManager.getIns().getTipIdAndReplace(307,"name",name);
            againSure(0,str).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  facade.sendNotification("GET_ONE_BATTLE",data.data);
               };
            })();
         }
         else
         {
            alert(0,"挑战码不正确");
         }
      }
      
      public function getBattleByRankId(param1:Object) : void
      {
         sendMessage("scene.cardHandler.getPublishLandform",getBattleRankBack,param1);
      }
      
      private function getBattleRankBack(param1:Object) : void
      {
         if(param1.data)
         {
            facade.sendNotification("CLOSE_MODULE");
            param1.data["type"] = 0;
            CommandModelManager.goToCbwBattle(param1.data);
         }
         else
         {
            alert(0,"挑战码不正确");
         }
      }
      
      public function getRankList(param1:Object) : void
      {
         sendMessage("scene.cardHandler.getRank",getRankListBack,param1);
      }
      
      private function getRankListBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_RANK",param1);
      }
      
      public function getRankMy(param1:Object) : void
      {
         sendMessage("scene.cardHandler.getMyRank",getRankMyBack,param1);
      }
      
      private function getRankMyBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_MY_RANK",param1);
      }
   }
}

