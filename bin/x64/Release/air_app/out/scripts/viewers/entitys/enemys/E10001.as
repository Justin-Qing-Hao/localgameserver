package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.ManEntity;
   
   public class E10001 extends ManEntity
   {
      
      public function E10001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc4_:UserVOBase = null;
         var _loc3_:GameObject = null;
         var _loc6_:int = 0;
         var _loc5_:RigidBody = null;
         super.toAttack(param1,param2);
         if(param1 == "skill3")
         {
            _loc6_ = 0;
            while(_loc6_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc4_ = GameFrame.battleModelManager.levelInfo.users[_loc6_];
               if(_loc4_ && _loc4_.isDie == false && _loc4_.isNotJoinBattle == false)
               {
                  _loc3_ = GameFrame.battleModelManager.getEntityByUserVo(_loc4_);
                  _loc5_ = _loc3_.getComponent(RigidBody) as RigidBody;
                  _loc5_.Velocity = Vector2D.zero;
                  _loc5_.enableGrav(false);
                  _loc5_.allowRotation = false;
                  _loc5_.allowMovement = false;
               }
               _loc6_++;
            }
            GameFrame.juggler.delayCall(showC,5);
         }
      }
      
      override public function Awake() : void
      {
         super.Awake();
      }
      
      override public function set userVo(param1:UserVOBase) : void
      {
         super.userVo = param1;
         this.userVo.minHp = this.userVo.allhpMax * 0.2;
      }
      
      private function showC() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:Array = ["ed"];
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc2_)
            {
               _loc2_.TriggerIn(this.gameObject);
            }
            _loc4_++;
         }
      }
   }
}

