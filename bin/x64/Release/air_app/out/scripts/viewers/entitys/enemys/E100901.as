package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import prefabs.scripts.MonsterEntity;
   
   public class E100901 extends MonsterEntity
   {
      
      private var mids0:Array = [101001];
      
      private var mids1:Array = [101001];
      
      private var mids2:Array = [601005];
      
      private var mids__:Array = [[100901,101001],[601004,601005]];
      
      public function E100901(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         super.onHurted(param1,param2,param3);
         var _loc4_:Vector2D = param1.GetDirection().clone();
         this.summon(this.gameObject.Position.clone(),_loc4_);
      }
      
      private function summon(param1:Vector2D, param2:Vector2D) : void
      {
         var _loc7_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:int = GameFrame.battleModelManager.getRandom("summon") * mids1.length;
         var _loc6_:SkillParam = new SkillParam();
         _loc6_.x = _loc6_.y = 0;
         _loc6_.type = 9;
         _loc6_.arrowNum = 1;
         _loc6_.shootFrame = 0;
         var _loc5_:* = -1;
         _loc7_ = 0;
         while(_loc7_ < mids__.length)
         {
            if(mids__[_loc7_][0] == this.userVo.configVo.id)
            {
               _loc5_ = _loc7_;
               break;
            }
            _loc7_++;
         }
         if(_loc5_ > -1)
         {
            _loc3_ = 0;
            _loc4_ = [mids__[_loc5_][1]];
         }
         else
         {
            _loc4_ = this["mids" + GameFrame.battleModelManager.levelInfo.Config.difficult];
         }
         _loc3_ = 0;
         _loc6_.summonMonster = _loc4_[_loc3_];
         _loc6_.summonWuDi = true;
         _loc6_.summonCoord = new Rectangle(param1.x,param1.y - 0,0,0);
         _loc6_.summonCoordType = 4;
         _loc6_.summonDeadWay_AttackAfter = false;
         _loc6_.summonDeadWay_Idle = 8;
         _loc6_.campId = 1;
         this.gameObject.campId = 1;
         _loc6_.scaleX = 11;
         if(param2.x < 1)
         {
            _loc6_.scaleX = -11;
         }
         addSkillEntity(_loc6_,param1,param2,null,0);
      }
      
      override public function isCanHurtBy(param1:SkillParam, param2:EntityBase, param3:EntityBase) : Boolean
      {
         if(param1.skillConfig.id == 3046001)
         {
            return false;
         }
         return true;
      }
   }
}

