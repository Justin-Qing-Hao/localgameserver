package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.drops.DropParamBase;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import models.managers.UserModelManager;
   import models.vo.DropVO;
   import prefabs.DropDown;
   import viewers.component.IconSprite;
   
   public class DropEntity extends ComponentBase
   {
      
      private var objectVo:ObjectVO;
      
      public function DropEntity(param1:ObjectVO)
      {
         this.objectVo = param1;
         super();
      }
      
      override public function Awake() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:ResourceVO = null;
         var _loc4_:String = null;
         super.Awake();
         if(objectVo.properties.hasOwnProperty("propId"))
         {
            _loc3_ = int(objectVo.properties["propId"]);
            if(_loc3_ > 0)
            {
               _loc1_ = GameFrame.battleModelManager.getPropResourceIdById(_loc3_);
               _loc2_ = ResourceManager.getIns().getResourceByID(_loc1_);
               _loc4_ = _loc2_.getIcon1Url();
               this.Display.addChild(new IconSprite(_loc4_));
            }
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc2_:Point = null;
         var _loc4_:DropParamBase = null;
         var _loc3_:DropVO = null;
         super.TriggerIn(param1);
         if(this.objectVo.properties.pickState == false)
         {
            this.objectVo.properties.pickState = true;
            _loc2_ = new Point(this.objectVo.x,this.objectVo.y);
            _loc4_ = new DropParamBase(this.objectVo.properties["propId"],Vector2D.weak(this.objectVo.x,this.objectVo.y + 100),_loc2_,UserModelManager.getIns().getCurretPlayerInfo().uid);
            _loc3_ = new DropVO();
            _loc3_.count = 1;
            _loc3_.type = "item";
            _loc3_.subType = this.objectVo.properties.propId;
            _loc4_.DropVo = _loc3_;
            new DropDown(null,_loc4_);
            this.gameObject.Destroy();
         }
      }
   }
}

