package prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import nape.space.Space;
   
   public class BuffItemEntity extends ComponentBase
   {
      
      private var objectVo:ObjectVO;
      
      private var param:Object;
      
      private var _space:Object;
      
      private var _rigid:RigidBody;
      
      private var mcAnimtor:MovieClipAnimator;
      
      private var mc:MovieClip;
      
      private var _delay:Number;
      
      private var _plays:Array;
      
      private var _stay:Number;
      
      private var useFrame:Boolean;
      
      public function BuffItemEntity(param1:ObjectVO = null)
      {
         this.objectVo = param1;
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._rigid = this.gameObject.getComponent(RigidBody) as RigidBody;
         param = JSON.parse(this.objectVo.properties.param).param;
         mcAnimtor = this.gameObject.getComponent(MovieClipAnimator) as MovieClipAnimator;
         this.useFrame = param.useFrame == 1;
         this.toRandomPos();
         if(param.type == 1)
         {
            this._space = this._rigid.body.space;
            this._rigid.body.space = null;
            if(this.mcAnimtor)
            {
               this.mcAnimtor.Pause();
            }
            this._delay = param.delay;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         super.doInAdvance(param1);
         if(this.useFrame)
         {
            param1 = 1;
         }
         if(isNaN(this._delay) == false)
         {
            this._delay -= param1;
            if(this._delay <= 0)
            {
               this._delay = NaN;
               this._plays = param.play.concat();
               this.mcAnimtor.Resume();
               this.mcAnimtor.gotoAndPlay(1);
            }
         }
         if(this._plays)
         {
            var _loc3_:* = 0;
            var _loc4_:* = this._plays[_loc3_] - param1;
            this._plays[_loc3_] = _loc4_;
            if(!useFrame)
            {
               this._plays[0] = Math.floor(this._plays[0] * 1000) / 1000;
            }
            if(this._plays[0] <= 0)
            {
               _loc2_ = this._plays.shift();
               if(this._plays.length == 2)
               {
                  this._rigid.body.space = this._space as Space;
               }
               if(this._plays.length > 0)
               {
                  _loc4_ = 0;
                  _loc3_ = this._plays[_loc4_] - _loc2_;
                  this._plays[_loc4_] = _loc3_;
               }
               else
               {
                  this._plays = null;
                  this._stay = this.param.stay;
                  this.mcAnimtor.Stop();
               }
            }
            if(this._plays)
            {
               if(this._plays.length == 3 || this._plays.length == 1)
               {
                  this._rigid.body.space = null;
               }
            }
         }
         if(isNaN(this._stay) == false)
         {
            this._stay -= param1;
            if(this._stay <= 0)
            {
               this.toRandomPos();
               this._stay = NaN;
               this._plays = this.param.play;
               this.mcAnimtor.Resume();
               this.mcAnimtor.gotoAndPlay(1);
               this._plays = param.play.concat();
            }
         }
      }
      
      private function toRandomPos() : void
      {
         var _loc2_:Array = null;
         var _loc3_:Rectangle = null;
         var _loc1_:Vector2D = null;
         if(this.param.hasOwnProperty("randomRec"))
         {
            _loc2_ = this.param.randomRec.split(",");
            _loc3_ = new Rectangle(int(_loc2_[0]),int(_loc2_[1]),int(_loc2_[2]),int(_loc2_[3]));
            _loc1_ = new Vector2D(GameFrame.battleModelManager.getRandom("buffitem") * _loc3_.width + _loc3_.x,GameFrame.battleModelManager.getRandom("buffitem") * _loc3_.height + _loc3_.y);
            this.gameObject.setPosition(_loc1_);
         }
      }
   }
}

