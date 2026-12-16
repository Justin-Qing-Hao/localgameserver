package modules.battleEntry
{
   import modules.BasicMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BattleEntryMediator extends BasicMediator
   {
      
      private var viewer:BattleEntryModule;
      
      public function BattleEntryMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as BattleEntryModule;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return nameList;
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         switch(param1)
         {
            case "btn_keyset":
            case "btn_keyset":
            case "btn_enter":
            case "btn_createTeam":
            case "btn_teamList":
            case "btn_add":
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

