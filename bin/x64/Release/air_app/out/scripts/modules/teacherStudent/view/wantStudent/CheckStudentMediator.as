package modules.teacherStudent.view.wantStudent
{
   import flash.display.Sprite;
   import modules.teacherStudent.view.TSBasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CheckStudentMediator extends TSBasicMediator
   {
      
      private var viewer:CheckStudentView = new CheckStudentView();
      
      public function CheckStudentMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.doApplyStudent(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btnAll")
         {
            proxy.doApplyStudent({
               "targetId":0,
               "isAgree":false
            });
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("OPEN_CHECK_STUDENT");
         nameList.push("UPDATE_CHECK_STUDENT");
         nameList.push("REMOVE_CHECK_STUDENT");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_CHECK_STUDENT":
               container.addChild(viewer);
               proxy.studentList({});
               break;
            case "UPDATE_CHECK_STUDENT":
               if(viewer.parent)
               {
                  viewer.update(param1.getBody());
               }
               break;
            case "REMOVE_CHECK_STUDENT":
               viewer.removeUser(param1.getBody());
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

