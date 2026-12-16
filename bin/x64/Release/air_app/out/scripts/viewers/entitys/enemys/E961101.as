package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.utils.Vector2D;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   import prefabs.scripts.TransferCircleFade;
   
   public class E961101 extends MonsterEntity
   {
      
      private var _pauseAI:Boolean;
      
      private var _checkPlayer:Object;
      
      private var _delayTime:Number;
      
      private var transferCircleFade:TransferCircleFade;
      
      public function E961101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:TransferCircleFade = null;
         super.doInAdvance(param1);
         if(this.has961103() && !this._pauseAI)
         {
            this.CanAI = false;
            this.PauseCurrentAI();
            this._pauseAI = true;
            _loc2_ = new TransferCircleFade(null);
            _loc2_.ToPosition(Vector2D.weak(3600,680),this.getPlayer(),1);
            this.transferCircleFade = _loc2_;
         }
         if(isNaN(this._delayTime) == false)
         {
            this._delayTime -= param1;
            if(this._delayTime <= 0)
            {
               this._delayTime = NaN;
               this.CanAI = true;
               this.StartCurrentAI();
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:TransferCircleFade = null;
         super.doIn1Second();
         if(this._pauseAI)
         {
            if(!has961103())
            {
               this._pauseAI = false;
               _loc1_ = new TransferCircleFade(this.onFadeComplete);
               _loc1_.ToPosition(Vector2D.weak(600,680),this.getPlayer(),1);
               this.transferCircleFade = _loc1_;
            }
         }
         if(this._checkPlayer)
         {
            onFadeComplete();
         }
      }
      
      private function onFadeComplete() : void
      {
         var _loc2_:CharEntity = null;
         var _loc3_:Boolean = true;
         var _loc1_:GameObject = this.getPlayer();
         if(_loc1_)
         {
            _loc2_ = _loc1_.getComponent(CharEntity) as CharEntity;
            if(_loc2_)
            {
               if(_loc2_.isDie || _loc2_.deleted)
               {
                  _loc3_ = false;
               }
            }
         }
         else
         {
            _loc3_ = false;
         }
         this._checkPlayer = !_loc3_;
         if(_loc3_)
         {
            this._delayTime = 1;
         }
      }
      
      override public function get CanAI() : Boolean
      {
         if(this._pauseAI)
         {
            return false;
         }
         return super.CanAI;
      }
      
      private function has961103() : Boolean
      {
         return GameFrame.battleModelManager.getEntityByCharId(961103);
      }
      
      override public function isWudi() : Boolean
      {
         var _loc1_:Boolean = super.isWudi();
         if(!_loc1_)
         {
            _loc1_ = has961103();
         }
         return _loc1_;
      }
      
      private function getPlayer() : GameObject
      {
         var _loc1_:GameObject = null;
         var _loc3_:int = 0;
         var _loc2_:UserVO = null;
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc3_ = 0;
            while(_loc3_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc2_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc3_]);
               if(_loc2_ && _loc2_.isDie == false && _loc2_.isNotJoinBattle == false && _loc2_.isMe)
               {
                  _loc1_ = GameFrame.battleModelManager.getEntityByUserVo(_loc2_);
                  break;
               }
               _loc3_++;
            }
         }
         if(!_loc1_)
         {
            _loc1_ = UserModelManager.getIns().getPlayerHorses();
         }
         return _loc1_;
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(this.transferCircleFade)
         {
            this.transferCircleFade.Destroy();
            this.transferCircleFade = null;
         }
      }
   }
}

