package modules.teacherStudent.view.myTeacher
{
   import flash.display.Sprite;
   import modules.teacherStudent.view.TSBasicMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MyTeacherMediator extends TSBasicMediator
   {
      
      private var viewer:MyTeacherView = new MyTeacherView();
      
      public function MyTeacherMediator(param1:String = null, param2:Object = null, param3:String = null)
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
         nameList.push("OPEN_MY_TEACHER");
         nameList.push("DELETE_TEACHER");
         nameList.push("UPDATE_MESSAGE");
         nameList.push("UPDATE_TEACH_LEARN");
         nameList.push("UPDATE_EFFECT");
         nameList.push("UPDATE_RED");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_MY_TEACHER":
               container.addChild(viewer);
               break;
            case "DELETE_TEACHER":
               viewer.removeFromParent();
               facade.sendNotification("OPEN_WANT_TEACHER");
               break;
            case "UPDATE_MESSAGE":
               viewer.updateMessage();
               break;
            case "UPDATE_TEACH_LEARN":
               viewer.updateLiking();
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

