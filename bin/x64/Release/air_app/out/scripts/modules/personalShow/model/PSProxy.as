package modules.personalShow.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.PersonalShowManager;
   import models.proxys.RequestProxy;
   
   public class PSProxy extends RequestProxy
   {
      
      public static const NAME:String = "PSProxy";
      
      public function PSProxy(param1:String = null, param2:Object = null)
      {
         super("PSProxy",param2);
      }
      
      public function criticism(param1:Object) : void
      {
         sendMessage("scene.userHandler.criticise",criticismBack,param1);
      }
      
      private function criticismBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         var _loc2_:Array = ["like","hate"];
         PersonalShowManager.getIns().setCriticis(param1.uid,_loc2_[param1.type],1);
         facade.sendNotification("UPDATE_CRITICIS");
      }
      
      public function setHideList(param1:Object) : void
      {
         sendMessage("scene.userHandler.setHideList",null,param1);
      }
   }
}

