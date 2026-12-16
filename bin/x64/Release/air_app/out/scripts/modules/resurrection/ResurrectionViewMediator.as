package modules.resurrection
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.frame.MediatorBase;
   
   public class ResurrectionViewMediator extends MediatorBase
   {
      
      public function ResurrectionViewMediator(param1:String, param2:Object)
      {
         super(param1,param2);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         if(!ApplicationFacade.getInstance().hasMediator("Battle"))
         {
            ApplicationFacade.getInstance().removeMediator("ResurrectionViewMediator");
         }
      }
   }
}

