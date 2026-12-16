package modules.teacherDay.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TeachVo;
   import modules.utils.Unify;
   
   public class TeacherDayProxy extends RequestProxy
   {
      
      public static const NAME:String = "TeacherDayProxy";
      
      private static var titles:Array;
      
      private static var teachVo:TeachVo;
      
      public function TeacherDayProxy(param1:String = null, param2:Object = null)
      {
         super("TeacherDayProxy",param2);
      }
      
      public static function get teachGuess() : Array
      {
         var _loc1_:Array = [];
         if(titles == null)
         {
            titles = ItemVoManager.getIns().getConfigVosByKey("TeachGuess");
         }
         titles = Unify.getRandomArrayByArray(titles);
         return titles.slice(0,teach.totalTestNum);
      }
      
      public static function get teach() : TeachVo
      {
         if(teachVo == null)
         {
            teachVo = ItemVoManager.getIns().getConfigVoById(1,"Teach") as TeachVo;
         }
         return teachVo;
      }
      
      public function beginAnswerTeach(param1:Object) : void
      {
         sendMessage("scene.activityHandler.beginAnswerTeach",beginAnswerTeachBack,param1);
      }
      
      private function beginAnswerTeachBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("OPEN_TD_ANSWER");
      }
      
      public function beginAnswerTeachWithTicket(param1:Object) : void
      {
         var data:Object = param1;
         againSure(0,"确定花费" + teach.testPointTicket + "点券再答一次吗？").backFunction = (function():*
         {
            var back:Function;
            return back = function():void
            {
               sendMessage("scene.activityHandler.beginAnswerTeachWithTicket",beginAnswerTeachWithTicketBack,data);
            };
         })();
      }
      
      private function beginAnswerTeachWithTicketBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("OPEN_TD_ANSWER");
         facade.sendNotification("UPDATE_SCORE");
      }
      
      public function endAnswerTeach(param1:Object) : void
      {
         sendMessage("scene.activityHandler.endAnswerTeach",endAnswerTeachBack,param1);
      }
      
      private function endAnswerTeachBack(param1:Object) : void
      {
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_SCORE");
      }
   }
}

