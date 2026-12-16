package viewers.container.uis
{
   import com.wdcgame.frame.MediatorBase;
   
   public class FriendOptionViewerMediator extends MediatorBase
   {
      
      public static const NAME:String = "FriendOptionViewerMediator";
      
      public function FriendOptionViewerMediator(param1:Object)
      {
         super("FriendOptionViewerMediator",param1);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

