package modules.teacherStudent
{
   import com.ywxgame.models.manager.TSManager;
   import flash.utils.setTimeout;
   import modules.BasicMediator;
   import modules.teacherStudent.model.TSProxy;
   import modules.teacherStudent.view.activity.BossMediator;
   import modules.teacherStudent.view.activity.LearnMediator;
   import modules.teacherStudent.view.activity.TeachMediator;
   import modules.teacherStudent.view.myStudent.MyStudentMediator;
   import modules.teacherStudent.view.myTeacher.MyTeacherMediator;
   import modules.teacherStudent.view.wantReward.ChushiRewardMediator;
   import modules.teacherStudent.view.wantReward.LevelRewardMediator;
   import modules.teacherStudent.view.wantStudent.CheckStudentMediator;
   import modules.teacherStudent.view.wantStudent.WantStudentMediator;
   import modules.teacherStudent.view.wantTeacher.RecommendMediator;
   import modules.teacherStudent.view.wantTeacher.WantTeacherMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeacherStudentMediator extends BasicMediator
   {
      
      private var viewer:TeacherStudentModule;
      
      private var proxy:TSProxy;
      
      public function TeacherStudentMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as TeacherStudentModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         switch(int(param1.data))
         {
            case 0:
               if(TSManager.getIns().hasTeacher)
               {
                  facade.sendNotification("OPEN_MY_TEACHER");
               }
               else
               {
                  facade.sendNotification("OPEN_WANT_TEACHER");
               }
               break;
            case 1:
               facade.sendNotification("OPEN_MY_STUDENT");
               break;
            case 2:
               facade.sendNotification("OPEN_WANT_STUDENT");
         }
         viewer.setHeightIndex();
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new TSProxy("TSProxy");
         facade.registerProxy(proxy);
         facade.registerMediator(new WantTeacherMediator("WANT_TEACHER_MEDIATOR",viewer,moduleName));
         facade.registerMediator(new RecommendMediator("RECOMMEND_MEDIATOR",viewer,moduleName));
         facade.registerMediator(new MyTeacherMediator("MY_TEACHER_MEDIATOR",viewer,moduleName));
         facade.registerMediator(new MyStudentMediator("MY_STUDENT_MEDIATOR",viewer,moduleName));
         facade.registerMediator(new CheckStudentMediator("SH_STUDENT_MEDIATOR",viewer,moduleName));
         facade.registerMediator(new WantStudentMediator("WANT_STUDENT_MEDIATOR",viewer,moduleName));
         facade.registerMediator(new ChushiRewardMediator("CHUSHI_REWARD_MEDIATOR",viewer,moduleName));
         facade.registerMediator(new LevelRewardMediator("LEVEL_REWARD_MEDIATOR",viewer,moduleName));
         facade.registerMediator(new TeachMediator("TEACH_MEDIATOR",viewer,moduleName));
         facade.registerMediator(new LearnMediator("LEARN_MEDIATOR",viewer,moduleName));
         facade.registerMediator(new BossMediator("BOSS_MEDIATOR",viewer,moduleName));
         this.request();
      }
      
      private function request() : void
      {
         viewer.visible = false;
         proxy.getInfo({});
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "INIT_INFO":
               viewer.visible = true;
               setTimeout(viewer.initView,200);
               break;
            case "DELETE_STUDENT":
               if(TSManager.getIns().hasStudent == false)
               {
                  viewer.closeMyStudent();
               }
               break;
            case "UPDATE_RED":
               setTimeout(viewer.updateRed,200);
               break;
            case "onPrepareCreateOnlineCopy":
               this.removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["INIT_INFO","DELETE_STUDENT","UPDATE_RED","onPrepareCreateOnlineCopy"];
      }
      
      private function get view() : TeacherStudentModule
      {
         return viewer;
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("TSProxy");
         facade.removeMediator("WANT_TEACHER_MEDIATOR");
         facade.removeMediator("RECOMMEND_MEDIATOR");
         facade.removeMediator("MY_TEACHER_MEDIATOR");
         facade.removeMediator("MY_STUDENT_MEDIATOR");
         facade.removeMediator("SH_STUDENT_MEDIATOR");
         facade.removeMediator("WANT_STUDENT_MEDIATOR");
         facade.removeMediator("LEVEL_REWARD_MEDIATOR");
         facade.removeMediator("LEARN_MEDIATOR");
         facade.removeMediator("CHUSHI_REWARD_MEDIATOR");
         facade.removeMediator("TEACH_MEDIATOR");
         facade.removeMediator("LEARN_MEDIATOR");
         facade.removeMediator("BOSS_MEDIATOR");
      }
   }
}

