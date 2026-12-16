package modules.teamThree.controller
{
   import com.ywxgame.controller.PasswordCmd;
   import modules.teamThree.model.TeamThreeProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TTPasswordCmd extends PasswordCmd
   {
      
      public function TTPasswordCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
      }
      
      override protected function callBack(param1:String) : void
      {
         data["pwd"] = param1;
         data["seek"] = 0;
         var _loc2_:TeamThreeProxy = facade.retrieveProxy("TeamThreeProxy") as TeamThreeProxy;
         _loc2_.enterRoom(data);
      }
   }
}

