package viewers.entitys.petelf
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.steering.CarBase;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.PetelfEntity;
   
   public class P240010101 extends PetelfEntity
   {
      
      private var _isFrist:Boolean;
      
      private var targets:Vector.<GameObject>;
      
      private var cars:Array = [];
      
      public function P240010101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function RelaseSkill(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D) : void
      {
         if(this._isFrist)
         {
         }
         super.RelaseSkill(param1,param2,param3);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         _isFrist = true;
         super.ToAttack(param1,param2);
      }
      
      override public function releaseSkillParam(param1:SkillParam, param2:Vector2D, param3:Vector2D) : void
      {
         var _loc4_:Vector.<GameObject> = undefined;
         if(param1.shootAssetLink == "skill1_1")
         {
            _loc4_ = GameFrame.battleModelManager.getManNoMeCamp(this.userVo.campId,hasNoHideEffect());
            trace("ens.length==============" + _loc4_.length);
            param1.arrowNum = _loc4_.length;
            if(param1.arrowNum == 0)
            {
               return;
            }
            this.targets = _loc4_;
            param1.arrowDisTime = 0.09;
         }
         super.releaseSkillParam(param1,param2,param3);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc9_:int = 0;
         var _loc3_:SkillEntity = null;
         var _loc15_:CarBase = null;
         var _loc5_:RigidBody = null;
         var _loc8_:int = 0;
         var _loc2_:CarBase = null;
         var _loc13_:GameObject = null;
         var _loc14_:GameObject = null;
         var _loc7_:ManEntity = null;
         var _loc16_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc11_:Vector2D = null;
         var _loc10_:Vector2D = null;
         super.doInAdvance(param1);
         if(!getSkillByAc("skill1"))
         {
            return;
         }
         var _loc12_:String = this.userVo.Id + "_" + 2 + "_+skillid=" + getSkillByAc("skill1").id.toString() + "_skill1_1";
         var _loc6_:Vector.<SkillEntity> = SkillEntity.getByParents(this);
         _loc9_ = 0;
         while(_loc9_ < _loc6_.length)
         {
            _loc3_ = _loc6_[_loc9_];
            if(_loc3_.ga && _loc3_.ga.name == _loc12_)
            {
               trace("--------------sk.ga.name=" + _loc3_.ga.name);
               SkillEntity.Del(_loc3_);
               _loc15_ = new CarBase();
               _loc15_.Position = _loc3_.ga.Position.clone();
               _loc15_.MaxSpeed = _loc3_.skillParam.shootSpeed;
               _loc15_.Velocity = new Vector2D(this.GetDirection().x * _loc15_.MaxSpeed,0);
               _loc15_.MaxForce = 50;
               _loc5_ = _loc3_.ga.getComponent(RigidBody) as RigidBody;
               if(_loc5_)
               {
                  _loc5_.Velocity.zero();
               }
               cars.push([_loc15_,_loc3_.ga,this.targets.shift()]);
            }
            _loc9_++;
         }
         _loc8_ = cars.length - 1;
         while(_loc8_ >= 0)
         {
            _loc2_ = cars[_loc8_][0];
            _loc13_ = cars[_loc8_][1];
            _loc14_ = cars[_loc8_][2];
            if(_loc14_.deleted || _loc13_.deleted)
            {
               _loc2_.Destroy();
               cars.splice(_loc8_,1);
            }
            else
            {
               _loc7_ = _loc14_.getComponent(ManEntity) as ManEntity;
               if(_loc7_)
               {
                  _loc16_ = _loc7_.getHitPointV();
                  _loc4_ = _loc7_.GetPosition().clone();
                  _loc2_.seek(_loc4_.add(_loc16_));
                  _loc2_.advanceTime(param1);
                  _loc11_ = _loc13_.Position.clone();
                  _loc11_.x = _loc2_.Position.x;
                  _loc11_.y = _loc2_.Position.y;
                  _loc13_.setPosition(_loc11_);
                  _loc10_ = _loc13_.Direction;
                  _loc10_.x = _loc2_.Velocity.x >= 0 ? 1 : -1;
                  _loc13_.SetDirection(_loc10_);
               }
            }
            _loc8_--;
         }
      }
   }
}

