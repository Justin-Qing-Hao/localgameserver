package prefabs.scripts.roles
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ABRectConfigVO;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.phys.HBRigidBody;
   import com.wdcgame.engine.phys.RigidBody;
   import dragonBones.Bone;
   import dragonBones.factories.BaseFactory;
   import flash.geom.Rectangle;
   import nape.geom.Vec2;
   import prefabs.scripts.ManEntity;
   
   public class ShouManEntity extends ManEntity
   {
      
      private var rigidKuan:HBRigidBody;
      
      private var _idleOffset:Vec2;
      
      private var _bigTime:Number;
      
      private var _smalled:Boolean;
      
      private var _smallHb:Vector.<ABRectConfigVO>;
      
      private var _bigHb:Vector.<ABRectConfigVO>;
      
      public function ShouManEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._idleOffset = new Vec2(0,30);
         var _loc1_:Vector.<IComponent> = this.gameObject.getComponents(RigidBody);
         if(_loc1_.length > 1)
         {
         }
         this.rigidKuan = this.gameObject.getComponent(HBRigidBody) as HBRigidBody;
         this._bigTime = 0;
         this.small();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(CurrentState == "idleCatch")
         {
            if(this.rigidKuan)
            {
               this.rigidKuan.setOffset(this._idleOffset.x,this._idleOffset.y);
            }
         }
         else
         {
            this.rigidKuan.setOffset(0,0);
         }
         this._bigTime -= param1;
         if(this._bigTime < 0)
         {
            this.small();
            this._bigTime = 0;
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc2_:ManEntity = null;
         super.OnSensorEnter(param1);
         if(param1.otherGameObject.tags.indexOf("monster") > -1)
         {
            _loc2_ = param1.otherGameObject.getComponent(ManEntity) as ManEntity;
            if(_loc2_)
            {
               _loc2_.onDamage(-10);
               if(_loc2_.otherData)
               {
                  if(_loc2_.otherData.deadEffectType == 11)
                  {
                     this.big(_loc2_.otherData.deadEffectValue);
                  }
               }
            }
         }
      }
      
      private function big(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc7_:ResourceVO = null;
         var _loc2_:BaseFactory = null;
         var _loc3_:Object = null;
         var _loc5_:ABRectConfigVO = null;
         if(!this._smalled)
         {
            return;
         }
         var _loc6_:Bone = DragonBoneAnimator(this._animator).armature.getBone("lk_layer");
         if(_loc6_)
         {
            _loc4_ = this.userVo.configVo.resourceId;
            _loc7_ = ResourceManager.getIns().getResourceByID(_loc4_);
            if(_loc7_)
            {
               _loc2_ = ManResourceManager.getIns().getResourceByURL(_loc7_.getManNormalURL()).dragonFactory;
               _loc3_ = _loc2_.getTextureDisplay("lk2");
               _loc6_.slot.display = _loc3_;
               _loc6_.slot.wdcOnUpateDisplayList();
            }
            this._bigTime += param1;
         }
         if(!this._bigHb)
         {
            this._bigHb = new Vector.<ABRectConfigVO>();
            _loc5_ = new ABRectConfigVO();
            _loc5_.rec = new Rectangle(20,-60,90,40);
            this._bigHb.push(_loc5_);
         }
         this.rigidKuan.Play(this._animator,this._bigHb);
         this._smalled = false;
      }
      
      private function small() : void
      {
         var _loc3_:int = 0;
         var _loc6_:ResourceVO = null;
         var _loc1_:BaseFactory = null;
         var _loc2_:Object = null;
         var _loc4_:ABRectConfigVO = null;
         if(this._smalled)
         {
            return;
         }
         var _loc5_:Bone = DragonBoneAnimator(this._animator).armature.getBone("lk_layer");
         if(_loc5_)
         {
            _loc3_ = this.userVo.configVo.resourceId;
            _loc6_ = ResourceManager.getIns().getResourceByID(_loc3_);
            if(_loc6_)
            {
               _loc1_ = ManResourceManager.getIns().getResourceByURL(_loc6_.getManNormalURL()).dragonFactory;
               _loc2_ = _loc1_.getTextureDisplay("lk");
               _loc5_.slot.display = _loc2_;
               _loc5_.slot.wdcOnUpateDisplayList();
            }
         }
         if(!this._smallHb)
         {
            this._smallHb = new Vector.<ABRectConfigVO>();
            _loc4_ = new ABRectConfigVO();
            _loc4_.rec = new Rectangle(20,-60,50,20);
            this._smallHb.push(_loc4_);
         }
         this.rigidKuan.Play(this._animator,this._smallHb);
         this._smalled = true;
      }
      
      override protected function toPlayHb(param1:String) : void
      {
         if(this.rigidKuan)
         {
            this.rigidKuan.advanceTime(0);
         }
      }
      
      override public function ToPlayIdle() : void
      {
         this.SetCurrentState("idleCatch");
      }
      
      override public function ToPlayRun() : void
      {
         this.SetCurrentState("runCatch");
      }
      
      override public function ToPlayWalk() : void
      {
         super.ToPlayWalk();
      }
      
      override public function ToJump() : void
      {
         super.ToJump();
      }
      
      override public function ToPlay(param1:String) : void
      {
         super.ToPlay(param1);
      }
      
      override public function SetCurrentState(param1:*) : void
      {
         super.SetCurrentState(param1);
      }
      
      override protected function setCurrentState(param1:String) : void
      {
         if(param1 == "walk" || param1 == "jumpNormal" || param1 == "jumpTwo" || param1 == "jumpDown")
         {
            param1 = "runCatch";
         }
         super.setCurrentState(param1);
      }
   }
}

