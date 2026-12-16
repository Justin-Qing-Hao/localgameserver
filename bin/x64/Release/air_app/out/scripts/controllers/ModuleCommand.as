package controllers
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import flash.display.DisplayObject;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ModuleCommand extends SimpleCommand
   {
      
      protected var load:*;
      
      public function ModuleCommand()
      {
         super();
      }
      
      public function addChild(param1:DisplayObject) : void
      {
         getUILayer().addChild(param1);
      }
      
      public function removeChild(param1:DisplayObject) : void
      {
         if(getUILayer().contains(param1))
         {
            getUILayer().removeChild(param1);
         }
      }
      
      protected function addLoad() : void
      {
         var _loc2_:AssetItem = AssetManager.getIns().getAsset(ResourceManager.getIns().getAssetURLByName("preload"));
         var _loc1_:Class = _loc2_.loaderInfo.applicationDomain.getDefinition("load_moudule") as Class;
         load = new _loc1_();
         addChild(load);
      }
      
      protected function onProgree(... rest) : void
      {
         var _loc2_:Number = rest[0] / rest[1];
         load.txt.text = int(_loc2_ * 100) + "%";
      }
      
      public function getUILayer() : Object
      {
         var _loc1_:IMediator = facade.retrieveMediator("uilayer");
         return _loc1_.getViewComponent();
      }
      
      public function getTopLayer() : Object
      {
         var _loc1_:IMediator = facade.retrieveMediator("topLayer");
         return _loc1_.getViewComponent();
      }
      
      public function getGameLayer() : Object
      {
         var _loc1_:IMediator = facade.retrieveMediator("GameLayer");
         return _loc1_.getViewComponent();
      }
      
      public function getGame() : Object
      {
         var _loc1_:IMediator = facade.retrieveMediator("GameMediator");
         if(_loc1_)
         {
            return _loc1_.getViewComponent();
         }
         return null;
      }
   }
}

