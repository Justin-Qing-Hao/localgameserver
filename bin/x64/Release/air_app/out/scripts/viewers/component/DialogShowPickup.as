package viewers.component
{
   import com.wdcgame.engine.display.MovieButton;
   import com.wdcgame.frame.ApplicationFacade;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.net.SharedObject;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.managers.ModelManager;
   import viewers.container.layers.BattleTopLayer;
   import viewers.container.layers.BattleTopLayerMediator;
   
   public class DialogShowPickup extends Sprite
   {
      
      private var _nowMc:MovieClip;
      
      private var so:SharedObject;
      
      private var mb4:MovieButton;
      
      private var mb3:MovieButton;
      
      private var mb2:MovieButton;
      
      private var mb1:MovieButton;
      
      private var callBack:Function;
      
      private var callBackParam:*;
      
      private var keycode:uint;
      
      private var cancelCallBack:Function;
      
      public function DialogShowPickup(param1:Function, param2:*, param3:Function)
      {
         var _loc7_:BattleTopLayerMediator = null;
         var _loc4_:BattleTopLayer = null;
         super();
         this.cancelCallBack = param3;
         this.keycode = keycode;
         this.callBackParam = param2;
         this.callBack = param1;
         var _loc5_:Class = ModelManager.getMissionClass("dialog_nooPickup");
         this.so = SharedObject.getLocal("pickup");
         var _loc6_:Object = this.so.data;
         if(_loc6_.date != DateModelManager.getIns().getFullDate())
         {
            _nowMc = new _loc5_();
            _nowMc.btn_noshow.visible = true;
            _nowMc.btn_show.visible = false;
            mb1 = new MovieButton(_nowMc.btn_show,onBtnShow);
            mb2 = new MovieButton(_nowMc.btn_noshow,onBtnNoShow);
            mb3 = new MovieButton(_nowMc.btn_ok,onBtnOk);
            mb4 = new MovieButton(_nowMc.btn_cancel,onBtnCancel);
            _nowMc.btn_show.buttonMode = true;
            _nowMc.btn_noshow.buttonMode = true;
            _nowMc.btn_ok.buttonMode = true;
            _nowMc.btn_cancel.buttonMode = true;
            _loc7_ = ApplicationFacade.getInstance().retrieveMediator("UIBattleTopLayer") as BattleTopLayerMediator;
            _loc4_ = _loc7_.getViewComponent() as BattleTopLayer;
            _loc4_.addChild(this);
            this.addChild(_nowMc);
            this.x = 940 / 2;
            this.y = 590 / 2;
            if(GameData.stage)
            {
               GameData.stage.addEventListener("keyDown",this.onKeyDown);
            }
         }
      }
      
      protected function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 87)
         {
            this.onBtnOk(null);
         }
         else if(param1.keyCode == 70)
         {
            this.onBtnCancel(null);
         }
      }
      
      private function onBtnCancel(param1:MouseEvent) : void
      {
         this.destroy();
         this.cancelCallBack && this.cancelCallBack();
      }
      
      private function onBtnOk(param1:MouseEvent) : void
      {
         this.destroy();
         this.callBack && this.callBack(this.callBackParam);
      }
      
      protected function onBtnShow(param1:MouseEvent) : void
      {
         _nowMc.btn_show.visible = false;
         _nowMc.btn_noshow.visible = true;
         try
         {
            delete this.so.data["date"];
            this.so.flush();
         }
         catch(error:Error)
         {
         }
      }
      
      protected function onBtnNoShow(param1:MouseEvent) : void
      {
         _nowMc.btn_show.visible = true;
         _nowMc.btn_noshow.visible = false;
         try
         {
            this.so.data["date"] = DateModelManager.getIns().getFullDate();
            this.so.flush();
         }
         catch(error:Error)
         {
         }
      }
      
      public function destroy() : void
      {
         if(!mb1)
         {
            return;
         }
         mb1.Destroy();
         mb2.Destroy();
         mb3.Destroy();
         mb4.Destroy();
         mb1 = null;
         mb2 = null;
         mb3 = null;
         mb4 = null;
         _nowMc = null;
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         if(GameData.stage)
         {
            GameData.stage.removeEventListener("keyDown",this.onKeyDown);
         }
      }
   }
}

