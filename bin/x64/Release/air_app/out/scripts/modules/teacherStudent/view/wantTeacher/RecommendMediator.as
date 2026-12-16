package modules.teacherStudent.view.wantTeacher
{
   import flash.display.Sprite;
   import modules.teacherStudent.view.TSBasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RecommendMediator extends TSBasicMediator
   {
      
      private var viewer:RecommendView = new RecommendView();
      
      public function RecommendMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.applyTeacher(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btnChange")
         {
            proxy.getRecommend({});
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("OPEN_RECOMMEND");
         nameList.push("UPDATE_RECOMMEND");
         nameList.push("UPDATE_DATA");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_RECOMMEND":
               container.addChild(viewer);
               proxy.getRecommend({});
               break;
            case "UPDATE_RECOMMEND":
               viewer.update(param1.getBody());
               break;
            case "UPDATE_DATA":
               if(viewer.parent)
               {
                  viewer.updateNum();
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

