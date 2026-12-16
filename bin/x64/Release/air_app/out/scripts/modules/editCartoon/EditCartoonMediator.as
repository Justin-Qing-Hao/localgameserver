package modules.editCartoon
{
   import modules.BasicMediator;
   import modules.editCartoon.view.EditControlMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class EditCartoonMediator extends BasicMediator
   {
      
      public static const CONTROL_VIEW:String = "CONTROL_VIEW";
      
      public static const OPEN_CONTROL_VIEW:String = "OPEN_CONTROL_VIEW";
      
      private var viewer:EditCartoonModule;
      
      public function EditCartoonMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as EditCartoonModule;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new EditControlMediator("CONTROL_VIEW",viewComponent,moduleName));
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_EDIT_CARTOON"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_EDIT_CARTOON" === _loc2_)
         {
            facade.sendNotification("OPEN_CONTROL_VIEW",param1.getBody());
         }
      }
   }
}

