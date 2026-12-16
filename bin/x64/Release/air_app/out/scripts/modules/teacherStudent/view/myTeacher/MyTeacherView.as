package modules.teacherStudent.view.myTeacher
{
   import modules.teacherStudent.view.myStudent.MyStudentView;
   
   public class MyTeacherView extends MyStudentView
   {
      
      public function MyTeacherView()
      {
         super();
      }
      
      override protected function initMainPanel() : void
      {
         this.type = 0;
         mainPanel = addMovieClipAt("myTeacherPanel");
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

