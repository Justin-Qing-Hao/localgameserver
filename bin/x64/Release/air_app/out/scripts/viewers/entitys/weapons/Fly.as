package viewers.entitys.weapons
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.BuildAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Tag;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   import nape.dynamics.InteractionFilter;
   import nape.geom.Ray;
   import nape.geom.RayResult;
   import nape.geom.Vec2;
   import nape.phys.Material;
   import prefabs.scripts.MagicWeaponEntity;
   
   public class Fly extends ComponentBase
   {
      
      private var _body:RigidBody;
      
      private var parbody:RigidBody;
      
      private var magicweapon:MagicWeaponEntity;
      
      private var _flyGa:GameObject;
      
      private var flyTime:Number;
      
      private var _cbody:RigidBody;
      
      private var _c:C;
      
      private var r2Game:GameObject;
      
      private var hh:Number = 20;
      
      private var ww:Number = 60;
      
      private var _rev:Boolean;
      
      private var collisionGroup:int;
      
      public function Fly(param1:RigidBody, param2:MagicWeaponEntity, param3:Number, param4:int)
      {
         super();
         this.collisionGroup = param4;
         this.flyTime = param3;
         this.magicweapon = param2;
         this.parbody = param1;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         GameFrame.juggler.delayCall(showSkill1_1,0.6666666666666666);
      }
      
      private function showSkill1_1() : void
      {
         if(deleted)
         {
            return;
         }
         var _loc7_:Vector2D = this.gameObject.Position.clone();
         var _loc6_:GameObject = new GameObject();
         _loc6_.zSort = this.gameObject.zSort - 1;
         var _loc5_:RigidBody = new RigidBody("kc",_loc7_);
         _loc5_.addBoxCollider(0,0,ww,hh);
         _loc5_.collisionGroup = 256;
         _loc5_.allowRotation = false;
         _loc5_.collisionMask = this.collisionGroup;
         var _loc3_:CharEntity = this.gameObject.getComponent(CharEntity) as CharEntity;
         if(_loc3_ && _loc3_.manConfig)
         {
            if(_loc3_.manConfig.moveType == 2)
            {
               _loc5_.collisionMask = 0;
            }
         }
         _loc5_.addCbTypes(CBTypes.groundType);
         var _loc4_:Material = new Material();
         _body = _loc5_;
         _loc6_.addComponent(_loc5_);
         _loc6_.tag = Tag.fly;
         _loc6_.Awake();
         _loc6_.start();
         _loc6_.data.collision = this.gameObject;
         this._flyGa = _loc6_;
         if(GameFrame.scene)
         {
            GameFrame.scene.addChild(this._flyGa);
         }
         var _loc2_:Animator = new Animator();
         var _loc1_:BuildAnimator = new BuildAnimator(_loc2_,this.magicweapon.manRes,null,null);
         _loc2_.GodAndPlay("skill1_1",1);
         this._flyGa.addComponent(_loc2_);
      }
      
      public function get body() : RigidBody
      {
         return this._body;
      }
      
      public function calVelocity(param1:Vector2D) : void
      {
         var _loc5_:InteractionFilter = null;
         if(!this.body)
         {
            return;
         }
         if(deleted)
         {
            param1.setXY(0,0);
         }
         var _loc2_:Vec2 = this.body.body.position.copy();
         _loc2_.y -= hh / 2;
         var _loc3_:Ray = new Ray(_loc2_,new Vec2(0,1));
         _loc3_.maxDistance = hh * 2;
         _loc5_ = new InteractionFilter(CollisionGroup.RAY,0x0100 | 0x0200,0,0);
         var _loc4_:RayResult = Nape.Ins.space.rayCast(_loc3_,false,_loc5_);
         if(_loc4_)
         {
            if(param1.y > 0)
            {
               param1.y = 0;
            }
         }
         if(!_loc4_)
         {
            _loc3_.origin.x = _loc2_.x - 20;
            _loc4_ = Nape.Ins.space.rayCast(_loc3_,false,_loc5_);
            if(_loc4_)
            {
               if(param1.y > 0)
               {
                  param1.y = 0;
               }
            }
            if(!_loc4_)
            {
               _loc3_.origin.x = _loc2_.x + 20;
               _loc4_ = Nape.Ins.space.rayCast(_loc3_,false,_loc5_);
               if(_loc4_)
               {
                  if(param1.y > 0)
                  {
                     param1.y = 0;
                  }
               }
            }
         }
         if(!(param1.length == 0 && this.body.Velocity.length > 2))
         {
            this._rev = false;
         }
         this.body.Velocity = param1;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:CharEntity = null;
         _loc2_ = null;
         super.doInAdvance(param1);
         if(!this.body)
         {
            return;
         }
         if(this.gameObject.deleted)
         {
            this.flyTime = 0;
         }
         if(this._rev)
         {
            this.body.Velocity = this.body.Velocity.multiply(0.78);
            if(this.body.Velocity.length < 2)
            {
               this.body.Velocity = Vector2D.zero;
               this._rev = false;
            }
         }
         if(this._body.position.y < this.parbody.position.y + hh / 2)
         {
            this._body.position = this.parbody.position.add(Vector2D.weak(0,hh / 2));
         }
         else if(this._body.position.y > this.parbody.position.y + hh / 2)
         {
            if(this.body.Velocity.y == 0)
            {
               _loc2_ = this.gameObject.getComponent(CharEntity) as CharEntity;
               if(_loc2_ && _loc2_.currentSkill && (_loc2_.currentSkill.id == 1101620 || _loc2_.currentSkill.id == 1101622 || _loc2_.currentSkill.id == 1104100 || _loc2_.currentSkill.id == 1103060))
               {
                  this.parbody.Velocity = Vector2D.zero;
               }
            }
            this._body.position = this.parbody.position.add(Vector2D.weak(0,hh / 2));
         }
         this._body.body.position.x = this.parbody.body.position.x;
         this._flyGa.scaleX = this.parbody.gameObject.scaleX;
         this.flyTime -= param1;
         if(this.flyTime <= 0)
         {
            _loc2_ = this.gameObject.getComponent(CharEntity) as CharEntity;
            this.gameObject.RemoveComponent(this);
            this.Destroy();
         }
      }
      
      override public function Destroy() : void
      {
         if(this._flyGa)
         {
            this._flyGa.Destroy();
         }
         super.Destroy();
      }
   }
}

