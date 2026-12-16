package modules.yuanXiao.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.proxys.RequestProxy;
   
   public class YuanXiaoProxy extends RequestProxy
   {
      
      public static const NAME:String = "YuanXiaoProxy";
      
      private static var questions:Array = [];
      
      private var types:Array = ["free","item","ticket"];
      
      private var select:int = 0;
      
      public function YuanXiaoProxy(param1:String = null, param2:Object = null)
      {
         super("YuanXiaoProxy",param2);
      }
      
      public function getQuestion(param1:Object) : void
      {
         select = int(param1);
         if(hasNext == false)
         {
            sendMessage("scene.activityHandler.getYuanxiaoQuest",getQuestionBack,{});
         }
         else
         {
            sendQuestion();
         }
      }
      
      private function getQuestionBack(param1:Object) : void
      {
         questions = param1.quest;
         sendQuestion();
      }
      
      private function sendQuestion() : void
      {
         facade.sendNotification("OPEN_YUAN_ANSWER",question);
      }
      
      private function get hasNext() : Boolean
      {
         return questions.length > 0;
      }
      
      private function get question() : int
      {
         return int(questions.splice(0,1)[0]);
      }
      
      public function answer(param1:Object) : void
      {
         param1["type"] = types[select];
         sendMessage("scene.activityHandler.yuanxiaoAnswer",answerBack,param1);
      }
      
      private function answerBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE");
         facade.sendNotification("SHOW_RESULT",param1);
      }
      
      public function getReward(param1:Object) : void
      {
         param1["type"] = types[select];
         sendMessage("scene.activityHandler.getYUanxiaoReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE");
      }
      
      override public function onRemove() : void
      {
         questions.length = 0;
      }
   }
}

