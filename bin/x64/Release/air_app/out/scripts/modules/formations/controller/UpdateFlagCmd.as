package modules.formations.controller
{
   import com.ywxgame.controller.BasicCommand;
   import com.ywxgame.models.manager.FormationsManager;
   import models.vo.players.ItemVo;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UpdateFlagCmd extends BasicCommand
   {
      
      public function UpdateFlagCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Number = NaN;
         var _loc6_:ItemVo = null;
         var _loc4_:ItemVo = new ItemVo();
         _loc4_.buildFromObject(param1.getBody());
         var _loc2_:int = int(_loc4_.part.substr(1));
         var _loc3_:Object = FormationsManager.getIns().getDataById(_loc2_);
         if(_loc3_)
         {
            for(var _loc5_:String in _loc3_)
            {
               _loc7_ = Number(_loc5_.substr(0,1)) - 1;
               _loc6_ = _loc3_[_loc5_] as ItemVo;
               if(_loc6_.part == _loc4_.part)
               {
                  FormationsManager.getIns().removeItemVo(_loc6_);
                  FormationsManager.getIns().removeUserItemVo(_loc6_);
                  FormationsManager.getIns().addItemVo(_loc4_);
                  FormationsManager.getIns().addUserItemVo(_loc4_);
               }
            }
         }
         facade.sendNotification("UPDATE_FLAG");
         facade.sendNotification("UPDATE_NEW_FLAG",_loc4_);
      }
   }
}

