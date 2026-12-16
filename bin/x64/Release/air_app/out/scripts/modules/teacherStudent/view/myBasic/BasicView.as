package modules.teacherStudent.view.myBasic
{
   import com.wdcgame.frame.ApplicationFacade;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.teacherStudent.model.TSProxy;
   
   public class BasicView extends BasicViewNumPageNextPrev
   {
      
      protected var type:int = 0;
      
      protected var proxy:TSProxy;
      
      public function BasicView(param1:int)
      {
         super();
         this.type = param1;
         proxy = ApplicationFacade.getInstance().retrieveProxy("TSProxy") as TSProxy;
      }
      
      public function setType(param1:int) : void
      {
         this.type = param1;
      }
      
      public function getType() : int
      {
         return this.type;
      }
      
      public function update() : void
      {
      }
      
      override public function dispose() : void
      {
         if(proxy != null)
         {
            proxy = null;
         }
         super.dispose();
      }
   }
}

