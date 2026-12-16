package modules.petBadge
{
   import modules.BasicMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetBadgeMediator extends BasicMediator
   {
      
      private var viewer:PetBadgeModule;
      
      public function PetBadgeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as PetBadgeModule;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         facade.sendNotification("UPDATE_PET_BADGE");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

