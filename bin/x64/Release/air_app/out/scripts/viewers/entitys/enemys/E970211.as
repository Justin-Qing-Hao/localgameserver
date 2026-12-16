package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.ZSort;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import dragonBones.factories.NativeFactory;
   import models.managers.DragonBoneManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   import viewers.entitys.others.SensorEnterRecordComponent;
   
   public class E970211 extends MonsterEntity
   {
      
      private var cus:Object;
      
      private var _skill3_2PosArr:Array;
      
      private var _enterEntity:SensorEnterRecordComponent;
      
      private var _target:GameObject;
      
      private var sword3:GameObject;
      
      private var _links:Array = [];
      
      private var _tempDistance:Vector2D;
      
      private var _skill4_2:GameObject;
      
      public function E970211(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         cus = this.manConfig.custom;
         this.sword3 = new GameObject();
         this.sword3.Awake();
         this.sword3.zSort = ZSort.getManStartZ() + 1;
         this.sword3.orientation = "scalex";
         GameFrame.scene.addChild(this.sword3);
         _tempDistance = Vector2D.getV2();
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc3_:Array = null;
         if(param1 == "skill3")
         {
            _target = null;
            _loc3_ = cus.logic.skill3.skill3_2Pos.concat();
            _skill3_2PosArr = ArrayUtils.randArray(_loc3_);
         }
         super.ToAttack(param1,param2);
      }
      
      override public function OnSkillPos(param1:Vector2D, param2:SkillParam) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         super.OnSkillPos(param1,param2);
         if(param2.shootAssetLink == "skill3_2")
         {
            param1 = getSkill3_2Pos(param1);
         }
         else if(param2.shootAssetLink == "skill5_5" || param2.shootAssetLink == "skill5_6")
         {
            _loc3_ = cus.logic.skill5[param2.shootAssetLink];
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               if(this.GetPosition().x <= _loc3_[_loc4_][0])
               {
                  param1.setXY(_loc3_[_loc4_][1],_loc3_[_loc4_][2]);
                  break;
               }
               _loc4_++;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc9_:int = 0;
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         var _loc11_:int = 0;
         var _loc5_:UserVO = null;
         var _loc3_:GameObject = null;
         var _loc8_:NativeFactory = null;
         var _loc2_:DragonBoneAnimator = null;
         var _loc6_:Armature = null;
         var _loc10_:GameObject = null;
         super.doInAdvance(param1);
         if(_enterEntity && _enterEntity.enterMans.length > 0)
         {
            _loc9_ = 0;
            while(_loc9_ < _enterEntity.enterMans.length)
            {
               _target = _enterEntity.enterMans[_loc9_];
               if(_target.tags.indexOf("player") > -1 || _target.tags.indexOf("horse") > -1)
               {
                  break;
               }
               _target = null;
               _loc9_++;
            }
            _enterEntity.gameObject.FlagDelete();
            _enterEntity = null;
            _loc4_ = cus.logic.skill4.buff2 || [];
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               BuffManager.getIns().createBuffs(_loc4_[_loc7_],this,_target.getComponent(CharEntity) as CharEntity);
               _loc7_++;
            }
            if(this._target)
            {
               if(GameFrame.battleModelManager.levelInfo)
               {
                  _loc11_ = 0;
                  while(_loc11_ < GameFrame.battleModelManager.levelInfo.users.length)
                  {
                     _loc5_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc11_]);
                     if(_loc5_ && _loc5_.isDie == false && _loc5_.isNotJoinBattle == false)
                     {
                        _loc3_ = GameFrame.battleModelManager.getEntityByUserVo(_loc5_);
                        if(_loc3_.Id != _target.Id)
                        {
                           if(_loc3_ && cus.logic.skill4)
                           {
                              _loc4_ = cus.logic.skill4.buff1 || [];
                              _loc7_ = 0;
                              while(_loc7_ < _loc4_.length)
                              {
                                 BuffManager.getIns().createBuffs(_loc4_[_loc7_],this,_loc3_.getComponent(CharEntity) as CharEntity);
                                 _loc7_++;
                              }
                           }
                        }
                     }
                     _loc11_++;
                  }
               }
               _loc8_ = manRes.DragonFactorys[2];
               _loc2_ = new DragonBoneAnimator();
               _loc6_ = _loc8_.buildArmature("skill4_4");
               _loc2_.addArmature(_loc6_);
               DragonBoneManager.getIns().addOtherArmature(_loc6_);
               _loc2_.Fps = 30;
               _loc2_.init();
               _loc2_.Play("skill4_4");
               _loc10_ = new GameObject();
               _loc10_.addComponent(_loc2_);
               _loc10_.setPositionXY(0,0);
               this.sword3.addChildAt(_loc10_,0);
               _loc10_.start();
               _loc10_.Awake();
               _links.push({
                  "start":this.gameObject,
                  "end":this._target,
                  "linkGa":_loc10_,
                  "offset":cus.logic.skill4.linkOffset || [[0,0],[0,0]]
               });
            }
         }
         this.followLink();
      }
      
      private function followLink() : void
      {
         var _loc1_:Boolean = false;
         var _loc6_:int = 0;
         var _loc2_:GameObject = null;
         var _loc4_:Array = null;
         var _loc5_:GameObject = null;
         var _loc3_:GameObject = null;
         if(!this._links)
         {
            return;
         }
         _loc6_ = 0;
         while(_loc6_ < this._links.length)
         {
            _loc2_ = this._links[_loc6_].start;
            _loc4_ = this._links[_loc6_].offset[0];
            if(_loc6_ == 0)
            {
               this.sword3.setPositionXY(_loc2_.Position.x + _loc4_[0],_loc2_.Position.y + _loc4_[1]);
            }
            _loc5_ = this._links[_loc6_].end;
            _loc3_ = this._links[_loc6_].linkGa;
            _loc4_ = this._links[_loc6_].offset[1];
            _tempDistance.setXY(_loc5_.Position.x + _loc4_[0] - this.sword3.Position.x,_loc5_.Position.y + _loc4_[1] - this.sword3.Position.y);
            _loc3_.rotation = 0;
            _loc3_.scaleX = 1;
            _loc3_.width = _tempDistance.length;
            _loc3_.rotation = _tempDistance.angle2;
            if(CurrentState != "skill4")
            {
               _loc1_ = true;
            }
            if(_loc2_.deleted || _loc5_.deleted)
            {
               _loc1_ = true;
            }
            _loc6_++;
         }
         if(_loc1_)
         {
            clearLink();
         }
      }
      
      private function clearLink() : void
      {
         var _loc3_:int = 0;
         var _loc1_:GameObject = null;
         var _loc2_:GameObject = null;
         _loc3_ = 0;
         while(_loc3_ < this._links.length)
         {
            _loc1_ = this._links[_loc3_].start;
            _loc2_ = this._links[_loc3_].linkGa;
            _loc2_.Destroy();
            _loc3_++;
         }
         this._links.length = 0;
      }
      
      private function getSkill3_2Pos(param1:Vector2D) : Vector2D
      {
         if(_skill3_2PosArr && _skill3_2PosArr.length > 0)
         {
            param1.x = _skill3_2PosArr[0][0];
            param1.y = _skill3_2PosArr[0][1];
            _skill3_2PosArr.shift();
         }
         return param1;
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc5_:GameObject = null;
         var _loc6_:Array = null;
         var _loc9_:int = 0;
         var _loc8_:UserVO = null;
         var _loc7_:int = 0;
         var _loc4_:GameObject = null;
         super.OnCreateSkill(param1,param2,param3);
         if(param3.shootAssetLink == "skill4_5")
         {
            _enterEntity = new SensorEnterRecordComponent();
            param1.addComponent(_enterEntity);
         }
         if(!_target && param3.shootAssetLink == "skill4_3")
         {
            _loc6_ = [];
            if(GameFrame.battleModelManager.levelInfo)
            {
               _loc9_ = 0;
               while(_loc9_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc8_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc9_]);
                  if(_loc8_ && _loc8_.isDie == false && _loc8_.isNotJoinBattle == false)
                  {
                     _loc5_ = GameFrame.battleModelManager.getEntityByUserVo(_loc8_);
                     _loc6_.push(_loc5_);
                  }
                  _loc9_++;
               }
            }
            _loc7_ = GameFrame.battleModelManager.getRandom("e970191") * _loc6_.length;
            if(_loc6_.length > 0)
            {
               _loc5_ = _loc6_[_loc7_];
               _loc4_ = _loc6_[_loc7_];
               _loc6_.splice(_loc7_,1);
               _loc6_.unshift(_loc4_);
            }
            if(!_loc5_)
            {
               _loc5_ = UserModelManager.getIns().getPlayerHorses();
               if(_loc5_)
               {
                  _loc6_.push(_loc5_);
               }
            }
            this._target = _loc5_;
         }
         if(param3.shootAssetLink == "skill4_2")
         {
            _skill4_2 = param1;
         }
      }
      
      override public function onRaySkill(param1:Object, param2:Object) : void
      {
         super.onRaySkill(param1,param2);
         param2.direction.x = 1;
         var _loc7_:Bone = DragonBoneAnimator(this._animator).armature.getBone("bossHead");
         if(_loc7_)
         {
            _loc7_.node.set_rotation(param2.rotation - 3.141592653589793 / 2);
            if(param2.direction.x == -1)
            {
               _loc7_.node.set_rotation(3.141592653589793 - param2.rotation);
            }
            _loc7_.invalidUpdate();
         }
         var _loc3_:RigidBody = param2.rigid;
         if(!_loc3_)
         {
            return;
         }
         var _loc4_:Number = _loc3_.rotation;
         var _loc5_:GameObject = _loc3_.gameObject;
         var _loc8_:GameObject = _target;
         if(!_loc8_)
         {
            return;
         }
         var _loc6_:Array = cus.logic.skill4.linkOffset || [0,0];
         _tempDistance.setXY(_loc8_.Position.x - _loc5_.Position.x,_loc8_.Position.y - _loc5_.Position.y);
         _loc3_.rotation = _tempDistance.angle;
         _loc3_.gameObject.rotation = _tempDistance.angle2;
         if(_skill4_2)
         {
            _loc3_ = _skill4_2.getComponent(RigidBody) as RigidBody;
            if(_loc3_)
            {
               _loc3_.rotation = _tempDistance.angle;
            }
         }
      }
      
      override public function onRaySkillBefore(param1:Object, param2:Object) : void
      {
         super.onRaySkillBefore(param1,param2);
      }
      
      override public function onRaySkillByAwake(param1:Object, param2:Object) : void
      {
         super.onRaySkillByAwake(param1,param2);
         this.onRaySkill(param1,param2);
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(this.sword3)
         {
            this.sword3.Destroy();
            this.sword3 = null;
         }
         if(this._enterEntity)
         {
            this._enterEntity.gameObject.FlagDelete();
            this._enterEntity = null;
         }
         if(this._skill4_2)
         {
            this._skill4_2.Destroy();
            this._skill4_2 = null;
         }
         if(this._links)
         {
            clearLink();
            this._links = null;
         }
         if(this._target)
         {
            this._target = null;
         }
         if(this._tempDistance)
         {
            this._tempDistance.dispose();
            this._tempDistance = null;
         }
         this._skill3_2PosArr = null;
      }
   }
}

