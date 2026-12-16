package controllers.battle.qc
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.drops.DropParamBase;
   import com.wdcgame.net.SimulateServerFrame;
   import models.net.CopyHandlerURL;
   import models.net.SocketTeamProxy;
   import models.vo.BattleLevelParam;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class QCSendKey extends SimpleCommand
   {
      
      public function QCSendKey()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "qcSendKey";
         hand(param1);
      }
      
      private function hand(param1:INotification) : void
      {
         var _loc3_:Array = null;
         var _loc12_:int = 0;
         var _loc8_:Object = null;
         var _loc4_:Array = null;
         var _loc10_:int = 0;
         var _loc7_:int = int(param1.getBody().keyCode);
         var _loc9_:int = int(param1.getBody().down);
         var _loc2_:int = int(param1.getBody().uid);
         if(_loc9_ == 0)
         {
            _loc7_ += 300;
         }
         var _loc6_:SocketTeamProxy = facade.retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
         var _loc5_:Array = [];
         var _loc11_:Object = {
            "key":_loc7_,
            "uid":_loc2_,
            "objs":_loc5_
         };
         if(param1.getBody().hasOwnProperty("dropParams"))
         {
            _loc3_ = param1.getBody().dropParams;
            _loc12_ = 0;
            while(_loc12_ < _loc3_.length)
            {
               _loc8_ = _loc3_[_loc12_];
               _loc8_ = DropParamBase(_loc8_).cloneToObject();
               _loc5_.push(_loc8_);
               _loc12_++;
            }
         }
         else if(param1.getBody().hasOwnProperty("objs"))
         {
            _loc4_ = param1.getBody().objs;
            _loc10_ = 0;
            while(_loc10_ < _loc4_.length)
            {
               _loc5_.push(_loc4_[_loc10_]);
               _loc10_++;
            }
         }
         if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
         {
            if(_loc6_)
            {
               SocketTeamProxy(_loc6_).notify(CopyHandlerURL.get_keyOperation(),{
                  "keys":[_loc7_],
                  "objs":_loc5_
               });
            }
            else if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isPvPRobot)
            {
               SimulateServerFrame.getIns().addSendKey(_loc11_);
            }
            else if(BattleLevelParam(GameFrame.battleModelManager.levelInfo).isLh)
            {
               SimulateServerFrame.getIns().addSendKey(_loc11_);
               SimulateServerFrame.getIns().saveSendKey(_loc11_);
            }
         }
         else
         {
            SimulateServerFrame.getIns().addSendKey(_loc11_);
         }
      }
      
      private function old(param1:INotification) : void
      {
         var _loc5_:Object = null;
         var _loc4_:int = int(param1.getBody().keyCode);
         var _loc6_:int = int(param1.getBody().down);
         var _loc2_:int = int(param1.getBody().uid);
         if(_loc6_ == 0)
         {
            _loc4_ += 300;
         }
         var _loc3_:SocketTeamProxy = facade.retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
         var _loc7_:Object = {
            "key":_loc4_,
            "uid":_loc2_
         };
         if(param1.getBody().hasOwnProperty("itemId"))
         {
            _loc5_ = {};
            _loc5_.teamPs = param1.getBody().teamPs;
            _loc5_.itemId = param1.getBody().itemId;
         }
         if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
         {
            if(_loc3_)
            {
               SocketTeamProxy(_loc3_).notify(CopyHandlerURL.get_keyOperation(),{
                  "keys":[_loc4_],
                  "objs":[_loc5_]
               });
            }
         }
         else
         {
            if(param1.getBody().hasOwnProperty("itemId"))
            {
               _loc7_.teamPs = param1.getBody().teamPs;
               _loc7_.itemId = param1.getBody().itemId;
            }
            SimulateServerFrame.getIns().addSendKey(_loc7_);
         }
      }
   }
}

