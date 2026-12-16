package modules.teacherDay
{
   import com.ywxgame.models.manager.BagModelManager;
   import modules.BasicMediator;
   import modules.teacherDay.model.TeacherDayProxy;
   import modules.teacherDay.view.TDAnswerMediator;
   import modules.teacherDay.view.TDScoreMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeacherDayMediator extends BasicMediator
   {
      
      private var viewer:TeacherDayModule;
      
      private var proxy:TeacherDayProxy;
      
      public function TeacherDayMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as TeacherDayModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:String = BagModelManager.getIns().getHasEmptyByItemIds([TeacherDayProxy.teach.itemId]);
         if(_loc2_ == "")
         {
            if(viewer.remainCount > 0)
            {
               proxy.beginAnswerTeach({});
            }
            else
            {
               proxy.beginAnswerTeachWithTicket({});
            }
         }
         else
         {
            viewer.alert(0,_loc2_);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new TeacherDayProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new TDScoreMediator("TD_SCORE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new TDAnswerMediator("TD_ANSWER_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_shop")
         {
            proxy.openModule("shop",7);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_SCORE");
         nameList.push("UPDATE_MONEY");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_SCORE":
            case "UPDATE_MONEY":
               break;
            default:
               return;
         }
         viewer.update();
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("TeacherDayProxy");
         facade.removeMediator("TD_SCORE_MEDIATOR");
         facade.removeMediator("TD_ANSWER_MEDIATOR");
      }
   }
}

