package viewers.component
{
   import flash.utils.setInterval;
   import models.vo.module.ItemVoManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ProgressBarFlashMediator extends Mediator
   {
      
      public static const NAME:String = "ProgressBarFlashMediator";
      
      private var tipStringArr:Array;
      
      public function ProgressBarFlashMediator(param1:Object = null)
      {
         super("ProgressBarFlashMediator",param1);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         setInterval(showTip,5000);
      }
      
      private function showTip() : void
      {
         var _loc1_:String = null;
         if(!ItemVoManager.getIns().hasConfig("Tips"))
         {
            return;
         }
         if(!tipStringArr)
         {
            tipStringArr = ItemVoManager.getIns().getTipsContentById(93).split(";");
         }
         _loc1_ = tipStringArr[int(Math.random() * tipStringArr.length)];
         getViewComponent().updateTip(_loc1_);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfLoadingAssets","nfLoadingAssetscomplete","NF_LOADING_ASSETS_ERROR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "nfLoadingAssets":
               handLoading(param1.getBody());
               break;
            case "nfLoadingAssetscomplete":
               ProgressBarFlash(viewComponent).hide();
               break;
            case "NF_LOADING_ASSETS_ERROR":
               ProgressBarFlash(viewComponent).error(param1.getBody());
         }
      }
      
      private function handLoading(param1:Object) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:String = null;
         this.viewComponent.visible = true;
         if(param1 is String)
         {
            if(param1 == "tip")
            {
               ProgressBarFlash(viewComponent).updateTip("");
            }
            _loc2_ = String(param1);
            _loc3_ = 1;
         }
         else if(param1.hasOwnProperty("msg"))
         {
            _loc3_ = Number(param1.per);
            _loc2_ = param1.msg;
         }
         else
         {
            _loc3_ = Number(param1[0]);
            _loc2_ = "正在加载...\t(" + param1[1] + ")\t";
         }
         ProgressBarFlash(viewComponent).update(_loc3_,_loc2_);
      }
   }
}

