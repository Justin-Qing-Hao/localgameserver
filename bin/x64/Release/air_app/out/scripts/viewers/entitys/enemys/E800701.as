package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.Vector2D;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E800701 extends MonsterEntity
   {
      
      private var child:ManEntity;
      
      public function E800701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function addSkillEntity(param1:SkillParam, param2:Vector2D, param3:Vector2D, param4:Vector.<String>, param5:Number) : void
      {
         super.addSkillEntity(param1,param2,param3,param4,param5);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc3_:GameObject = null;
         if(param1 == "skill2" && this.gameObject.childrensGameObject && this.gameObject.childrensGameObject.length > 0)
         {
            _loc3_ = this.gameObject.childrensGameObject[0];
            if(_loc3_)
            {
               child = _loc3_.getComponent(ManEntity) as ManEntity;
               child.ClearCurrentAI();
               child.ToIdle();
               child.ToAttack(param1);
            }
         }
         super.ToAttack(param1,param2);
      }
      
      override public function OnSkillPos(param1:Vector2D, param2:SkillParam) : void
      {
         super.OnSkillPos(param1,param2);
         if(param2.skillConfig.actionName == "skill1")
         {
            param1 = getSkill1Pos(param1);
         }
      }
      
      private function getSkill1Pos(param1:Vector2D) : Vector2D
      {
         var _loc3_:UserVO = null;
         var _loc2_:GameObject = null;
         var _loc4_:int = 0;
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc4_ = 0;
            while(_loc4_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc3_ = GameFrame.battleModelManager.levelInfo.users[_loc4_] as UserVO;
               if(_loc3_ && _loc3_.isDie == false && _loc3_.isNotJoinBattle == false)
               {
                  _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(_loc3_);
                  break;
               }
               _loc4_++;
            }
         }
         if(!_loc2_)
         {
            _loc2_ = UserModelManager.getIns().getPlayerHorses();
         }
         if(_loc2_)
         {
            param1.x = _loc2_.Position.x;
            param1.x = int(param1.x / 120) * 120 + 60;
         }
         return param1;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(CurrentState == "skill2")
         {
            if(child)
            {
               child.ToAttack("skill2");
            }
         }
      }
   }
}

