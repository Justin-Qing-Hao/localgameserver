package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.MovieClip;
   
   public class PlayMovie extends ComponentBase
   {
      
      public var mc:MovieClip;
      
      public function PlayMovie()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc2_:String = null;
         var _loc3_:AssetItem = null;
         var _loc1_:Class = null;
         super.Awake();
         var _loc7_:Animator = this.gameObject.getComponent(Animator) as Animator;
         this.gameObject.RemoveComponent(_loc7_);
         var _loc6_:ObjectVO = this.gameObject.objectVo;
         var _loc5_:String = _loc6_.properties.mcRender.split(".")[0];
         var _loc4_:String = _loc6_.properties.mcRender.split(".")[1];
         if(_loc5_ == "map")
         {
            _loc2_ = GameFrame.battleModelManager.levelInfo.Config.mapURL;
            _loc2_ = AssetsURL.getMapURL(_loc2_) + ".swf";
            _loc3_ = AssetManager.getIns().getAsset(_loc2_);
            _loc1_ = _loc3_.getClass(_loc4_) as Class;
            this.mc = new _loc1_();
            this.gameObject.addChild(this.mc);
         }
      }
      
      public function Play(param1:String) : void
      {
         if(this.mc)
         {
            this.mc.gotoAndPlay(param1);
         }
      }
   }
}

