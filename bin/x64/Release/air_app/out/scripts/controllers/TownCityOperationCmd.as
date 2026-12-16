package controllers
{
   import com.wdcgame.utils.SimpleTextLog;
   import models.GameData;
   import models.managers.CommandModelManager;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TownCityOperationCmd extends SimpleCommand
   {
      
      public static const ENTER:int = 1;
      
      public static const MOVE:int = 2;
      
      public static const EXIT:int = 3;
      
      public static const Request_QC:int = 4;
      
      public static const Request_petQC:int = 41;
      
      public static const Answer_QC:int = 5;
      
      public static const Answer_petQC:int = 51;
      
      public static const EnterHorse:int = 6;
      
      public static const ExitHorse:int = 7;
      
      public static const onEnterMap:String = "onEnterMap";
      
      public static const onExitMap:String = "onExitMap";
      
      public static const onMoveMap:String = "onMoveMap";
      
      public static const onRequestPK:String = "onRequestPK";
      
      public static const onRequestPetPK:String = "onRequestPetPK";
      
      public static const onRequestPKResult:String = "onRequestPKResult";
      
      public static const onRequestPetPKResult:String = "onRequestPetPKResult";
      
      public static const onRideHorse:String = "onRideHorse";
      
      public static const onPetPK:String = "onPetPK";
      
      private var op:int;
      
      private var callBack:Function;
      
      public function TownCityOperationCmd()
      {
         super();
         "CMD_EnterTownCity";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:String = null;
         op = param1.getBody().op;
         callBack = param1.getBody().callBack;
         var _loc3_:Object = param1.getBody().param;
         switch(op)
         {
            case 1:
               _loc4_ = "map.mainLandHandler.enter";
               break;
            case 2:
               _loc4_ = "map.mainLandHandler.move";
               break;
            case 3:
               _loc4_ = "map.mainLandHandler.exit";
               break;
            case 4:
               _loc4_ = "map.mainLandHandler.requestPK";
               break;
            case 41:
               _loc4_ = "map.mainLandHandler.requestPetPK";
               GameData.stage.mouseChildren = false;
               break;
            case 5:
               _loc4_ = "map.mainLandHandler.doRequestPK";
               break;
            case 51:
               _loc4_ = "map.mainLandHandler.doRequestPetPK";
               break;
            case 6:
            case 7:
               _loc4_ = "map.mainLandHandler.rideHorse";
         }
         var _loc2_:RequestVO = new RequestVO(_loc4_,_loc3_);
         _loc2_.alwaycallBackFunc = onComplete;
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function onComplete(param1:Object) : void
      {
         if(this.op == 41)
         {
            GameData.stage.mouseChildren = true;
         }
         if(param1.code != 200)
         {
            CommandModelManager.resume();
            if(param1.error)
            {
               SimpleTextLog.getIns().log2(param1.error);
               facade.sendNotification("CMD_CODE_ERROR",param1.error);
            }
         }
         if(callBack != null)
         {
            callBack.call(null,param1);
         }
      }
   }
}

