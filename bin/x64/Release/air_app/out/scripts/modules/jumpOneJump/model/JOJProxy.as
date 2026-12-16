package modules.jumpOneJump.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import localjump.LocalJumpUI;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.JumpVo;
   import org.moon.WarnBar;
   
   public class JOJProxy extends RequestProxy
   {
      
      public static const NAME:String = "JOJProxy";
      
      public static var meter:int = 0;
      
      private static var _helpVo:JumpVo;
      
      public function JOJProxy(param1:String = null, param2:Object = null)
      {
         super("JOJProxy",param2);
      }
      
      public static function get helpVo() : JumpVo
      {
         if(_helpVo == null)
         {
            _helpVo = ItemVoManager.getIns().getConfigVoById(1,"Jump") as JumpVo;
         }
         return _helpVo;
      }
      
      public static function get remain() : int
      {
         return int(helpVo.freeNum - EveryDaySetting.getIns().jumpFreeNum);
      }
      
      public function start(param1:Object) : void
      {
         LocalJumpUI.begin(this,facade);
      }
      
      private function startBack(param1:Object) : void
      {
         meter = 0;
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("OPEN_JOJGAME");
      }
      
      public function startTicket(param1:Object) : void
      {
         var data:Object;
         var ticket:int;
         var id:int;
         var str:String;
         var warn:WarnBar;
         LocalJumpUI.begin(this,facade);
      }
      
      private function startTicketBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         startBack(param1);
      }
      
      public function complete(param1:Object) : void
      {
         LocalJumpUI.finish();
      }
      
      private function completeBack(param1:Object) : void
      {
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM_GAME_OVER",param1);
      }
   }
}

