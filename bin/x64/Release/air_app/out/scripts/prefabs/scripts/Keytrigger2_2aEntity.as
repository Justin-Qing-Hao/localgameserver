package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import flash.display.MovieClip;
   import models.managers.ModelManager;
   import viewers.component.DialogNpcInBattle;
   
   public class Keytrigger2_2aEntity extends ComponentBase
   {
      
      private var _mc:MovieClip;
      
      public function Keytrigger2_2aEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc2_:String = "dialog";
         if(this.gameObject.objectVo && this.gameObject.objectVo.properties.hasOwnProperty("dialogAssetLink"))
         {
            _loc2_ = this.gameObject.objectVo.properties.dialogAssetLink;
         }
         var _loc1_:Class = ModelManager.getMapAssetClass(_loc2_);
         if(_loc1_)
         {
            _mc = new _loc1_();
         }
         this.gameObject.visible = false;
      }
      
      override public function SendMessage(param1:String, param2:Object) : void
      {
         super.SendMessage(param1,param2);
         if(param1 == "onPressProgress")
         {
            onPressProgress(param2);
         }
      }
      
      public function onPressProgress(param1:Object) : void
      {
         if(param1 <= 0)
         {
         }
         if(param1 >= 1)
         {
            new DialogNpcInBattle(this._mc,null,null);
         }
      }
      
      private function trigger() : void
      {
         if(deleted)
         {
            return;
         }
         this.gameObject.Destroy();
         var _loc1_:Array = this.gameObject.objectVo.properties["afterDeadTriggerNames"].split(";");
      }
   }
}

