package modules.teacherStudent.view.activity
{
   import flash.display.Sprite;
   import modules.teacherStudent.view.TSBasicMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeachMediator extends TSBasicMediator
   {
      
      private var viewer:TeachView = new TeachView();
      
      public function TeachMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               viewer.removeFromParent();
               break;
            case "btnSure":
               proxy.teach({});
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("OPEN_TEACH");
         nameList.push("UPDATE_TEACH_LEARN");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_TEACH":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_TEACH_LEARN":
               if(viewer.parent)
               {
                  viewer.update();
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

