package prefabs
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.RopeEntity;
   
   public class Rope extends PrefabBasic
   {
      
      public function Rope(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function inInit() : void
      {
         var _loc2_:Vector2D = null;
         var _loc1_:Vector2D = null;
         super.inInit();
         _loc2_ = GameObject.FindGameObjectByName(this.objectVo.properties.startPos).Position;
         _loc1_ = GameObject.FindGameObjectByName(this.objectVo.properties.endPos).Position;
         var _loc3_:RopeEntity = new RopeEntity(_loc2_,_loc1_,this.objectVo);
         this.gameObject.addComponent(_loc3_);
      }
   }
}

