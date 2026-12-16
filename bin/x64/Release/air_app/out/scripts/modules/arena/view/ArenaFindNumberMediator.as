package modules.arena.view
{
   import flash.display.Sprite;
   import models.vo.module.ChallengeVo;
   import modules.EventMediator;
   import modules.arena.model.ArenaProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ArenaFindNumberMediator extends EventMediator
   {
      
      protected var viewer:ArenaFindNumberView = new ArenaFindNumberView();
      
      protected var proxy:ArenaProxy;
      
      public var selecDay:int;
      
      public function ArenaFindNumberMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("ArenaProxy") as ArenaProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc4_:ChallengeVo = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else
         {
            selecDay = selecDay = int(param1.substr(3));
            _loc4_ = ArenaProxy.challengeVo;
            _loc3_ = int(viewer.remainData[selecDay]);
            _loc2_ = _loc4_.jjcChallengeFindBackTicket * _loc3_;
            proxy.againSure(0,"是否花费" + _loc2_ + "点券找回" + _loc3_ + "次挑战次数？").backFunction = backFunction;
         }
      }
      
      protected function backFunction() : void
      {
         proxy.getFind({"day":selecDay});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ARENA_FIND","UPDATE_FIND_NUMBER"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_ARENA_FIND":
               container.addChild(viewer);
               break;
            case "UPDATE_FIND_NUMBER":
               if(viewer.parent)
               {
                  viewer.update();
               }
               viewer.removeFromParent();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

