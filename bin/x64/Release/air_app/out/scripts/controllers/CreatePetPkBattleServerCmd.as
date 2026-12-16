package controllers
{
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CreatePetPkBattleServerCmd extends SimpleCommand
   {
      
      private var _levelParam:BattleLevelParam;
      
      private var body:Object;
      
      public function CreatePetPkBattleServerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:String = null;
         var _loc2_:Object = null;
         var _loc3_:RequestVO = null;
         "cmdCreatePetPkBattleServer";
         body = param1.getBody();
         _loc4_ = "scene.petArenaHandler.beginArenaBattle";
         _loc2_ = {};
         _loc3_ = new RequestVO(_loc4_,_loc2_,null,onC);
         _loc3_.isErrorBack = false;
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onC(param1:Object) : void
      {
         if(param1.code != 200)
         {
            return;
         }
         body.message = {};
         CommandModelManager.goToBattle(50030,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,this.body);
      }
   }
}

