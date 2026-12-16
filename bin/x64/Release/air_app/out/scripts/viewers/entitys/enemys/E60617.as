package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import prefabs.scripts.MonsterEntity;
   
   public class E60617 extends MonsterEntity
   {
      
      private var mids0:Array = [60817];
      
      private var mids1:Array = [60857];
      
      private var mids2:Array = [60867];
      
      private var mids3:Array = [60817];
      
      private var mids__:Array = [[1041001,1042001],[1041002,1042002],[1041003,1042003],[1041004,1042004],[1041005,1042005],[1041006,1042006],[1041007,1042007],[1041008,1042008],[1041009,1042009],[1041010,1042010],[1041011,1042012],[1041012,1042012],[904701,904711],[1800214,1800215],[1800314,1800315]];
      
      public function E60617(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function addSkillEntity(param1:SkillParam, param2:Vector2D, param3:Vector2D, param4:Vector.<String>, param5:Number) : void
      {
         if(param1.shootAssetLink == "skill3_3")
         {
            summon(param2,param3);
         }
         else
         {
            super.addSkillEntity(param1,param2,param3,param4,param5);
         }
      }
      
      private function summon(param1:Vector2D, param2:Vector2D) : void
      {
         var _loc7_:int = 0;
         var _loc4_:Array = null;
         if(isDie)
         {
            return;
         }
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
         _loc6_.summonMonster = _loc4_[_loc3_];
         _loc6_.summonWuDi = true;
         _loc6_.summonCoord = new Rectangle(param1.x,param1.y - 0,0,0);
         _loc6_.summonCoordType = 4;
         _loc6_.summonDeadWay_AttackAfter = true;
         _loc6_.summonDeadWay_Idle = 8;
         addSkillEntity(_loc6_,param1,param2,null,0);
      }
   }
}

