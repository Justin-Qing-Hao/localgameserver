package viewers.container.layers
{
   import com.wdcgame.frame.MediatorBase;
   import com.wdcgame.utils.Vector2D;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionUIBattleLayerMediator extends MediatorBase
   {
      
      private var _bagPos:Vector2D;
      
      public function UnionUIBattleLayerMediator(param1:Object)
      {
         super("UnionUIBattleLayerMediator",param1);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         param1.getName();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
   }
}

