package controllers
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.text.Font;
   import flash.utils.getTimer;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.AppMediator;
   
   public class LoadBundleAssetCompleteCmd extends SimpleCommand
   {
      
      private var _pm:AppMediator;
      
      private var _type:String;
      
      public function LoadBundleAssetCompleteCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Class = null;
         var _loc2_:Number = NaN;
         var _loc4_:AssetItem = null;
         var _loc6_:AssetManager = null;
         var _loc7_:int = 0;
         _type = param1.getType();
         SimpleTextLog.getIns().log("LoadBundleAssetCompleteCmd","type=" + _type);
         if(_type == "preload")
         {
            _loc3_ = AssetManager.getIns().getClass("font","fonthk");
            Font.registerFont(_loc3_);
            _loc2_ = getTimer();
            _loc6_ = AssetManager.getIns();
            _loc4_ = _loc6_.getAssetByName("config");
            _loc7_ = 0;
            for each(var _loc5_ in _loc4_.fzDict)
            {
               _loc7_++;
            }
            Debug.Log("LoadBundleAssetCompleteCmd-parseAll",getTimer() - _loc2_,"total=" + _loc7_);
            facade.sendNotification("cmdInitGame");
            facade.sendNotification("nfLoadBundleAssetsComplete",{});
         }
      }
   }
}

