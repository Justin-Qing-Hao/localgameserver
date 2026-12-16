package modules.createRole.view
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.display.MovieClip;
   import flash.utils.setTimeout;
   import models.managers.MusicManager;
   import models.vo.module.CreateRoleVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   
   public class CartoonView extends BasicView
   {
      
      private var cartoon:MovieClip;
      
      private var vo:CreateRoleVo;
      
      public function CartoonView()
      {
         super();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:int = param1.roleId1 - 2000;
         vo = ItemVoManager.getIns().getConfigVoById(_loc2_,"CreateRole") as CreateRoleVo;
      }
      
      override protected function render() : void
      {
         var delayTime:int;
         var value:String;
         MusicManager.getIns().loadBgXinshou();
         mainPanel = addMovieClip("cartoon");
         mainPanel.gotoAndStop(1);
         delayTime = 2000;
         if(vo.id == 8)
         {
            mainPanel.gotoAndStop(2);
            delayTime = 0;
         }
         value = AssetsURL.getCartoonUrl(vo.startCartoon);
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               AssetManager.getIns().loadAsset(value,"swf",onLoadComplete);
            };
         })(),delayTime);
      }
      
      private function onLoadComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         cartoon = _loc2_.loaderInfo.loader.content as MovieClip;
         cartoon.gotoAndPlay(1);
         this.addChild(cartoon);
         cartoon.addFrameScript(cartoon.totalFrames - 1,overHandler);
      }
      
      private function overHandler() : void
      {
         cartoon.stop();
         this.newDispatchEvent("event-click");
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

