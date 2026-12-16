package modules.teacherStudent.view.myStudent
{
   import com.ywxgame.models.manager.TSManager;
   import flash.display.MovieClip;
   import modules.basic.BasicView;
   import modules.teacherStudent.view.myBasic.LogView;
   import modules.teacherStudent.view.myBasic.MessageView;
   import modules.teacherStudent.view.myBasic.StudentView;
   import modules.teacherStudent.view.myBasic.TeacherView;
   import modules.teacherStudent.view.myTeacher.MyTeacherView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class MyStudentView extends BasicView
   {
      
      protected var logView:LogView;
      
      protected var messageView:MessageView;
      
      protected var studentView:StudentView;
      
      protected var teacherView:TeacherView;
      
      protected var type:int;
      
      protected var tabbar:McTabBar;
      
      public function MyStudentView()
      {
         super();
      }
      
      protected function initMainPanel() : void
      {
         this.type = 1;
         mainPanel = addMovieClipAt("myStudentPanel");
      }
      
      override protected function render() : void
      {
         this.initMainPanel();
         super.render();
         this.initView();
         tabbar = getMcTabBar(["btn_1","btn_2","btn_3","btn_4"]);
         tabbar.tabbarIndex = 0;
         updateRed();
      }
      
      public function updateRed() : void
      {
         var _loc1_:MovieClip = tabbar.getMcButtonByIndex(2).buttonmc;
         if(_loc1_.red)
         {
            _loc1_.removeChild(_loc1_.red);
            _loc1_.red = null;
         }
         if(TSManager.getIns().getRedNote(myType))
         {
            _loc1_.red = Unify.redSprite;
            _loc1_.addChild(_loc1_.red);
         }
      }
      
      public function get myType() : String
      {
         var _loc2_:Array = ["myTeacher","myStudent"];
         return this is MyTeacherView ? _loc2_[0] : _loc2_[1];
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         logView.removeFromParent();
         messageView.removeFromParent();
         studentView.removeFromParent();
         teacherView.removeFromParent();
         switch(tabbar.tabbarIndex)
         {
            case 0:
               mainPanel.addChildAt(teacherView,0);
               break;
            case 1:
               mainPanel.addChildAt(studentView,0);
               break;
            case 2:
               mainPanel.addChildAt(messageView,0);
               TSManager.getIns().setRedNote(myType);
               break;
            case 3:
               mainPanel.addChildAt(logView,0);
               logView.update();
         }
      }
      
      protected function initView() : void
      {
         logView = new LogView(this.type);
         logView.setModuleName(this.moduleName);
         logView.newAddEventListener("event-click",this.onClick);
         messageView = new MessageView(this.type);
         messageView.setModuleName(this.moduleName);
         messageView.newAddEventListener("event-click",this.onClick);
         studentView = new StudentView(this.type);
         studentView.setModuleName(this.moduleName);
         studentView.newAddEventListener("event-click",this.onClick);
         teacherView = new TeacherView(this.type);
         teacherView.setModuleName(this.moduleName);
         teacherView.newAddEventListener("event-click",this.onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      public function updateStudent() : void
      {
         if(studentView)
         {
            studentView.update();
         }
      }
      
      public function updateMessage() : void
      {
         if(messageView)
         {
            messageView.update();
         }
      }
      
      public function updateEffect() : void
      {
         if(teacherView)
         {
            teacherView.updateEffect();
         }
      }
      
      public function updateLiking() : void
      {
         if(teacherView)
         {
            teacherView.updateLiking();
         }
         this.updateStudent();
      }
      
      override public function dispose() : void
      {
         if(teacherView)
         {
            teacherView.dispose();
            teacherView = null;
         }
         super.dispose();
      }
   }
}

