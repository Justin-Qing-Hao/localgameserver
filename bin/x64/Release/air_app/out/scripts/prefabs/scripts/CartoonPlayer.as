package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.frame.ApplicationFacade;
   import models.managers.CommandModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.GateWayParam;
   import models.vo.RequestVO;
   
   public class CartoonPlayer extends ComponentBase
   {
      
      public function CartoonPlayer()
      {
         super();
      }
      
      override public function SendMessage(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc8_:Boolean = false;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:* = null;
         var _loc4_:GateWayParam = null;
         var tutorial:BattleLevelParam = null;
         super.SendMessage(param1,param2);
         if(param1 == "onPlayerComplete")
         {
            tutorial = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
            if(tutorial && tutorial.Config && tutorial.Config.id == 1001 && tutorial.Config.isNewPlayer)
            {
               ApplicationFacade.getInstance().sendNotification("cmdRequestServer",new RequestVO("scene.copyHandler.tutorialComplete",{
                  "mid":tutorial.Config.id,
                  "rnd":tutorial.ServerRand ^ tutorial.MyRand
               }));
            }
            this.gameObject.Destroy();
            _loc3_ = true;
            if(this.gameObject.objectVo.properties.hasOwnProperty("exitBattle"))
            {
               _loc3_ = Boolean(this.gameObject.objectVo.properties.exitBattle);
            }
            if(_loc3_)
            {
               CommandModelManager.exitBattle();
               CommandModelManager.gtoToLastTown();
            }
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isNewPlayer)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_FINISH_NEW_BATTLE");
            }
            _loc8_ = false;
            if(this.gameObject.objectVo.properties.hasOwnProperty("showGameOver"))
            {
               _loc8_ = Boolean(this.gameObject.objectVo.properties.showGameOver);
               if(_loc8_)
               {
                  _loc7_ = 1;
                  _loc9_ = 0;
                  _loc6_ = 0;
                  _loc4_ = new GateWayParam(_loc7_,_loc9_,_loc5_,false);
                  ApplicationFacade.getInstance().sendNotification("CMDenterGateway",_loc4_);
               }
            }
         }
      }
   }
}

