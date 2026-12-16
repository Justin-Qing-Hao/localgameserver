package prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.display.MovieClip;
   import flash.events.Event;
   import models.GameEvent;
   
   public class LingLongChiguo extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var mc:MovieClip;
      
      private var _screenBuff:GameObject;
      
      private var _send:Boolean;
      
      private var gradeArr:Array;
      
      private var mcs:Array = [];
      
      private var mcs2:Array = [];
      
      private var points:Array;
      
      public function LingLongChiguo()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = this.gameObject.objectVo;
         GameFrame.battleModelManager.levelInfo.addTime(this._objectVo.properties.totalTime);
         var _loc1_:MovieClipAnimator = this.gameObject.getComponent(MovieClipAnimator) as MovieClipAnimator;
         mc = _loc1_.dict[""].display;
         GameFrame.stage.addEventListener("event_chiguo_addBall",this.addBall);
         this.points = String(this._objectVo.properties.destroyByMidsDead).split(";");
      }
      
      override protected function doIn1Second() : void
      {
         var _loc2_:int = 0;
         super.doIn1Second();
         var _loc1_:Boolean = false;
         _loc2_ = 0;
         while(_loc2_ < this.points.length)
         {
            if(GameFrame.battleModelManager.getMonsterIsDeadById(this.points[_loc2_]))
            {
               this.points.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         if(this.points.length == 0)
         {
            _loc1_ = true;
         }
         if(_loc1_)
         {
            this.gameObject.Destroy();
         }
      }
      
      public function addBall(param1:GameEvent) : void
      {
         var _loc4_:int = 0;
         var _loc7_:String = null;
         var _loc5_:String = null;
         var _loc6_:AssetItem = null;
         var _loc3_:Class = null;
         var _loc8_:MovieClip = null;
         var _loc2_:Array = param1.data;
         SimpleTextLog.getIns().log2("balls=" + _loc2_);
         if(_loc2_.length == 0)
         {
            if(this.mcs.length != 0)
            {
               this.showClearAni();
               this.mcs = [];
            }
            return;
         }
         while(this.mcs.length < _loc2_.length)
         {
            _loc4_ = int(_loc2_[this.mcs.length]);
            _loc7_ = "m" + _loc4_;
            _loc5_ = GameFrame.battleModelManager.levelInfo.Config.mapURL;
            _loc5_ = AssetsURL.getMapURL(_loc5_) + ".swf";
            _loc6_ = AssetManager.getIns().getAsset(_loc5_);
            _loc3_ = _loc6_.getClass(_loc7_) as Class;
            _loc8_ = new _loc3_();
            _loc8_.mc_eff.visible = false;
            this.mc.mc_container.addChild(_loc8_);
            _loc8_.x = this.mcs.length * 26;
            this.mcs.push(_loc8_);
         }
      }
      
      private function showClearAni() : void
      {
         var _loc1_:int = 0;
         this.mcs2 = this.mcs.concat();
         _loc1_ = 0;
         while(_loc1_ < this.mcs2.length)
         {
            this.mcs2[_loc1_].mc_eff.visible = true;
            this.mcs2[_loc1_].mc_eff.gotoAndPlay(1);
            if(_loc1_ == 0)
            {
               this.mcs2[_loc1_].mc_eff.addEventListener("enterFrame",one);
            }
            _loc1_++;
         }
      }
      
      private function one(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:* = this.mcs2[0].mc_eff;
         if(_loc2_.currentFrame >= _loc2_.totalFrames)
         {
            _loc2_.removeEventListener("enterFrame",one);
            _loc3_ = int(this.mcs2.length);
            _loc4_ = _loc3_ - 1;
            while(_loc4_ >= 0)
            {
               GameFrame.juggler.delayCall(this.removeBall,0.066 * (_loc3_ - _loc4_),this.mcs2[_loc4_]);
               _loc4_--;
            }
            this.mcs2.length = 0;
         }
      }
      
      private function removeBall(param1:MovieClip) : void
      {
         if(param1.parent && param1.parent.contains(param1))
         {
            param1.parent.removeChild(param1);
         }
      }
      
      private function over() : void
      {
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         GameFrame.stage.removeEventListener("event_chiguo_addBall",this.addBall);
      }
   }
}

