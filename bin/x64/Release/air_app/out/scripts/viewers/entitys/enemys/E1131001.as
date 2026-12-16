package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E1131001 extends MonsterEntity
   {
      
      private var skillConfig4:SkillConfigVO;
      
      private var attackConfig4:SkillConfigVO;
      
      private var time_skill4_2:Number;
      
      private var time_skill4_3:Number;
      
      private var target:GameObject;
      
      public function E1131001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         if(!this.skillConfig4)
         {
            this.skillConfig4 = this.getSkillByAc("skill4");
            if(!this.skillConfig4.custom)
            {
               this.skillConfig4.custom = {
                  "time":3,
                  "distance":300
               };
            }
         }
         if(!this.attackConfig4)
         {
            this.attackConfig4 = this.getSkillByAc("attack4");
            if(!this.attackConfig4.custom)
            {
               this.attackConfig4.custom = {
                  "time":3,
                  "distance":300
               };
            }
         }
         if(param1 == "skill4")
         {
            time_skill4_2 = 0;
         }
         else if(param1 == "attack4")
         {
            time_skill4_3 = 0;
         }
         super.ToAttack(param1,param2);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         var _loc5_:String = this.userVo.Id + "_" + 2 + "_+skillid=" + this.skillConfig4.id.toString() + "_skill4_2";
         var _loc3_:GameObject = GameObject.FindGameObjectByName(_loc5_);
         var _loc4_:String = this.userVo.Id + "_" + 2 + "_+skillid=" + this.attackConfig4.id.toString() + "_skill4_3";
         var _loc2_:GameObject = GameObject.FindGameObjectByName(_loc4_);
         if(_loc3_)
         {
            this.checkSkill4_2(_loc3_,param1);
         }
         else if(_loc2_)
         {
            this.checkSkill4_3(_loc2_,param1);
         }
      }
      
      private function checkSkill4_2(param1:GameObject, param2:Number) : void
      {
         var _loc6_:int = 0;
         var _loc4_:UserVO = null;
         var _loc3_:Number = NaN;
         var _loc5_:SkillControl = null;
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc6_ = 0;
            while(_loc6_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc4_ = GameFrame.battleModelManager.levelInfo.users[_loc6_] as UserVO;
               if(_loc4_ && _loc4_.isDie == false && _loc4_.isNotJoinBattle == false)
               {
                  target = GameFrame.battleModelManager.getEntityByUserVo(_loc4_);
                  break;
               }
               _loc6_++;
            }
         }
         if(!target)
         {
            target = UserModelManager.getIns().getPlayerHorses();
         }
         if(target)
         {
            param1.setPosition(target.Position.clone());
         }
         time_skill4_2 += param2;
         if(time_skill4_2 >= skillConfig4.custom.time)
         {
            if(target)
            {
               _loc3_ = Math.abs(target.Position.x - this.GetPosition().x);
               if(_loc3_ <= skillConfig4.custom.distance)
               {
                  _loc5_ = param1.getComponent(SkillControl) as SkillControl;
                  _loc5_.ToTimeUp();
               }
               else
               {
                  param1.Destroy();
               }
            }
         }
      }
      
      private function checkSkill4_3(param1:GameObject, param2:Number) : void
      {
         var _loc6_:int = 0;
         var _loc4_:UserVO = null;
         var _loc3_:Number = NaN;
         var _loc5_:SkillControl = null;
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc6_ = 0;
            while(_loc6_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc4_ = GameFrame.battleModelManager.levelInfo.users[_loc6_] as UserVO;
               if(_loc4_ && _loc4_.isDie == false && _loc4_.isNotJoinBattle == false)
               {
                  target = GameFrame.battleModelManager.getEntityByUserVo(_loc4_);
                  break;
               }
               _loc6_++;
            }
         }
         if(!target)
         {
            target = UserModelManager.getIns().getPlayerHorses();
         }
         if(target)
         {
            param1.setPosition(target.Position.clone());
         }
         time_skill4_3 += param2;
         if(time_skill4_3 >= attackConfig4.custom.time)
         {
            if(target)
            {
               _loc3_ = Math.abs(target.Position.x - this.GetPosition().x);
               if(_loc3_ > attackConfig4.custom.distance)
               {
                  _loc5_ = param1.getComponent(SkillControl) as SkillControl;
                  _loc5_.ToTimeUp();
               }
               else
               {
                  param1.Destroy();
               }
            }
         }
      }
   }
}

