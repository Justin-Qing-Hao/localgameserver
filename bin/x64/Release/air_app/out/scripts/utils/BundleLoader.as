package utils
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class BundleLoader extends EventDispatcher
   {
      
      public static const COMPLETE:String = "loadcomplete";
      
      private var _urls:Vector.<String>;
      
      private var ass:AssetManager;
      
      private var _total:uint;
      
      private var _nowShowUrl:String;
      
      public function BundleLoader()
      {
         super();
         _urls = new Vector.<String>();
         ass = AssetManager.getIns();
      }
      
      public function add(param1:String, param2:String) : void
      {
         _urls.push(param1);
         ass.addAssets(param1,param2,null,onPreAssetsLoadComplete,onPreAssetsLoadProgress);
         ApplicationFacade.getInstance().sendNotification("nfLoadingAssets","tip");
      }
      
      protected function onPreAssetsLoadProgress(... rest) : void
      {
         var _loc3_:AssetItem = rest[3];
         if(!_nowShowUrl)
         {
            _nowShowUrl = _loc3_.url;
         }
         var _loc2_:Number = Number(rest[0]);
         if(_loc3_.url == _nowShowUrl)
         {
            rest[1] = _urls.length;
            rest[2] = _total;
            ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",rest);
         }
      }
      
      protected function onPreAssetsLoadComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         var _loc3_:int = _urls.indexOf(_loc2_.url);
         if(_loc3_ != -1)
         {
            _urls.splice(_loc3_,1);
         }
         _nowShowUrl = null;
         if(_urls.length == 0)
         {
            ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",[1,0,_total]);
            dispatchEvent(new Event("loadcomplete"));
         }
         else
         {
            ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",[1,_urls.length,_total]);
         }
      }
      
      public function start() : void
      {
         _total = _urls.length;
         ass.startLoadReadyAssets();
      }
      
      public function destroy() : void
      {
         _urls = null;
      }
   }
}

