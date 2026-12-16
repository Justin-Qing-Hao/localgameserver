package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.prefabs.scripts.ChangeOnOffEntity;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import viewers.container.BattleMapBase;
   
   public class Lev21_2Entity extends ComponentBase
   {
      
      private var rnd:Array;
      
      private var queue:Array = [];
      
      private var completeObjectNames:Array;
      
      public function Lev21_2Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc8_:int = 0;
         var _loc5_:String = null;
         var _loc4_:TMXLayer = null;
         var _loc6_:int = 0;
         _loc8_ = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         super.Awake();
         var _loc7_:Array = this.gameObject.objectVo.properties.randBg.split(";");
         rnd = MathUtils.randNum(0,1);
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.otherData)
         {
            rnd = GameFrame.battleModelManager.levelInfo.otherData.rnd;
         }
         else
         {
            GameFrame.battleModelManager.levelInfo.otherData = {"rnd":rnd};
         }
         SimpleTextLog.getIns().log2("随机=",rnd);
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc5_ = _loc7_[_loc8_];
            _loc4_ = BattleMapBase.Ins.map.GetLayerByName(_loc5_);
            if(_loc4_ && _loc8_ != rnd[0])
            {
               _loc4_.destroy();
            }
            _loc8_++;
         }
         var _loc3_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < 4)
         {
            this.queue.push(0,0);
            _loc3_.push(rnd[0],rnd[1]);
            _loc6_++;
         }
         completeObjectNames = [];
         if(this.gameObject.objectVo.properties.hasOwnProperty("completeObjectNames"))
         {
            completeObjectNames = this.gameObject.objectVo.properties.completeObjectNames.split(";");
         }
         _loc8_ = 0;
         while(_loc8_ < completeObjectNames.length)
         {
            _loc1_ = completeObjectNames[_loc8_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc2_)
            {
               _loc2_.objectVo.properties["completeState"] = "idle" + (_loc3_[_loc8_] + 1);
            }
            _loc8_++;
         }
         check();
      }
      
      private function check() : void
      {
         var _loc5_:int = 0;
         var _loc2_:String = null;
         var _loc3_:GameObject = null;
         var _loc4_:ChangeOnOffEntity = null;
         var _loc1_:TriggerEntity = null;
         var _loc6_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < completeObjectNames.length)
         {
            _loc2_ = completeObjectNames[_loc5_];
            _loc3_ = GameObject.FindGameObjectByName(_loc2_);
            _loc4_ = _loc3_.getComponent(ChangeOnOffEntity) as ChangeOnOffEntity;
            if(!_loc4_)
            {
               break;
            }
            if(_loc4_.getComplete())
            {
               _loc6_.push(_loc2_);
            }
            _loc5_++;
         }
         if(_loc6_.length == completeObjectNames.length)
         {
            _loc1_ = this.gameObject.getComponent(TriggerEntity) as TriggerEntity;
            _loc1_.TriggerEnter();
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         check();
      }
   }
}

