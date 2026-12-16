package controllers
{
   import com.wdcgame.net.vo.AssetVO;
   import flash.events.Event;
   import models.constants.Const;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import utils.BundleLoader;
   import viewers.AppMediator;
   
   public class LoadBundleAssetCmd extends SimpleCommand
   {
      
      private var _pm:AppMediator;
      
      private var _type:String;
      
      public function LoadBundleAssetCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:int = 0;
         var _loc3_:AssetVO = null;
         _type = param1.getType();
         var _loc2_:Vector.<AssetVO> = param1.getBody() as Vector.<AssetVO>;
         var _loc4_:BundleLoader = new BundleLoader();
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc5_];
            _loc4_.add(_loc3_.url,_loc3_.type);
            _loc5_++;
         }
         _loc4_.addEventListener("loadcomplete",onc);
         _loc4_.start();
      }
      
      protected function onc(param1:Event) : void
      {
         facade.sendNotification(Const.CMD_LOAD_BUNDLE_ASSETS_COMPLETE,null,_type);
      }
   }
}

