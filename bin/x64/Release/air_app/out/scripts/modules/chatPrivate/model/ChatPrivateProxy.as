package modules.chatPrivate.model
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class ChatPrivateProxy extends RequestProxy
   {
      
      public static const NAME:String = "ChatPrivateProxy";
      
      public static const CLOSE_CHATPRI:String = "CLOSE_CHATPRI";
      
      private var _list:Array = [];
      
      private var isClose:Boolean = false;
      
      public function ChatPrivateProxy(param1:String = null, param2:Object = null)
      {
         super("ChatPrivateProxy",param2);
      }
      
      public function setMessage(param1:Object) : void
      {
         isClose = param1.hasOwnProperty("fightId");
         if(param1.contentLength > 0)
         {
            sendMessage("scene.userHandler.chat",getMessage,param1,failCallBack,failCallBack);
         }
         else
         {
            alert(0,"发送内容不能为空,请重新输入.");
         }
      }
      
      public function getMessage(param1:Object) : void
      {
         var _loc3_:LevelConfigVO = null;
         var _loc2_:String = null;
         if(param1.hasOwnProperty("fightId"))
         {
            _loc3_ = ItemVoManager.getIns().getLevelConfigVo(param1.fightId);
            if(_loc3_)
            {
               _loc2_ = Unify.tip(1089,_loc3_.name);
               _loc2_ = "<rtf>\n  <text>" + _loc2_ + "</text>\n  <sprites/>\n</rtf>";
               param1.content = _loc2_;
            }
            this.alert(0,"邀请消息已发送");
         }
         facade.sendNotification("scene.userHandler.chat",param1);
         failCallBack(null);
      }
      
      private function failCallBack(param1:Object) : void
      {
         if(isClose)
         {
            facade.sendNotification("CLOSE_CHATPRI");
         }
      }
      
      public function push(param1:Object) : void
      {
         _list.push(param1);
      }
      
      public function hasNext() : Boolean
      {
         return _list.length > 0;
      }
      
      public function getNext() : Object
      {
         return _list.splice(0,1)[0];
      }
   }
}

