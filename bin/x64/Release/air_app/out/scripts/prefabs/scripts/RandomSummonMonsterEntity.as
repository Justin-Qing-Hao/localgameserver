package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.model.MonsterBirthVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import models.managers.CommandModelManager;
   import models.vo.GateWayParam;
   
   public class RandomSummonMonsterEntity extends ComponentBase
   {
      
      private var isSummon:Boolean;
      
      private var wrong_points:Array;
      
      private var right_points:Array;
      
      public function RandomSummonMonsterEntity()
      {
         super();
      }
      
      override protected function doIn1Second() : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:Boolean = false;
         _loc6_ = 0;
         _loc1_ = false;
         var _loc4_:int = 0;
         var _loc2_:GateWayParam = null;
         super.doIn1Second();
         if(!this.isSummon)
         {
            this.isSummon = true;
            this.wrong_points = [];
            this.right_points = [];
            summon();
         }
         else
         {
            _loc3_ = 0;
            _loc5_ = 0;
            _loc6_ = 0;
            while(_loc6_ < this.wrong_points.length)
            {
               _loc1_ = ManCreateManager.getIns().checkPointAllDead([this.wrong_points[_loc6_]]);
               if(_loc1_)
               {
                  _loc3_++;
               }
               _loc6_++;
            }
            if(_loc3_ >= this.gameObject.objectVo.properties.wrongNum)
            {
               CommandModelManager.missionCompleteFail("RandomSummonMonsterEntity");
               return;
            }
            _loc6_ = 0;
            while(_loc6_ < this.right_points.length)
            {
               _loc1_ = ManCreateManager.getIns().checkPointAllDead([this.right_points[_loc6_]]);
               if(_loc1_)
               {
                  _loc5_++;
               }
               _loc6_++;
            }
            if(_loc5_ >= this.right_points.length)
            {
               _loc4_ = 1;
               _loc2_ = new GateWayParam(_loc4_,0,null,true);
               ApplicationFacade.getInstance().sendNotification("CMDenterGateway",_loc2_);
            }
         }
      }
      
      private function summon() : void
      {
         var _loc9_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:MonsterBirthVO = null;
         var _loc8_:Object = JSON.parse(this.gameObject.objectVo.properties.monsterIdNum);
         var _loc1_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc3_ = _loc8_[_loc9_];
            _loc4_ = GameFrame.battleModelManager.getRandom("") * _loc3_[1].length;
            _loc7_ = int(_loc3_[0]);
            while(_loc7_ > 0)
            {
               _loc1_.push(_loc3_[1][_loc4_]);
               _loc7_--;
            }
            _loc9_++;
         }
         var _loc6_:Array = this.gameObject.objectVo.properties.births.split(",");
         _loc6_ = ArrayUtils.randArray(_loc6_);
         SimpleTextLog.getIns().log2("出生=" + _loc1_,_loc6_);
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc2_ = ManCreateManager.getIns().getMonsterBirthVo(_loc6_[_loc5_]);
            _loc2_.mArr = [_loc1_[_loc5_]];
            if(_loc1_[_loc5_] != int(this.gameObject.objectVo.properties.checkMonsterDead))
            {
               this.wrong_points.push(_loc6_[_loc5_]);
            }
            else
            {
               this.right_points.push(_loc6_[_loc5_]);
            }
            _loc5_++;
         }
         ManCreateManager.getIns().StartCreate();
      }
   }
}

