package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.frame.ApplicationFacade;
   import flash.display.Shape;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Rectangle;
   
   public class NpcEntity extends ComponentBase
   {
      
      private var userVo:UserVOBase;
      
      public function NpcEntity(param1:UserVOBase)
      {
         this.userVo = param1;
         super();
      }
      
      override public function Awake() : void
      {
         var _loc1_:Shape = null;
         var _loc2_:Rectangle = null;
         super.Awake();
         var _loc3_:Boolean = true;
         if(this.gameObject.objectVo.properties.hasOwnProperty("mouseEnabled"))
         {
            _loc3_ = Boolean(this.gameObject.objectVo.properties["mouseEnabled"]);
         }
         if(_loc3_)
         {
            this.gameObject.buttonMode = true;
            this.gameObject.useHandCursor = true;
            this.gameObject.addEventListener("click",onClick);
            this.gameObject.addEventListener("mouseOver",onOver);
            this.gameObject.addEventListener("mouseOut",onOut);
            _loc1_ = new Shape();
            this.gameObject.addChild(_loc1_);
            _loc2_ = this.gameObject.getBounds(null);
            _loc1_.graphics.beginFill(0,0);
            _loc1_.graphics.drawRect(_loc2_.x,_loc2_.y,_loc2_.width,_loc2_.height);
            _loc1_.graphics.endFill();
         }
         else
         {
            this.gameObject.mouseEnabled = this.gameObject.mouseChildren = _loc3_;
         }
         this.updateEnabled = false;
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         this.gameObject.filters = [new ColorMatrixFilter([1,0,0,0,40,0,1,0,0,40,0,0,1,0,40,0,0,0,1,0])];
      }
      
      protected function onOut(param1:MouseEvent) : void
      {
         this.gameObject.filters = null;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdClickNpc",this.userVo.configVo);
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         this.gameObject.removeEventListener("click",onClick);
         this.userVo = null;
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(this.gameObject.active)
         {
            this.onClick(null);
         }
      }
   }
}

