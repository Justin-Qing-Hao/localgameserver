package modules.teacherStudent.view.myStudent
{
   import flash.display.Sprite;
   import modules.teacherStudent.view.TSBasicMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MyStudentMediator extends TSBasicMediator
   {
      
      private var viewer:MyStudentView = new MyStudentView();
      
      public function MyStudentMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("OPEN_MY_STUDENT");
         nameList.push("ADD_STUDENT");
         nameList.push("DELETE_STUDENT");
         nameList.push("UPDATE_POS");
         nameList.push("UPDATE_MESSAGE");
         nameList.push("UPDATE_EFFECT");
         nameList.push("UPDATE_RED");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_MY_STUDENT":
               container.addChild(viewer);
               break;
            case "ADD_STUDENT":
            case "DELETE_STUDENT":
            case "UPDATE_POS":
               viewer.updateStudent();
               break;
            case "UPDATE_MESSAGE":
               viewer.updateMessage();
               break;
            case "UPDATE_EFFECT":
               viewer.updateEffect();
               break;
            case "UPDATE_RED":
               if(viewer.parent)
               {
                  viewer.updateRed();
               }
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

