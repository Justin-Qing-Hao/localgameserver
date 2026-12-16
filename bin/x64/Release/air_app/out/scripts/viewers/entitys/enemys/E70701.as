package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.MonsterEntity;
   
   public class E70701 extends MonsterEntity
   {
      
      private var _enterGas:Array = [];
      
      public function E70701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:SkillConfigVO = this.manConfig.skills["attack4"];
         GameFrame.juggler.delayCall(toReleaseSkill,_loc1_.atkInterval,_loc1_);
      }
      
      public function TOAttack() : void
      {
         ClearCurrentAI();
         if(_stiffTimer)
         {
            onStiffComplete();
         }
         CanAI = true;
         _isInStiff = false;
         PauseCurrentAI();
         updateManDir();
         ToAttack("protect");
         GameFrame.battleModelManager.resetProtectPoint(this.userVo);
      }
      
      private function toReleaseSkill(param1:SkillConfigVO) : void
      {
         var _loc6_:int = 0;
         var _loc2_:CharEntity = null;
         var _loc5_:Boolean = false;
         var _loc4_:int = 0;
         var _loc3_:Vector.<GameObject> = GameFrame.battleModelManager.getManNoMeCamp(this.userVo.campId,hasNoHideEffect());
         _loc6_ = 0;
         for(; _loc6_ < _loc3_.length; _loc6_++)
         {
            _loc2_ = CharEntity(_loc3_[_loc6_].getComponent(CharEntity));
            if(_loc2_)
            {
               if(_loc2_.manConfig.isHatredZero || _loc2_.manConfig.id == 2031 || _loc2_.manConfig.id == 2032 || _loc2_.manConfig.id == 2042 || _loc2_.manConfig.id == 2043 || _loc2_.manConfig.id == 2052 || _loc2_.manConfig.id == 2053 || _loc2_.manConfig.id == 2034 || _loc2_.manConfig.id == 2033)
               {
                  continue;
               }
            }
            _loc5_ = false;
            _loc4_ = 0;
            while(_loc4_ < _enterGas.length)
            {
               if(_loc3_[_loc6_] == _enterGas[_loc4_])
               {
                  _loc5_ = true;
                  break;
               }
               _loc4_++;
            }
            if(!_loc5_)
            {
               RelaseSkill(param1,new Vector2D(_loc3_[_loc6_].Position.x,0),this.GetDirection().clone());
            }
         }
         GameFrame.juggler.delayCall(toReleaseSkill,param1.atkInterval,param1);
      }
      
      override public function OnSensorEnterBySkill15(param1:SkillParam, param2:GameObject) : void
      {
         super.OnSensorEnterBySkill15(param1,param2);
         _enterGas.push(param2);
      }
      
      override public function OnSensorExitBySkill15(param1:SkillParam, param2:GameObject) : void
      {
         var _loc3_:int = 0;
         super.OnSensorExitBySkill15(param1,param2);
         _loc3_ = 0;
         while(_loc3_ < _enterGas.length)
         {
            if(_enterGas[_loc3_] == param2)
            {
               _enterGas.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
   }
}

