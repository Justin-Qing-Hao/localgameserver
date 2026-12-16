package modules.teacherStudent.view
{
   import modules.EventMediator;
   import modules.basic.BasicView;
   import modules.teacherStudent.model.TSProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TSBasicMediator extends EventMediator
   {
      
      protected var proxy:TSProxy;
      
      protected var nameList:Array = [];
      
      public function TSBasicMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         createNameList();
         super(param1,param2,param3);
         proxy = facade.retrieveProxy("TSProxy") as TSProxy;
      }
      
      protected function createNameList() : void
      {
         nameList = ["CLOSE_VIEW"];
      }
      
      override public function listNotificationInterests() : Array
      {
         return nameList;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("CLOSE_VIEW" === _loc2_)
         {
            if(facade.hasMediator("createTeam") == false)
            {
               BasicView(viewComponent).removeFromParent();
            }
         }
      }
   }
}

