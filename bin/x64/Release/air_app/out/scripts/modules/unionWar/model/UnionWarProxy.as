package modules.unionWar.model
{
   import com.ywxgame.models.manager.UnionManager;
   import models.proxys.RequestProxy;
   
   public class UnionWarProxy extends RequestProxy
   {
      
      public static const NAME:String = "UnionFightProxy";
      
      public function UnionWarProxy(param1:String = null, param2:Object = null)
      {
         super("UnionFightProxy",param2);
      }
      
      public function updateData(param1:*) : void
      {
         UnionManager.getIns().unionWarVo.leagueWarApplyNum = param1.leagueWarApplyNum;
         facade.sendNotification("UPDATE_APPLY");
      }
      
      public function apply(param1:Object) : void
      {
         sendMessage("league.leagueHandler.applyLeagueWar",applyBack,param1);
      }
      
      private function applyBack(param1:Object) : void
      {
         this.alert(0,"应战成功");
         updateData(param1);
      }
   }
}

