package modules.teacherStudent.view.activity
{
   import flash.display.Sprite;
   import modules.teacherStudent.view.TSBasicMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LearnMediator extends TSBasicMediator
   {
      
      private var viewer:LearnView = new LearnView();
      
      public function LearnMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         switch(btnName)
         {
            case "btn_close":
               viewer.removeFromParent();
               break;
            case "btn1":
               proxy.learn({
                  "type":0,
                  "id":viewer.id
               });
               break;
            case "btn2":
               proxy.againSure(0,"确定花费" + viewer.ticket + "点券进行因材施教吗？").backFunction = function():void
               {
                  proxy.learn({
                     "type":1,
                     "id":viewer.id
                  });
               };
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("OPEN_LEARN");
         nameList.push("UPDATE_TEACH_LEARN");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_LEARN":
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

