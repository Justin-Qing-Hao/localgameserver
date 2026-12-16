package controllers.createModule
{
   import models.vo.module.FriendVo;
   import modules.BasicMediator;
   import modules.chatPrivate.model.ChatPrivateProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CreateChatPrivateCmd extends SimpleCommand
   {
      
      public function CreateChatPrivateCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:BasicMediator = null;
         "CMD_CREATE_CHAT_PRIVATE";
         var _loc2_:String = "chatPrivate";
         if(facade.hasMediator(_loc2_))
         {
            _loc7_ = facade.retrieveMediator(_loc2_) as BasicMediator;
            _loc7_.removeMySelf();
         }
         var _loc5_:Object = param1.getBody();
         var _loc6_:FriendVo = new FriendVo();
         var _loc3_:Object = null;
         if(_loc5_.hasOwnProperty("otherName"))
         {
            _loc6_.uid = _loc5_.targetId;
            _loc6_.name = _loc5_.otherName;
            _loc6_.charId = _loc5_.otherCharId;
            _loc3_ = _loc5_;
         }
         else
         {
            _loc6_.uid = _loc5_.uid;
            _loc6_.name = _loc5_.name;
            _loc6_.charId = _loc5_.charId;
         }
         var _loc4_:ChatPrivateProxy = facade.retrieveProxy("ChatPrivateProxy") as ChatPrivateProxy;
         _loc4_.push(_loc6_);
         facade.sendNotification("CMD_CREATE_MODULE",_loc3_,_loc2_);
      }
   }
}

