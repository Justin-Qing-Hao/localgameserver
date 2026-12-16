package modules.teacherDay.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.teacherDay.model.TeacherDayProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TDScoreMediator extends EventMediator
   {
      
      private var viewer:TDScoreView = new TDScoreView();
      
      private var proxy:TeacherDayProxy;
      
      private var score:int = 0;
      
      public function TDScoreMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("TeacherDayProxy") as TeacherDayProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn")
         {
            viewer.removeFromParent();
            proxy.endAnswerTeach({"score":score});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TD_SCORE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_TD_SCORE" === _loc2_)
         {
            container.addChild(viewer);
            this.score = int(param1.getBody());
            viewer.setData(this.score);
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

