package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.Armature;
   import dragonBones.factories.BaseFactory;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E901902 extends MonsterEntity
   {
      
      private var mc_skill2_3Ani:DragonBoneAnimator;
      
      private var skill2_2Ga:GameObject;
      
      private var _lockMans:Array = [];
      
      private var lianGa:GameObject;
      
      private var _last:String;
      
      public function E901902(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc4_:String = null;
         var _loc1_:BaseFactory = null;
         var _loc2_:Armature = null;
         var _loc3_:DragonBoneAnimator = null;
         super.Awake();
         if(manConfig)
         {
            _loc4_ = ResourceManager.getIns().getResourceByID(manConfig.resourceId).getManNormalURL();
            _loc1_ = ManResourceManager.getIns().getResourceByURL(_loc4_).dragonFactory;
            _loc2_ = _loc1_.buildArmature("mc_skill2_3");
            _loc3_ = new DragonBoneAnimator();
            DragonBoneAnimator(_loc3_).addArmature(_loc2_);
            this.mc_skill2_3Ani = _loc3_;
         }
      }
      
      override public function get CanSwitchAction() : Boolean
      {
         return CurrentState != "skill4";
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc10_:int = 0;
         var _loc9_:ManEntity = null;
         var _loc2_:Vector2D = null;
         var _loc6_:int = 0;
         var _loc8_:Vector2D = null;
         var _loc4_:Number = NaN;
         super.doInAdvance(param1);
         if(_last == "skill4" && CurrentState != "skill4")
         {
            CanAI = true;
            _last = null;
         }
         if(_last == null && CurrentState == "skill4")
         {
            _last = "skill4";
         }
         if(this.skill2_2Ga)
         {
            _loc3_ = 0;
            _loc7_ = 0;
            _loc5_ = 180;
            _loc10_ = 0;
            while(_loc10_ < this._lockMans.length)
            {
               _loc9_ = this._lockMans[_loc10_] as ManEntity;
               if(this.skill2_2Ga.deleted)
               {
                  _loc9_.isVelocityRightZero = false;
                  _loc9_.isVelocityLeftZero = false;
                  _loc9_.CanAI = true;
                  _loc9_.StartCurrentAI();
                  _loc9_.isOnlyCanWalk = false;
                  BuffManager.getIns().removeEntityBuffByBuffId(_loc9_,[99001401]);
               }
               else
               {
                  if(_loc9_.isDie)
                  {
                     BuffManager.getIns().removeEntityBuffByBuffId(_loc9_,[99001401]);
                     this._lockMans.splice(_loc10_,1);
                     break;
                  }
                  _loc2_ = _loc9_.gameObject.Position.subtract(this.skill2_2Ga.Position);
                  _loc6_ = _loc2_.length;
                  _loc9_.isVelocityLeftZero = _loc9_.isVelocityRightZero = false;
                  _loc7_ = Math.abs(_loc6_);
                  if(_loc6_ >= _loc5_)
                  {
                     _loc8_ = _loc9_.GetPosition();
                     if(_loc9_.GetDirection().x == 1)
                     {
                        _loc9_.isVelocityRightZero = true;
                     }
                     else
                     {
                        _loc9_.isVelocityLeftZero = true;
                     }
                     _loc2_.length = _loc5_;
                     _loc8_.x = skill2_2Ga.Position.x + _loc2_.x;
                     if(_loc8_.x < 60)
                     {
                        _loc8_.x = 60;
                     }
                     else if(this.gameObject.tags.indexOf("monster") > -1 && _loc8_.x > this.gameObject.screenRangeConfigVo.x + this.gameObject.screenRangeConfigVo.width - 60)
                     {
                        _loc8_.x = this.gameObject.screenRangeConfigVo.x + this.gameObject.screenRangeConfigVo.width - 60;
                     }
                     _loc9_.gameObject.setPosition(_loc8_);
                  }
                  this.lianGa.rotation = _loc2_.angle2;
               }
               _loc10_++;
            }
            if(this._lockMans.length == 0)
            {
               this.lianGa.visible = false;
            }
            else
            {
               this.lianGa.visible = true;
            }
            _loc4_ = _loc7_ / _loc5_;
            if(_loc4_ > 1)
            {
               _loc4_ = 1;
            }
            _loc3_ = _loc4_ * 20 / 30;
            mc_skill2_3Ani.armature.animation.gotoAndStop("mc_skill2_3",_loc3_);
            if(this.skill2_2Ga && this.skill2_2Ga.deleted)
            {
               this.skill2_2Ga = null;
               this.lianGa.Destroy();
               this._lockMans.length = 0;
               this._headMcs.length = 0;
            }
         }
      }
      
      override public function OnSensorEnterBySkill10(param1:SkillParam, param2:GameObject) : void
      {
         var _loc3_:ManEntity = null;
         super.OnSensorEnterBySkill10(param1,param2);
         if(param1.shootAssetLink == "skill2_2")
         {
            _loc3_ = param2.getComponent(ManEntity) as ManEntity;
            if(!_loc3_)
            {
               return;
            }
            if(_loc3_.manConfig.id == 2034)
            {
               return;
            }
            if(_loc3_.summonSkill)
            {
               return;
            }
            if(_loc3_.isWudi())
            {
               return;
            }
            if(param2 && param2.campId != this.gameObject.campId)
            {
               if(_loc3_ && this._lockMans.indexOf(_loc3_) == -1)
               {
                  BuffManager.getIns().createBuffs(99001401,this,_loc3_);
                  _loc3_.CanAI = false;
                  _loc3_.PauseCurrentAI();
                  ManEntity(_loc3_).isOnlyCanWalk = true;
                  skill2_2Ga = param1.collision2d.gameObject;
                  lianGa = new GameObject();
                  lianGa.addComponent(this.mc_skill2_3Ani);
                  this.lianGa.start();
                  this.lianGa.zSort = skill2_2Ga.zSort + 1;
                  lianGa.Awake();
                  this.lianGa.setPosition(new Vector2D(skill2_2Ga.Position.x,skill2_2Ga.Position.y - 28));
                  GameFrame.scene.addChild(this.lianGa);
                  this._lockMans.push(_loc3_);
               }
            }
         }
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         if(param1 == "skill4")
         {
            CanAI = false;
            if(_stiffTimer)
            {
               GameFrame.juggler.remove(_stiffTimer);
               _stiffTimer = null;
            }
            _isInStiff = false;
         }
         super.toAttack(param1,param2);
      }
      
      override protected function deadFade() : void
      {
      }
      
      override public function OnDestroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ManEntity = null;
         if(this.lianGa)
         {
            this.lianGa.Destroy();
            this.lianGa = null;
         }
         if(this.skill2_2Ga)
         {
            this.skill2_2Ga = null;
         }
         if(_lockMans)
         {
            _loc2_ = 0;
            while(_loc2_ < this._lockMans.length)
            {
               _loc1_ = this._lockMans[_loc2_] as ManEntity;
               if(_loc1_ && _loc1_.isDie == false)
               {
                  _loc1_.isVelocityRightZero = false;
                  _loc1_.isVelocityLeftZero = false;
                  _loc1_.CanAI = true;
                  _loc1_.StartCurrentAI();
                  _loc1_.isOnlyCanWalk = false;
                  BuffManager.getIns().removeEntityBuffByBuffId(_loc1_,[99001401]);
               }
               _loc2_++;
            }
         }
         super.OnDestroy();
      }
   }
}

