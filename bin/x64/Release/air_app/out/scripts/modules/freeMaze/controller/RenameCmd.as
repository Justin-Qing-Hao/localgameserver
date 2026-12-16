package modules.freeMaze.controller
{
   import com.ywxgame.controller.BasicUICommand;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.utils.FMUnify;
   import org.moon.sun.McPassword;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RenameCmd extends BasicUICommand
   {
      
      private var oldName:String;
      
      public function RenameCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         oldName = FMConst.mazeName;
         this.createMazeName();
      }
      
      private function createMazeName() : void
      {
         var _loc1_:McPassword = new McPassword("修改迷宫名字！(字数10个限制)");
         _loc1_.addBtnCancel();
         _loc1_.backFunction = onSetNameComplete;
         this.addChild(_loc1_);
         _loc1_.setTxtInput(oldName);
      }
      
      private function onSetNameComplete(param1:String) : void
      {
         FMConst.mazeName = param1;
         var _loc2_:Object = FMUnify.localData.readData;
         var _loc3_:Object = _loc2_[oldName];
         if(_loc3_)
         {
            _loc2_[param1] = _loc3_;
         }
      }
   }
}

