package modules.chat.controller
{
   import models.managers.DateModelManager;
   import modules.chat.model.ChatProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ChatMessageCmd extends SimpleCommand
   {
      
      private var max:int = 30;
      
      private var proxy:ChatProxy;
      
      public function ChatMessageCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CHAT_MESSAGE";
         proxy = facade.retrieveProxy("ChatProxy") as ChatProxy;
         var _loc2_:Object = param1.getBody();
         pushData(proxy.all,_loc2_);
         if(_loc2_.kind == 1)
         {
            pushData(proxy.team,_loc2_);
         }
         else if(_loc2_.kind == 2)
         {
            pushData(proxy.union,_loc2_);
         }
         facade.sendNotification("SHOW_MESSAGE_ONE",_loc2_);
      }
      
      private function pushData(param1:Array, param2:Object) : void
      {
         if(Number(param2.time) > 1)
         {
            param2.time = DateModelManager.getIns().getFullDatetime(param2.time).split(" ")[1];
         }
         if(param1.length > max)
         {
            param1.splice(0,1);
         }
         param1.push(param2);
      }
      
      private function changeData(param1:Array, param2:Object) : void
      {
         var _loc3_:int = param1.indexOf(param2);
         if(_loc3_ >= 0)
         {
            param1[_loc3_].content = "内容已撤回";
            facade.sendNotification("update all chat",param1);
         }
      }
   }
}

