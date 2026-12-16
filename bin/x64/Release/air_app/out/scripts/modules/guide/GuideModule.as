package modules.guide
{
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.display.MovieClip;
   import flash.utils.setTimeout;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   
   public class GuideModule extends BasicModule
   {
      
      private var cartoon:MovieClip;
      
      public function GuideModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var value:String;
         var vo:ResourceVO;
         this.newDispatchEvent("event-click");
      }
      
      private function onLoadComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         cartoon = _loc2_.loaderInfo.loader.content as MovieClip;
         mainPanel.addChild(cartoon);
         cartoon.gotoAndPlay(1);
         cartoon.addFrameScript(cartoon.totalFrames - 1,overHandler);
      }
      
      private function overHandler() : void
      {
         mainPanel.visible = false;
         cartoon.stop();
         this.newDispatchEvent("event-click");
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

