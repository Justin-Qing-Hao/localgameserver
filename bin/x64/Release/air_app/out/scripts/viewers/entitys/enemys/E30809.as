package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import prefabs.scripts.ManEntity;
   
   public class E30809 extends ManEntity
   {
      
      private var bossId0:int = 30709;
      
      private var bossId1:int = 30759;
      
      private var bossId2:int = 30769;
      
      private var mids0:Array = [30109,30209,30409];
      
      private var mids1:Array = [30159,30259,30459];
      
      private var mids2:Array = [30169,30269,30469];
      
      private var _currentNum:int = 0;
      
      private var _total:int = 6;
      
      public function E30809(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function addSkillEntity(param1:SkillParam, param2:Vector2D, param3:Vector2D, param4:Vector.<String>, param5:Number) : void
      {
         var _loc8_:int = 0;
         var _loc6_:BuffConfigVO = null;
         var _loc7_:Array = param1.buffTo1Ids;
         if(_loc7_)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc7_.length)
            {
               _loc6_ = BuffManager.getIns().getBuffConfigById(_loc7_[_loc8_]);
               if(_loc6_)
               {
                  _loc6_.toWhoByMid = this["bossId" + GameFrame.battleModelManager.levelInfo.Config.difficult];
               }
               _loc8_++;
            }
         }
         super.addSkillEntity(param1,param2,param3,param4,param5);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         GameFrame.juggler.delayCall(summon,5);
      }
      
      private function summon() : void
      {
         if(isDie)
         {
            return;
         }
         var _loc1_:int = GameFrame.battleModelManager.getRandom("summon") * mids1.length;
         var _loc3_:SkillParam = new SkillParam();
         _loc3_.x = _loc3_.y = 0;
         _loc3_.type = 9;
         _loc3_.arrowNum = 1;
         _loc3_.shootFrame = 0;
         var _loc2_:Array = this["mids" + GameFrame.battleModelManager.levelInfo.Config.difficult];
         _loc3_.summonMonster = _loc2_[_loc1_];
         _loc3_.summonCoord = new Rectangle(0,0,0,0);
         _loc3_.summonCoordType = 1;
         addSkillEntity(_loc3_,this.GetPosition().clone(),this.GetDirection().clone(),null,0);
         _currentNum = _currentNum + 1;
         if(_currentNum < _total)
         {
            GameFrame.juggler.delayCall(summon,5);
         }
      }
      
      override public function GoToDie() : void
      {
         var _loc1_:int = 0;
         if(isDie == false)
         {
            _loc1_ = _currentNum;
            while(_loc1_ < _total)
            {
               summon();
               _loc1_++;
            }
         }
         super.GoToDie();
      }
   }
}

