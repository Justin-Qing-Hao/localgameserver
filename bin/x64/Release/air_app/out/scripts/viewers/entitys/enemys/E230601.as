package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.ui.Camera2;
   import com.wdcgame.utils.Vector2D;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E230601 extends MonsterEntity
   {
      
      private var switchTime:Number;
      
      private var _cameraPauseTime:Number;
      
      private var distanceMin:Number;
      
      private var distanceMax:Number;
      
      private var offsetX:Number;
      
      public function E230601(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(this.manConfig.custom && this.manConfig.custom)
         {
            distanceMin = this.manConfig.custom.skill1.distanceMin;
            distanceMax = this.manConfig.custom.skill1.distanceMax;
            offsetX = this.manConfig.custom.skill1.offsetX;
         }
         if(isNaN(distanceMin))
         {
            distanceMin = 300;
            distanceMax = 700;
         }
         if(isNaN(offsetX))
         {
            offsetX = 200;
         }
      }
      
      override public function addSkillEntity(param1:SkillParam, param2:Vector2D, param3:Vector2D, param4:Vector.<String>, param5:Number) : void
      {
         super.addSkillEntity(param1,param2,param3,param4,param5);
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc4_:BackSkill = null;
         super.OnCreateSkill(param1,param2,param3);
         if(param3.shootAssetLink == "skill2_1")
         {
            param2.sensorMask |= 1024;
            _loc4_ = new BackSkill();
            _loc4_.setSkill(param3);
            param1.addComponent(_loc4_);
         }
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         super.toAttack(param1,param2);
         if(CurrentState == "skill1")
         {
            this.switchTime = 0.5;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.switchTime > 0)
         {
            this.switchTime -= param1;
            if(this.switchTime <= 0)
            {
               switchRoleAndMonster();
            }
         }
         if(_cameraPauseTime > 0)
         {
            _cameraPauseTime -= param1;
            if(_cameraPauseTime <= 0)
            {
               Camera2.Ins.isPause = false;
            }
         }
      }
      
      private function switchRoleAndMonster() : void
      {
         var _loc3_:UserVO = null;
         var _loc11_:GameObject = null;
         var _loc9_:int = 0;
         var _loc13_:Vector.<GameObject> = undefined;
         var _loc7_:int = 0;
         var _loc4_:GameObject = null;
         var _loc10_:ManEntity = null;
         var _loc6_:PetUserVO = null;
         var _loc5_:Vector2D = null;
         var _loc8_:int = 0;
         _loc8_ = 0;
         var _loc2_:Vector.<GameObject> = new Vector.<GameObject>();
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc9_ = 0;
            while(_loc9_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc3_ = GameFrame.battleModelManager.levelInfo.users[_loc9_] as UserVO;
               if(_loc3_ && _loc3_.isDie == false && _loc3_.isNotJoinBattle == false)
               {
                  _loc11_ = GameFrame.battleModelManager.getEntityByUserVo(_loc3_);
                  if(_loc11_)
                  {
                     _loc2_.push(_loc11_);
                  }
                  else
                  {
                     _loc13_ = GameObject.FindGameObjectsWithTag("horse");
                     if(_loc13_.length > 0)
                     {
                        _loc7_ = 0;
                        while(_loc7_ < _loc13_.length)
                        {
                           _loc4_ = _loc13_[_loc7_];
                           if(_loc4_)
                           {
                              _loc10_ = _loc4_.getComponent(CharEntity) as ManEntity;
                              if(_loc10_)
                              {
                                 _loc6_ = _loc10_.userVo as PetUserVO;
                                 if(_loc6_ && _loc6_.playerUserVo && _loc6_.playerUserVo == _loc3_)
                                 {
                                    _loc2_.push(_loc4_);
                                    break;
                                 }
                              }
                           }
                           _loc7_++;
                        }
                     }
                  }
               }
               _loc9_++;
            }
         }
         var _loc1_:Vector2D = this.GetPosition().clone();
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc11_ = _loc2_[_loc8_];
            if(_loc11_)
            {
               if(!_loc5_)
               {
                  _loc5_ = _loc11_.Position.clone();
                  break;
               }
            }
            _loc8_++;
         }
         if(!_loc5_)
         {
            _loc5_ = this.GetPosition().clone();
         }
         var _loc12_:Vector2D = _loc5_.subtract(_loc1_);
         if(_loc12_.length < this.distanceMin)
         {
            if(_loc5_.x > this.gameObject.screenRangeConfigVo.x + this.gameObject.screenRangeConfigVo.width / 2)
            {
               _loc5_.x = this.gameObject.screenRangeConfigVo.x + 100;
               this.SetDirection(Vector2D.left);
            }
            else if(_loc5_.x <= this.gameObject.screenRangeConfigVo.x + this.gameObject.screenRangeConfigVo.width / 2)
            {
               _loc5_.x = this.gameObject.screenRangeConfigVo.x + this.gameObject.screenRangeConfigVo.width - 100;
               this.SetDirection(Vector2D.right);
            }
            this.gameObject.setPosition(_loc5_);
         }
         else if(_loc12_.length > this.distanceMax)
         {
            if(_loc12_.x > 0)
            {
               _loc1_.x = _loc5_.x - offsetX;
               this.SetDirection(Vector2D.right);
            }
            else
            {
               _loc1_.x = _loc5_.x + offsetX;
               this.SetDirection(Vector2D.left);
            }
            this.gameObject.setPosition(_loc1_);
         }
         else
         {
            this.gameObject.setPosition(_loc5_);
            _loc8_ = 0;
            while(_loc8_ < _loc2_.length)
            {
               _loc11_ = _loc2_[_loc8_];
               if(_loc11_)
               {
                  _loc11_.setPosition(_loc1_);
               }
               _loc8_++;
            }
            _loc12_ = _loc5_.subtract(_loc1_);
            if(_loc12_.x > 0)
            {
               this.SetDirection(Vector2D.left);
            }
            else
            {
               this.SetDirection(Vector2D.right);
            }
            Camera2.Ins.isPause = true;
            Camera2.Ins.LookAt(_loc1_);
            _cameraPauseTime = 0.3;
         }
      }
      
      override public function isCanHurtBy(param1:SkillParam, param2:EntityBase, param3:EntityBase) : Boolean
      {
         var _loc4_:Boolean = true;
         if(param2 && param2 is E231001)
         {
            _loc4_ = false;
         }
         return _loc4_;
      }
      
      override public function OnDestroy() : void
      {
         Camera2.Ins.isPause = false;
         Camera2.Ins.LookAt(null);
         super.OnDestroy();
      }
   }
}

