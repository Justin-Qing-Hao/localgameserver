package modules.midAutumnPt.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.proxys.RequestProxy;
   import models.vo.module.MidAutumnVo;
   import modules.utils.Unify;
   
   public class MidAutPtProxy extends RequestProxy
   {
      
      public static const NAME:String = "MidAutPtProxy";
      
      public static var help:MidAutumnVo;
      
      private var boxData:Object;
      
      public function MidAutPtProxy(param1:String = null, param2:Object = null)
      {
         super("MidAutPtProxy",param2);
         help = Unify.vo(2,"MidAutumn");
      }
      
      public function start(param1:*) : void
      {
         sendMessage("scene.activityHandler.beginPuzzle",startBack,param1);
      }
      
      public function startBack(param1:*) : void
      {
         this.updateSaveData(param1);
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("OPEN_MID_PUZZLE");
      }
      
      public function complete(param1:Object) : void
      {
         sendMessage("scene.activityHandler.endPuzzle",completeBack,param1);
      }
      
      private function completeBack(param1:Object) : void
      {
         this.boxData = param1;
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("OPEN_BOX",param1);
      }
      
      public function openBoxShowItem() : void
      {
         this.updateSaveData(this.boxData);
      }
   }
}

