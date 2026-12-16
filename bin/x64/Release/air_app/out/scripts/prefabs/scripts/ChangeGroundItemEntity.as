package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import nape.phys.Material;
   
   public class ChangeGroundItemEntity extends ComponentBase
   {
      
      private var objectVo:ObjectVO;
      
      private var ani:MovieClipAnimator;
      
      private var rigidbody:RigidBody;
      
      private var _manres:ManResourceVO;
      
      private var moveBody:RigidBody;
      
      private var whoTriggerTags:Array;
      
      private var _isEntering:Boolean;
      
      private var _enterTime:Number;
      
      private var stayTimes:Array;
      
      private var _enters:Array = [];
      
      private var _isTriggering:Boolean;
      
      private var mc:MovieClip;
      
      private var moveGameObject:GameObject;
      
      private var mov2:RigidBody;
      
      public function ChangeGroundItemEntity(param1:ObjectVO = null)
      {
         this.objectVo = param1;
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         ani = this.gameObject.getComponent(Animator) as MovieClipAnimator;
         this.rigidbody = this.gameObject.getComponent(RigidBody) as RigidBody;
         this._manres = ani.manres;
         this.ani.Display.visible = false;
         var _loc2_:Class = this._manres.loaderInfo.applicationDomain.getDefinition("idle") as Class;
         mc = new _loc2_();
         mc.stop();
         this.gameObject.Display.addChild(mc);
         var _loc5_:Vector2D = this.gameObject.Position.clone();
         _loc5_.x = _loc5_.x + mc.mc_body.x;
         _loc5_.y += mc.mc_body.y;
         this.moveGameObject = new GameObject();
         moveBody = new RigidBody("kc",_loc5_);
         moveBody.addBoxCollider(0,0,mc.mc_body.width,mc.mc_body.height);
         moveBody.collisionGroup = this.rigidbody.collisionGroup;
         moveBody.collisionMask = this.rigidbody.collisionMask;
         moveGameObject.addComponent(moveBody);
         moveGameObject.addComponent(new ChangeGroundMoveItemEntity(this.objectVo,this.gameObject,mc));
         moveGameObject.Awake();
         moveGameObject.start();
         var _loc1_:GameObject = new GameObject();
         var _loc3_:Vector2D = this.gameObject.Position.clone();
         _loc3_.x += mc.mc_body2.x;
         _loc3_.y += mc.mc_body2.y;
         mov2 = new RigidBody("kc",_loc3_);
         var _loc4_:Material = Material.ice();
         mov2.addBoxCollider(0,0,mc.mc_body2.width,mc.mc_body2.height,_loc4_);
         mov2.collisionGroup = this.rigidbody.collisionGroup;
         _loc1_.addComponent(mov2);
         mov2.collisionMask = this.rigidbody.collisionMask;
         _loc1_.Awake();
         _loc1_.start();
         this.rigidbody.Destroy();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Rectangle = null;
         var _loc4_:Vector2D = null;
         super.doInAdvance(param1);
         if(mov2 && this.mc.currentLabel != "openDoor")
         {
            _loc3_ = int(mc.mc_body2.width);
            _loc5_ = int(mc.mc_body2.height);
            _loc2_ = new Rectangle(-_loc3_ / 2,-_loc5_ / 2,_loc3_,_loc5_);
            mov2.setSize(_loc2_);
            _loc4_ = this.gameObject.Position.clone();
            _loc4_.x = _loc4_.x + mc.mc_body2.x;
            _loc4_.y += mc.mc_body2.y;
            mov2.position = _loc4_;
         }
      }
      
      private function toTrigger() : void
      {
         if(this._isTriggering)
         {
            return;
         }
         this._isTriggering = true;
         this.stayTimes.shift();
         this.mc.play();
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         super.OnCollisionEnter(param1);
      }
      
      private function onEnter() : void
      {
         _isEntering = true;
      }
      
      private function whoEnter(param1:GameObject) : void
      {
      }
      
      override public function OnCollisionExit(param1:Collision2D) : void
      {
         super.OnCollisionExit(param1);
      }
      
      private function whoExit(param1:GameObject) : void
      {
      }
   }
}

