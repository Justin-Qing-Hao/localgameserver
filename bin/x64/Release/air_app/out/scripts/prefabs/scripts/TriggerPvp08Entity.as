package prefabs.scripts
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.model.MonsterBirthVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   
   public class TriggerPvp08Entity extends ComponentBase
   {
      
      private var tip:GameObject;
      
      private var startCd:Number;
      
      private var cd:Number;
      
      private var showTipAddCd:Number;
      
      private var _time:Number = 0;
      
      private var tipCd:Number;
      
      private var currCd:Number;
      
      private var currTipCd:Number;
      
      private var ballBirthId:int;
      
      private var _checkMonster:Boolean;
      
      private var _ballId:int;
      
      private var ball:GameObject;
      
      private var players:Array = [];
      
      private var _inDoor:Boolean;
      
      private var _ballDeadTime:Number;
      
      private var doorEdge:int;
      
      public function TriggerPvp08Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         startCd = this.gameObject.objectVo.properties.startCd || 0;
         cd = this.gameObject.objectVo.properties.cd || 20;
         startCd += cd;
         ballBirthId = this.gameObject.objectVo.properties.ballBirthId || 101;
         var _loc1_:String = this.gameObject.objectVo.properties.tipName || "tishi1";
         showTipAddCd = this.gameObject.objectVo.properties.showTipAddCd || -1;
         this.doorEdge = this.gameObject.objectVo.properties.doorEdge || 70;
         tipCd = showTipAddCd + startCd;
         currCd = startCd;
         currTipCd = tipCd;
         tip = GameObject.FindGameObjectByName(_loc1_);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:UserVO = null;
         var _loc2_:GameObject = null;
         var _loc5_:Array = null;
         var _loc4_:HitBall = null;
         if(players.length == 0)
         {
            _loc3_ = int(GameFrame.battleModelManager.levelInfo.users.length);
            _loc6_ = 0;
            while(_loc6_ < _loc3_)
            {
               _loc7_ = null;
               _loc7_ = GameFrame.battleModelManager.levelInfo.users[_loc6_] as UserVO;
               if(_loc7_)
               {
                  _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(_loc7_);
                  if(_loc2_)
                  {
                     if(!players[0])
                     {
                        players[0] = [];
                     }
                     if(!players[1])
                     {
                        players[1] = [];
                     }
                     if(_loc3_ == 1)
                     {
                        players[0].push(_loc2_);
                        players[1].push(_loc2_);
                     }
                     else if(_loc6_ < Math.ceil(_loc3_ / 2))
                     {
                        players[0].push(_loc2_);
                     }
                     else
                     {
                        players[1].push(_loc2_);
                     }
                  }
               }
               _loc6_++;
            }
         }
         super.doInAdvance(param1);
         _time += param1;
         if(currTipCd > 0)
         {
            currTipCd -= param1;
            if(currTipCd <= 0)
            {
               showTip();
            }
         }
         if(currCd > 0)
         {
            currCd -= param1;
            if(currCd <= 0)
            {
               currCd = 0;
               createBall();
            }
         }
         if(_checkMonster)
         {
            ball = BattleModelManager.getIns().getEntityByCharId(_ballId);
            if(ball)
            {
               _loc5_ = [];
               if(this.gameObject.objectVo.properties.hitBallAddMyBuffIds)
               {
                  _loc5_ = this.gameObject.objectVo.properties.hitBallAddMyBuffIds.split(";");
               }
               _loc4_ = new HitBall(this.gameObject.objectVo.properties.intervalHitCd,_loc5_);
               ball.addComponent(_loc4_);
               _loc4_.Awake();
               _checkMonster = false;
            }
         }
         if(ball && ball.Position.x < this.doorEdge)
         {
            onBallInDoor(1);
         }
         else if(ball && ball.Position.x > ball.screenRangeConfigVo.width - this.doorEdge)
         {
            onBallInDoor(0);
         }
         if(_ballDeadTime > 0)
         {
            _ballDeadTime -= param1;
            if(_ballDeadTime <= 0)
            {
               _ballDeadTime = 0;
               if(ball)
               {
                  ball.Destroy();
                  ball = null;
               }
               _inDoor = false;
            }
         }
      }
      
      private function onBallInDoor(param1:int) : void
      {
         var _loc5_:SkillEntity = null;
         var _loc3_:GameObject = null;
         var _loc6_:CharEntity = null;
         var _loc8_:int = 0;
         if(_inDoor)
         {
            return;
         }
         _inDoor = true;
         var _loc7_:CharEntity = ball.getComponent(CharEntity) as CharEntity;
         var _loc2_:Vector.<SkillEntity> = SkillEntity.getByParents(_loc7_);
         while(_loc2_.length > 0)
         {
            _loc5_ = _loc2_.shift();
            _loc5_.ga.Destroy();
         }
         _loc7_.body.Velocity.setXY(0,0);
         _loc7_.ToIdle();
         _loc7_.ToAttack("skill2");
         this._ballDeadTime = this.gameObject.objectVo.properties.ballDeadTime || 1;
         var _loc4_:Array = this.gameObject.objectVo.properties.ballInDoorAddBuffIds.split(";");
         var _loc9_:Array = this.players[param1].concat();
         while(_loc9_.length > 0)
         {
            _loc3_ = _loc9_.shift();
            _loc6_ = _loc3_.getComponent(CharEntity) as CharEntity;
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               BuffManager.getIns().createBuffs(_loc4_[_loc8_],_loc6_,_loc6_);
               _loc8_++;
            }
         }
         currCd = startCd;
         currTipCd = tipCd;
      }
      
      private function showTip() : void
      {
         if(!tip)
         {
            return;
         }
         tip.active = true;
         var _loc1_:MovieClipAnimator = tip.getComponent(Animator) as MovieClipAnimator;
         _loc1_.gotoAndPlay(1);
      }
      
      private function createBall() : void
      {
         var _loc1_:MonsterBirthVO = null;
         _loc1_ = ManCreateManager.getIns().getMonsterBirthVo(this.ballBirthId);
         _ballId = _loc1_.mArr[0];
         zaoMonster1(_loc1_.mArr[0],_loc1_.x,_loc1_.y,_loc1_.direction);
      }
      
      private function zaoMonster1(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:SkillParam = new SkillParam();
         _loc5_.x = _loc5_.y = 0;
         _loc5_.type = 9;
         _loc5_.arrowNum = 1;
         _loc5_.shootFrame = 0;
         _loc5_.summonMonster = param1;
         _loc5_.summonCoord = new Rectangle(0,0,0,0);
         _loc5_.summonCoordType = 1;
         GameFrame.scene.Summon2(_loc5_,Vector2D.getV2(param2,param3),3,param4);
         _checkMonster = true;
      }
      
      override public function Destroy() : void
      {
         if(ball)
         {
            ball.Destroy();
         }
         ball = null;
         players = null;
         tip = null;
         super.Destroy();
      }
   }
}

