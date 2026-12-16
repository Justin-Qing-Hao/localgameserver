package models.net
{
   import com.wdcgame.utils.SimpleTextLog;
   import models.GameData;
   
   public class SelServerSocketProxy extends SocketProxy
   {
      
      public static const NAME:String = "SelServerSocketProxy";
      
      public function SelServerSocketProxy(param1:String, param2:int)
      {
         super("SelServerSocketProxy",param1,param2);
      }
      
      override protected function onConnet(param1:Object) : void
      {
         super.onConnet(param1);
         SimpleTextLog.getIns().log("onConnet");
         request("gate.gateHandler.queryEntry",{"uid":GameData.uid},handReceiveOnRequest);
      }
      
      private function handReceiveOnRequest(param1:Object) : void
      {
         facade.removeProxy("SelServerSocketProxy");
         if(GameData.isRightToken)
         {
            facade.sendNotification("cmdLoginServer",param1);
         }
      }
   }
}

