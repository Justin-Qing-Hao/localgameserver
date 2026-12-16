package modules.buffScene.view
{
   import com.wdcgame.engine.model.ResourceVO;
   import com.ywxgame.models.vo.BuffServerVo;
   import flash.events.MouseEvent;
   import models.vo.BuffSceneConfigVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class BuffIconView extends BasicView
   {
      
      private var serverVo:BuffServerVo;
      
      private var configVo:BuffSceneConfigVo;
      
      private var iconLoad:IconLoad;
      
      public function BuffIconView(param1:Object)
      {
         serverVo = param1 as BuffServerVo;
         configVo = ItemVoManager.getIns().getConfigVoById(serverVo.buffId,"BuffScene") as BuffSceneConfigVo;
         super();
      }
      
      override protected function render() : void
      {
         var _loc1_:ResourceVO = ItemVoManager.getIns().getResourceVo(configVo.resourceId);
         iconLoad = new IconLoad();
         this.addChild(iconLoad);
         iconLoad.load(iconLoad.getIconUrl(_loc1_.icon2),0,0,0.56,0.56);
         iconLoad.addEventListener("mouseOver",onTips);
      }
      
      protected function onTips(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:String = null;
         var _loc5_:Array = null;
         if(configVo.isParameter)
         {
            _loc4_ = serverVo.buffValue;
            _loc2_ = serverVo.retime;
            _loc5_ = Unify.getArrayByStringAndLabels(configVo.describe,["{Effect}","{time}"]);
            _loc4_ = _loc4_ == "0" ? "" : _loc4_;
            _loc3_ = _loc5_[0] + _loc4_ + _loc5_[1] + _loc2_;
         }
         else
         {
            _loc3_ = configVo.describe;
         }
         TipsManager.getIns().showSimple(_loc3_,iconLoad);
      }
      
      override public function dispose() : void
      {
         TipsManager.getIns().removeTips();
         if(iconLoad)
         {
            iconLoad.removeFromParent(true);
            iconLoad.removeEventListener("mouseOver",onTips);
            iconLoad = null;
            serverVo = null;
            configVo = null;
         }
      }
   }
}

