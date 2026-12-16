package modules.morePresonPk.controller
{
   import com.ywxgame.controller.PasswordCmd;
   import modules.morePresonPk.model.MPPProxy;
   import modules.pvp2Match.model.Pvp2MatchProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MPPasswordCmd extends PasswordCmd
   {
      
      protected var roomId:String;
      
      public function MPPasswordCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         roomId = data.roomId;
      }
      
      override protected function callBack(param1:String) : void
      {
         var _loc2_:MPPProxy = null;
         var _loc4_:Pvp2MatchProxy = null;
         var _loc3_:Object = {
            "roomId":roomId,
            "pwd":param1
         };
         if(type == 1)
         {
            this.sendMessage("room.waitingRoomHandler.setPasswordForWaitingRoom",backFun,_loc3_);
         }
         else if(type == 2)
         {
            _loc2_ = facade.retrieveProxy("MPPProxy") as MPPProxy;
            _loc2_.joinRoom(_loc3_);
         }
         else if(type == 3)
         {
            _loc4_ = facade.retrieveProxy("Pvp2MathProxy") as Pvp2MatchProxy;
            _loc4_.enterRoom(_loc3_);
         }
      }
      
      protected function backFun(param1:Object) : void
      {
         alert(0,"密码设置成功");
      }
   }
}

