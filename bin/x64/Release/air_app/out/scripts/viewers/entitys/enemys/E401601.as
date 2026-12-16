package viewers.entitys.enemys
{
   import com.wdcgame.engine.ai.actions.FollowNoDirAI;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import flash.geom.Point;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E401601 extends MonsterEntity
   {
      
      private var custom:Object;
      
      private var followGa:GameObject;
      
      private var _fai:FollowNoDirAI;
      
      public function E401601(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.custom = {
            "skill5":{"buffToPlayers":[1]},
            "followMyMid":401611
         };
         if(this.manConfig.custom)
         {
            this.custom = this.manConfig.custom;
         }
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc5_:CharEntity = null;
         var _loc8_:int = 0;
         var _loc6_:UserVO = null;
         var _loc7_:int = 0;
         var _loc3_:GameObject = null;
         var _loc4_:CharEntity = null;
         super.toAttack(param1,param2);
         if(CurrentState == "skill3" || CurrentState == "skill4" || CurrentState == "skill5")
         {
            if(this.followGa)
            {
               _loc5_ = this.followGa.getComponent(CharEntity) as CharEntity;
               if(_loc5_)
               {
                  _loc5_.ToAttack(param1);
               }
            }
         }
         if(CurrentState == "skill5")
         {
            _loc8_ = 0;
            while(_loc8_ < this.custom.skill5.buffToPlayers.length)
            {
               this.custom.skill5.buffToPlayers;
               if(GameFrame.battleModelManager.levelInfo)
               {
                  _loc7_ = 0;
                  while(_loc7_ < GameFrame.battleModelManager.levelInfo.users.length)
                  {
                     _loc6_ = GameFrame.battleModelManager.levelInfo.users[_loc7_] as UserVO;
                     if(_loc6_ && _loc6_.isDie == false && _loc6_.isNotJoinBattle == false)
                     {
                        _loc3_ = GameFrame.battleModelManager.getEntityByUserVo(_loc6_);
                        _loc4_ = _loc3_.getComponent(CharEntity) as CharEntity;
                        BuffManager.getIns().createBuffs(this.custom.skill5.buffToPlayers[_loc8_],this,_loc4_);
                     }
                     _loc7_++;
                  }
               }
               _loc8_++;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:GameObject = null;
         var _loc2_:CharEntity = null;
         super.doInAdvance(param1);
         if(this.custom.followMyMid > 0)
         {
            if(!followGa)
            {
               _loc3_ = GameFrame.battleModelManager.getEntityByCharId(this.custom.followMyMid);
               followGa = _loc3_;
            }
         }
         this.follow(followGa);
         if(!_fai && followGa)
         {
            _loc2_ = this.followGa.getComponent(CharEntity) as CharEntity;
            _fai = new FollowNoDirAI(_loc2_,this.gameObject,new Point(-160,-66),_loc2_.manConfig.walkSpeed);
         }
         if(_fai)
         {
            if(_fai.parent && (_fai.parent.deleted || _fai.parent.isDie))
            {
               _fai.destroy();
               _fai = null;
            }
         }
         if(_fai)
         {
            _fai.advanceTime(param1);
         }
      }
      
      private function follow(param1:GameObject) : void
      {
         if(!param1)
         {
            return;
         }
         param1.setPositionXY(this.GetPosition().x,this.GetPosition().y);
      }
   }
}

