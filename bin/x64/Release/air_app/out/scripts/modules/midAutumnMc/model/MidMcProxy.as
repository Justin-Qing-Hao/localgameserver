package modules.midAutumnMc.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.vo.module.MidAutumnVo;
   import modules.midAutumn.model.MidAutumnProxy;
   import modules.midAutumn.utils.MidConfigConst;
   import modules.utils.Unify;
   
   public class MidMcProxy extends MidAutumnProxy
   {
      
      public static const NAME:String = "MidMcProxy";
      
      public static var help:MidAutumnVo;
      
      private var boxData:Object;
      
      public function MidMcProxy(param1:String = null, param2:Object = null)
      {
         super("MidMcProxy",param2);
         help = Unify.vo(3,"MidAutumn");
      }
      
      override protected function boCakeBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         param1.tips = Unify.vo(param1.bcId,"MidAutumnPoints").describe;
         MidConfigConst.bcid = param1.bcId;
         MidConfigConst.points = param1.points;
         this.updateSaveData(param1);
         facade.sendNotification("BOBING_STOP");
      }
   }
}

