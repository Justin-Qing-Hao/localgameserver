package modules.starMaze
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MazeDungeonMapViewMediator extends Mediator
   {
      
      public function MazeDungeonMapViewMediator(param1:Object = null)
      {
         super("MazeDungeonMapViewMediator",param1);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("NF_MazeDungeon_GO_TO" === _loc2_)
         {
            this.getViewComponent().onGoto(param1.getBody());
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NF_MazeDungeon_GO_TO"];
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         this.getViewComponent().Destroy();
      }
   }
}

