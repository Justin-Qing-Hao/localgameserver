package prefabs.scripts
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import models.managers.ModelManager;
   import org.puremvc.as3.interfaces.IMediator;
   
   public class DialogTriggerEntity extends TriggerEntity
   {
      
      private var _mc:Object;
      
      public function DialogTriggerEntity(param1:ObjectVO)
      {
         super(param1);
      }
      
      override public function Awake() : void
      {
         var _loc1_:IMediator = null;
         super.Awake();
         var _loc3_:String = "dialog";
         if(this.gameObject.objectVo && this.gameObject.objectVo.properties.hasOwnProperty("dialogAssetLink"))
         {
            _loc3_ = this.gameObject.objectVo.properties.dialogAssetLink;
         }
         var _loc2_:Class = ModelManager.getMapAssetClass(_loc3_);
         if(_loc2_)
         {
            _mc = new _loc2_();
            _loc1_ = ApplicationFacade.getInstance().retrieveMediator("GameLayer");
            _loc1_.getViewComponent().addChild(_mc);
            _mc.visible = false;
         }
      }
      
      override protected function onEnter() : void
      {
         super.onEnter();
      }
      
      override protected function whoEnter(param1:GameObject) : void
      {
         super.whoEnter(param1);
         _mc.visible = true;
      }
      
      override protected function whoExit(param1:GameObject) : void
      {
         super.whoExit(param1);
         if(this._enters.length == 0)
         {
            _mc.visible = false;
         }
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(_mc && _mc.parent && _mc.parent.contains(_mc))
         {
            _mc.parent.removeChild(_mc);
         }
      }
   }
}

