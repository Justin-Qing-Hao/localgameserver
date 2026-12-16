package prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.McClip;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import nape.space.Space;
   
   public class WindEntity extends TriggerEntity
   {
      
      private var _vel:Vector2D;
      
      private var onOff:Boolean;
      
      private var onOffParam:Object;
      
      private var whoTriggerTag:Array;
      
      private var _rigid:RigidBody;
      
      private var show_loopNum:int;
      
      private var hide_time:Number;
      
      private var _space:Object;
      
      private var mc:MovieClip;
      
      private var main:MovieClipAnimator;
      
      private var start_delay:Number;
      
      public function WindEntity(param1:ObjectVO)
      {
         super(param1);
         var _loc2_:Array = param1.properties.velocity.split(";");
         this._vel = new Vector2D(_loc2_[0],_loc2_[1]);
      }
      
      override public function Awake() : void
      {
         if(!this._objectVo)
         {
            this._objectVo = this.gameObject.objectVo;
         }
         super.Awake();
         whoTriggerTag = String(this.objectVo.properties.whoTriggerTag).split(";");
         if(this._objectVo.properties.hasOwnProperty("onOff"))
         {
            this.onOff = this._objectVo.properties.onOff;
         }
         this._rigid = this.gameObject.getComponent(RigidBody) as RigidBody;
         if(this._objectVo.properties.hasOwnProperty("onOffParam"))
         {
            this.onOffParam = JSON.parse(this._objectVo.properties.onOffParam).param;
            this._space = this._rigid.body.space;
            this.re();
            this.start_delay = this.onOffParam.start_delay;
            if(this.start_delay > 0)
            {
               gameObject.RemoveComponentClass(MovieClipAnimator);
               if(this._rigid)
               {
                  this._rigid.body.space = null;
               }
            }
            if(isNaN(start_delay))
            {
               this.start_delay = 0;
            }
            doInAdvance(0);
         }
         this.onOffParam;
      }
      
      private function re() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Number = NaN;
         var _loc2_:Array = this.onOffParam.mcRender_random;
         if(_loc2_)
         {
            _loc4_ = _loc2_.length * BattleModelManager.getIns().getRandom("wind2");
            this.addMovie(_loc2_[_loc4_]);
            this._vel.setXY(this.onOffParam.velocity_random[_loc4_][0],this.onOffParam.velocity_random[_loc4_][1]);
         }
         main = this.gameObject.getComponent(MovieClipAnimator) as MovieClipAnimator;
         this.mc = McClip(main.getClip("")).display;
         var _loc1_:Array = this.onOffParam.show_loopNum;
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc1_[_loc5_] = int(_loc1_[_loc5_]);
            _loc5_++;
         }
         if(_loc1_.length == 1)
         {
            _loc3_ = Number(_loc1_[0]);
         }
         else
         {
            _loc3_ = _loc1_[0] + BattleModelManager.getIns().getRandom("wind") * (_loc1_[1] - _loc1_[0]);
         }
         this.show_loopNum = _loc3_;
         _loc1_ = this.onOffParam.hide_time;
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc1_[_loc5_] = Number(_loc1_[_loc5_]);
            _loc5_++;
         }
         if(_loc1_.length == 1)
         {
            _loc3_ = Number(_loc1_[0]);
         }
         else
         {
            _loc3_ = _loc1_[0] + BattleModelManager.getIns().getRandom("wind") * (_loc1_[1] - _loc1_[0]);
         }
         this.hide_time = _loc3_;
         SimpleTextLog.getIns().log2("this.show_loopNum=" + this.show_loopNum,"this.hide_time=" + this.hide_time);
         if(this._rigid)
         {
            this._rigid.body.space = this._space as Space;
         }
      }
      
      private function addMovie(param1:String) : void
      {
         var _loc8_:String = param1.split(".")[0];
         var _loc7_:String = param1.split(".")[1];
         gameObject.RemoveComponentClass(MovieClipAnimator);
         var _loc5_:String = GameFrame.battleModelManager.levelInfo.Config.mapURL;
         _loc5_ = AssetsURL.getMapURL(_loc5_) + ".swf";
         var _loc6_:AssetItem = AssetManager.getIns().getAsset(_loc5_);
         var _loc3_:Class = _loc6_.getClass(_loc7_) as Class;
         var _loc2_:MovieClipAnimator = new MovieClipAnimator(null);
         _loc2_.Fps = 30;
         var _loc4_:int = 1;
         if(objectVo.properties.hasOwnProperty("mcLoop"))
         {
            if(objectVo.properties.mcLoop == false)
            {
               _loc4_ = 2;
            }
         }
         _loc2_.DirectPlay(_loc3_,_loc4_);
         if(objectVo.properties.hasOwnProperty("gotoPlayFrame"))
         {
            _loc2_.gotoAndPlay(objectVo.properties.gotoPlayFrame);
         }
         gameObject.addComponent(_loc2_);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         super.doInAdvance(param1);
         if(this.onOff)
         {
            _loc2_ = param1;
            if(this.start_delay > 0)
            {
               this.start_delay -= _loc2_;
            }
            if(start_delay > 0)
            {
               return;
            }
            if(start_delay < 0 && start_delay > -1)
            {
               this.start_delay = -1;
               this.re();
            }
            if(this.mc.currentFrame >= this.mc.totalFrames && this.show_loopNum > 0)
            {
               this.show_loopNum--;
               if(this.show_loopNum <= 0 && this.show_loopNum > -1)
               {
                  this.show_loopNum = -1;
                  this.main.Pause();
                  if(this._rigid)
                  {
                     this._rigid.body.space = null;
                  }
               }
            }
            if(this.show_loopNum == -1)
            {
               this.hide_time -= _loc2_;
               if(this.hide_time <= 0)
               {
                  if(this._rigid)
                  {
                     this._rigid.body.space = this._space as Space;
                  }
                  this.re();
                  this.main.Resume();
               }
            }
         }
      }
      
      override protected function whoEnter(param1:GameObject) : void
      {
         super.whoEnter(param1);
         var _loc3_:GameObject = param1;
         var _loc2_:CharEntity = _loc3_.getComponent(CharEntity) as CharEntity;
         if(_loc2_)
         {
            _loc2_.AddOtherVelocity(this._vel);
         }
      }
      
      override protected function whoExit(param1:GameObject) : void
      {
         super.whoExit(param1);
         var _loc3_:GameObject = param1;
         var _loc2_:CharEntity = _loc3_.getComponent(CharEntity) as CharEntity;
         if(_loc2_)
         {
            _loc2_.AddOtherVelocity(this._vel.multiply(-1));
         }
      }
   }
}

