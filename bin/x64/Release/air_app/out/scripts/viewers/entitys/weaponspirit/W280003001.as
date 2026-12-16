package viewers.entitys.weaponspirit
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.WeaponSpiritEntity;
   
   public class W280003001 extends WeaponSpiritEntity
   {
      
      private var _skills:Array = [];
      
      public function W280003001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         this.seek(this._skills);
      }
      
      override protected function canFollow() : Boolean
      {
         if(this.isInAttacking)
         {
            return false;
         }
         return super.canFollow();
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         super.toAttack(param1,param2);
         this._skills.length = 0;
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         if(param3.shootAssetLink && param3.shootAssetLink.indexOf("skill1_3_") > -1)
         {
            this._skills.push({
               "ga":param1,
               "skp":param3,
               "body":param2,
               "stepframe":1
            });
            this.seek([{
               "ga":param1,
               "skp":param3,
               "body":param2,
               "stepframe":1
            }]);
         }
         super.OnCreateSkill(param1,param2,param3);
      }
      
      private function seek(param1:Array) : void
      {
         var _loc12_:int = 0;
         var _loc9_:GameObject = null;
         var _loc8_:Object = null;
         var _loc3_:RigidBody = null;
         var _loc7_:int = 0;
         var _loc5_:ManEntity = null;
         var _loc6_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc2_:Vector2D = null;
         _loc12_ = 0;
         while(_loc12_ < param1.length)
         {
            _loc9_ = param1[_loc12_].ga;
            if(!_loc9_.deleted)
            {
               _loc8_ = param1[_loc12_].skp;
               _loc3_ = param1[_loc12_].body;
               param1[_loc12_].stepframe--;
               _loc7_ = int(param1[_loc12_].stepframe);
               if(_loc7_ <= 0)
               {
                  if(_loc7_ <= 0)
                  {
                     param1[_loc12_].stepframe = 3;
                  }
                  _loc5_ = this.parChar;
                  if(_loc5_)
                  {
                     _loc6_ = _loc5_.GetPosition().clone();
                     _loc4_ = _loc6_.subtract(_loc9_.Position);
                     _loc10_ = _loc4_.x / _loc8_.shootTime;
                     _loc11_ = _loc4_.y / _loc8_.shootTime;
                     _loc9_.setMaxVelocity(Vector2D.weak(int(_loc10_),int(_loc11_)));
                     _loc2_ = GameFrame.normalToBodyVelocity(_loc10_,_loc11_);
                     if(_loc3_)
                     {
                        _loc3_.Velocity = _loc2_;
                     }
                  }
               }
            }
            _loc12_++;
         }
      }
   }
}

