package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.engine.nape.Roper;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   
   public class RopeEntity extends ComponentBase
   {
      
      private var spos:Vector2D;
      
      private var epos:Vector2D;
      
      private var objectVo:ObjectVO;
      
      private var _rope:Roper;
      
      public function RopeEntity(param1:Vector2D, param2:Vector2D, param3:ObjectVO)
      {
         this.objectVo = param3;
         this.epos = param2;
         this.spos = param1;
         super();
      }
      
      override public function Awake() : void
      {
         var _loc1_:Class = null;
         var _loc8_:String = null;
         var _loc7_:String = null;
         var _loc2_:* = null;
         var _loc4_:String = null;
         var _loc6_:AssetItem = null;
         super.Awake();
         var _loc3_:RigidBody = new RigidBody("st",spos);
         _loc3_.addCircleCollider(10,0,0);
         var _loc5_:RigidBody = new RigidBody("st",epos);
         _loc5_.addCircleCollider(10,0,0);
         _loc3_.Awake();
         _loc5_.Awake();
         if(this.objectVo.properties.sprite)
         {
            _loc8_ = objectVo.properties.sprite.split(".")[0];
            _loc7_ = objectVo.properties.sprite.split(".")[1];
            if(_loc8_ == "map")
            {
               _loc4_ = GameFrame.battleModelManager.levelInfo.Config.mapURL;
               _loc4_ = AssetsURL.getMapURL(_loc4_) + ".swf";
               _loc6_ = AssetManager.getIns().getAsset(_loc4_);
               _loc1_ = _loc6_.getClass(_loc7_) as Class;
            }
         }
         _rope = new Roper(Nape.Ins.space,_loc3_.body,_loc5_.body,this.objectVo.properties.segmentNum,this.objectVo.properties.segmentWidth,this.objectVo.properties.segmentHeight,this.objectVo.properties.segDis,_loc1_,this.objectVo.properties);
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         _rope.Destroy();
         _rope = null;
      }
   }
}

