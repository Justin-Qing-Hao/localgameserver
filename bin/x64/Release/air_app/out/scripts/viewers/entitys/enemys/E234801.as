package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E234801 extends MonsterEntity
   {
      
      private var isSkill6:Boolean;
      
      public function E234801(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc1_:UserVO = null;
         var _loc4_:int = 0;
         super.Awake();
         var _loc2_:Object = this.manConfig.custom;
         var _loc3_:Number = 0.5;
         if(_loc2_)
         {
            _loc3_ = Number(_loc2_.keepPercentHp || 0.5);
         }
         UserVO(this.userVo).keepPercentHp = _loc3_;
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc4_ = 0;
            while(_loc4_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc1_ = GameFrame.battleModelManager.levelInfo.users[_loc4_] as UserVO;
               if(_loc1_ && _loc1_.isDie == false && _loc1_.isNotJoinBattle == false)
               {
                  _loc1_.updateMp(_loc1_.allhpMax,false,"e234801");
               }
               _loc4_++;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.isSkill6 && CurrentState != "skill6")
         {
            this.isSkill6 = false;
            UserVO(this.userVo).keepPercentHp = NaN;
            UserVO(this.userVo).lockHP = false;
            UserVO(this.userVo).SetNotUpdateHp(false);
            this.CanAI = true;
            this.StartCurrentAI();
         }
         if(UserVO(this.userVo).lockHP)
         {
            if(this.GetIsInAttackIng() == false)
            {
               this.CanAI = false;
               this.PauseCurrentAI();
               this.ClearCurrentAI();
               this.ToIdle();
               this.ToAttack("skill6");
               this.isSkill6 = true;
               UserVO(this.userVo).keepPercentHp = NaN;
            }
         }
      }
   }
}

