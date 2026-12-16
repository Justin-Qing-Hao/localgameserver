package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Bitmap;
   import prefabs.scripts.MonsterEntity;
   
   public class E904001 extends MonsterEntity
   {
      
      private var _skill2custom:Object;
      
      public function E904001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _skill2custom = this.getSkillByAc("skill2").custom;
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
         if(param1 == "skill2")
         {
            this.warn1();
            GameFrame.juggler.delayCall(this.collect1,0.33);
         }
      }
      
      private function warn1() : void
      {
         var _loc8_:int = 0;
         var _loc1_:GameObject = null;
         var _loc5_:Vector2D = null;
         var _loc3_:SkillParam = null;
         var _loc6_:String = this.userVo.Id + "_2_+skillid=" + this.getSkillByAc("skill1").id + "_skill1_3";
         var _loc7_:Vector.<GameObject> = GameObject.FindGameObjectsByName(_loc6_);
         var _loc2_:Vector2D = this.gameObject.Position.clone();
         var _loc4_:int = 300;
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc1_ = _loc7_[_loc8_];
            _loc1_.visible = false;
            _loc5_ = _loc2_.subtract(_loc1_.Position);
            _loc3_ = new SkillParam();
            _loc3_.shootAssetLink = "skill2_2";
            _loc3_.type = 2;
            _loc3_.x = 0;
            _loc3_.y = 0;
            _loc3_.arrowNum = 1;
            _loc3_.shootSpeed = 0;
            _loc3_.hasDamage = false;
            _loc3_.locatePostionType = 1;
            _loc3_.sensor = true;
            _loc3_.skillConfig = this.getSkillByAc("skill2");
            this.addSkillEntity(_loc3_,_loc1_.Position.clone(),this.GetDirection().clone(),null,0);
            _loc8_++;
         }
      }
      
      private function collect1() : void
      {
         var _loc7_:int = 0;
         var _loc2_:GameObject = null;
         var _loc11_:Vector2D = null;
         var _loc5_:RigidBody = null;
         var _loc10_:Texture = null;
         var _loc15_:GameObject = null;
         var _loc16_:* = null;
         var _loc8_:Bitmap = null;
         var _loc12_:Vector2D = null;
         var _loc1_:SkillControl = null;
         var _loc14_:SkillParam = null;
         var _loc3_:Tween = null;
         var _loc13_:String = this.userVo.Id + "_2_+skillid=" + this.getSkillByAc("skill1").id + "_skill1_3";
         var _loc6_:Vector.<GameObject> = GameObject.FindGameObjectsByName(_loc13_);
         var _loc9_:Vector2D = this.gameObject.Position.clone();
         _loc9_.x = _loc9_.x + this._skill2custom.x * this.gameObject.DirectionX;
         _loc9_.y += this._skill2custom.y;
         var _loc4_:int = int(this._skill2custom.speed);
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc2_ = _loc6_[_loc7_];
            _loc11_ = _loc9_.subtract(_loc2_.Position);
            _loc5_ = _loc2_.getComponent(RigidBody) as RigidBody;
            if(_loc5_)
            {
               _loc10_ = manRes.getTextureByName("skill3_30000");
               _loc15_ = new GameObject();
               _loc8_ = new Bitmap(_loc10_.bd);
               _loc8_.width = _loc11_.length;
               _loc8_.y -= _loc8_.height / 2;
               _loc15_.addChild(_loc8_);
               _loc15_.zSort = this.gameObject.zSort + 1;
               GameFrame.scene.addChild(_loc15_);
               _loc12_ = _loc11_.clone();
               _loc12_.normalize();
               _loc12_ = _loc12_.multiply(_loc4_);
               _loc12_ = GameFrame.normalToBodyVelocity(_loc12_.x,_loc12_.y);
               _loc5_.Velocity = _loc12_;
               _loc2_.setMaxVelocity(new Vector2D(_loc4_,0));
               _loc1_ = _loc2_.getComponent(SkillControl) as SkillControl;
               _loc1_.ResetShootTime();
               _loc1_.skill.shootSpeed = _loc4_;
               _loc1_.skill.shootTime = _loc11_.length / _loc4_;
               _loc1_.skill.rotationByVel = true;
               _loc1_.skill.shootThrough = 1;
               _loc14_ = _loc1_.skill;
               _loc14_.shootAssetLink = "skill1_2";
               _loc14_.x = _loc14_.y = 0;
               this.addSkillEntity(_loc14_,_loc2_.Position.clone(),_loc12_.clone(),null,0);
               _loc15_.Position = _loc9_.clone();
               _loc15_.rotation = _loc2_.Position.subtract(_loc9_).angle2;
               _loc15_.alpha = 0;
               _loc3_ = new Tween(_loc15_,0.3);
               _loc3_.fadeTo(1);
               GameFrame.juggler.add(_loc3_);
               GameFrame.juggler.delayCall(alpha0,0.5,_loc15_);
            }
            _loc7_++;
         }
      }
      
      override public function OnSkillPos(param1:Vector2D, param2:SkillParam) : void
      {
         var _loc3_:String = null;
         var _loc4_:Vector.<GameObject> = undefined;
         super.OnSkillPos(param1,param2);
         if(param2.shootAssetLink == "skill1_3")
         {
            _loc3_ = this.userVo.Id + "_2_+skillid=" + this.getSkillByAc("skill1").id + "_skill1_3";
            _loc4_ = GameObject.FindGameObjectsByName(_loc3_);
            if(_loc4_.length >= 6)
            {
               _loc4_[0].Destroy();
            }
         }
      }
      
      private function alpha0(param1:GameObject) : void
      {
         var g1:GameObject = param1;
         var t1:Tween = new Tween(g1,0.3);
         t1.fadeTo(0);
         t1.onComplete = function(param1:GameObject):void
         {
            param1.Destroy();
         };
         GameFrame.juggler.add(t1);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
   }
}

