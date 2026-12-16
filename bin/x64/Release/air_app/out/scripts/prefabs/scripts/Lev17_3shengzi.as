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
   
   public class Lev17_3shengzi extends ComponentBase
   {
      
      public var mc:MovieClip;
      
      private var currFrame:int;
      
      public function Lev17_3shengzi()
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
         this.currFrame = 1;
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
            this.mc.stop();
            this.gameObject.addChild(this.mc);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.mc)
         {
            this.currFrame++;
            this.mc.gotoAndStop(this.currFrame);
            if(this.currFrame >= this.mc.totalFrames)
            {
               this.currFrame = 1;
            }
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(this.mc)
         {
            this.currFrame = 1;
            this.mc.gotoAndPlay(1);
         }
      }
      
      public function Play(param1:String) : void
      {
         if(this.mc)
         {
            this.mc.gotoAndPlay(param1);
            this.currFrame = 1;
         }
      }
   }
}

