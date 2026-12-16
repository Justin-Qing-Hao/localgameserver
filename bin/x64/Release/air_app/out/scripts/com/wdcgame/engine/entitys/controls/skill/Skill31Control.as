package com.wdcgame.engine.entitys.controls.skill
{
   import com.wdcgame.engine.display.BitmapClip;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.controls.PlayerControlBase;
   import com.wdcgame.engine.model.ABRectConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.Armature;
   import dragonBones.factories.NativeFactory;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import nape.dynamics.InteractionFilter;
   import nape.geom.Ray;
   import nape.geom.RayResult;
   import nape.geom.Vec2;
   
   public class Skill31Control extends SkillControl
   {
      
      private var _testAng:int;
      
      private var _playerControl:PlayerControlBase;
      
      private var _AngleMin:Number;
      
      private var _AngleMax:Number;
      
      private var _eff32:BitmapClip;
      
      private var _eff32_1:Armature;
      
      public function Skill31Control(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:int)
      {
         super(param1,param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         var _loc1_:NativeFactory = null;
         var _loc4_:int = 0;
         var _loc3_:Armature = null;
         super.Awake();
         _testAng = this.skill.arrowAngle;
         try
         {
            ani.getClip(this.effLink).smoothing = true;
         }
         catch(error:Error)
         {
         }
         ray();
         _AngleMin = skill.arrowAngleMin;
         _AngleMax = skill.arrowAngleMax;
         if(this._direction.x == -1)
         {
            _AngleMin = 180 - skill.arrowAngleMax;
            _AngleMax = 180 - skill.arrowAngleMin;
         }
         if(skill.rotationSpeed == 0)
         {
            skill.rotationSpeed = 200;
         }
         _playerControl = this.gameObject.parentGameObject.getComponent(PlayerControlBase) as PlayerControlBase;
         var _loc2_:Vector.<Texture> = this.manres.getTexturesByName(this.effLink + "_2");
         if(_loc2_.length > 0)
         {
            _eff32 = new BitmapClip(_loc2_);
            _eff32.loop = 1;
            this.gameObject.Display.addChild(_eff32);
         }
         else
         {
            _loc1_ = this.manres.DragonFactorys[0];
            _loc4_ = 0;
            while(_loc4_ < manres.ArmatureDragonArr.length)
            {
               if(manres.ArmatureDragonArr[_loc4_].indexOf(this.effLink + "_2") > -1)
               {
                  _loc1_ = manres.ArmatureDragonArr[_loc4_][0];
                  break;
               }
               _loc4_++;
            }
            _loc3_ = _loc1_.buildArmature(this.effLink + "_2");
            _eff32_1 = _loc3_;
            try
            {
               _eff32_1.animation.play();
            }
            catch(error:Error)
            {
            }
            this.gameObject.Display.addChild(_eff32_1.display as Sprite);
         }
         this._parent.onRaySkillByAwake(this.skill,{
            "direction":this._direction,
            "rotation":this.rigidbody.rotation,
            "rigid":this.rigidbody
         });
      }
      
      override protected function needSizeBodyByABConfig() : Boolean
      {
         return false;
      }
      
      private function ray() : void
      {
         var _loc9_:InteractionFilter = null;
         if(!this.rigidbody)
         {
            return;
         }
         var _loc5_:Vec2 = new Vec2(1,0);
         _loc5_.angle = this.rigidbody.rotation;
         var _loc2_:Ray = new Ray(new Vec2(this.gameObject.Position.x,this.gameObject.Position.y),_loc5_);
         var _loc4_:Number = 1200;
         if(this.skill.maxDistance > 0)
         {
            _loc4_ = this.skill.maxDistance;
         }
         _loc2_.maxDistance = _loc4_;
         if(skill.collideGround)
         {
            _loc9_ = new InteractionFilter(CollisionGroup.RAY,0x0200 | 0x0100 | 0x0400,0,0);
         }
         else
         {
            _loc9_ = new InteractionFilter(CollisionGroup.RAY,0,0,0);
         }
         var _loc6_:RayResult = Nape.Ins.space.rayCast(_loc2_,false,_loc9_);
         if(_loc6_)
         {
            _loc2_.maxDistance = _loc6_.distance;
            if(_loc2_.maxDistance < 10)
            {
               return;
            }
         }
         this.ani.Display.width = _loc2_.maxDistance;
         var _loc3_:Vector.<ABRectConfigVO> = this.getAbs();
         var _loc7_:ABRectConfigVO = _loc3_[0];
         var _loc8_:int = this.ani.Display.width;
         if(_loc8_ < 1)
         {
            _loc8_ = 1;
         }
         var _loc1_:Rectangle = _loc7_.rec.clone();
         _loc1_.width = _loc8_;
         rigidbody.setSize(_loc1_);
         var _loc10_:Vector2D = Vector2D.right;
         _loc10_ = _loc10_.multiply(_loc2_.maxDistance);
         if(_eff32)
         {
            _eff32.x = _loc10_.x;
         }
         if(_eff32_1)
         {
            _eff32_1.display.x = _loc10_.x;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(_eff32)
         {
            _eff32.advanceTime(param1);
         }
         if(_eff32_1)
         {
            _eff32_1.advanceTime(param1);
         }
         if(_playerControl)
         {
            if(_playerControl.deleted)
            {
               Destroy1();
               return;
            }
            _loc2_ = 0;
            if(_playerControl.getKeyW())
            {
               _loc2_ = -1;
            }
            else if(_playerControl.getKeyS())
            {
               _loc2_ = 1;
            }
            rotation(_loc2_,param1);
         }
         if(skill.autoRotationDir != 0)
         {
            rotation(skill.autoRotationDir,param1);
         }
         this._parent.onRaySkillBefore(this.skill,{
            "func":this.rotation,
            "time":param1
         });
         super.doInAdvance(param1);
         if(this.gameObject.flagDelete || !this.rigidbody)
         {
            return;
         }
         ray();
         this._parent.onRaySkill(this.skill,{
            "direction":this._direction,
            "rotation":this.rigidbody.rotation,
            "rigid":this.rigidbody
         });
      }
      
      private function rotation(param1:int, param2:Number) : void
      {
         if(!rigidbody)
         {
            return;
         }
         var _loc3_:Number = MathUtils.hudu2JiaoDu(this.rigidbody.rotation);
         if(param1 < 0)
         {
            if(this._direction.x == 1)
            {
               if(_loc3_ > _AngleMin)
               {
                  this.rigidbody.rotation -= MathUtils.jiaoDu2Hudu(this.skill.rotationSpeed * param2);
               }
            }
            else if(this._direction.x == -1)
            {
               if(_loc3_ < _AngleMax)
               {
                  this.rigidbody.rotation += MathUtils.jiaoDu2Hudu(this.skill.rotationSpeed * param2);
               }
            }
         }
         else if(param1 > 0)
         {
            if(this._direction.x == 1)
            {
               if(_loc3_ < _AngleMax)
               {
                  this.rigidbody.rotation += MathUtils.jiaoDu2Hudu(this.skill.rotationSpeed * param2) * this._direction.x;
               }
            }
            else if(this._direction.x == -1)
            {
               if(_loc3_ > _AngleMin)
               {
                  this.rigidbody.rotation -= MathUtils.jiaoDu2Hudu(this.skill.rotationSpeed * param2);
               }
            }
         }
      }
      
      override protected function Destroy1() : void
      {
         super.Destroy1();
         this._parent.onRaySkillDestroy(this.skill);
      }
   }
}

