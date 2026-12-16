package prefabs.scripts
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import viewers.container.BattleMapBase;
   
   public class ActiveItemTriggerEntity extends TriggerEntity
   {
      
      private var open:Boolean;
      
      public function ActiveItemTriggerEntity(param1:ObjectVO)
      {
         super(param1);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.open = this.objectVo.properties.open;
      }
      
      override protected function whoEnter(param1:GameObject) : void
      {
         var _loc2_:Array = null;
         var _loc9_:int = 0;
         var _loc3_:String = null;
         var _loc6_:GameObject = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc5_:String = null;
         var _loc4_:TMXLayer = null;
         super.whoEnter(param1);
         if(this.objectVo.properties.hasOwnProperty("objs"))
         {
            _loc2_ = this.objectVo.properties.objs.split(";");
            _loc9_ = 0;
            while(_loc9_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc9_];
               _loc6_ = GameObject.FindGameObjectByName(_loc3_);
               if(_loc6_)
               {
                  _loc6_.active = open;
               }
               else
               {
                  SimpleTextLog.getIns().log2("ActiveItemTriggerEntity=" + _loc3_);
               }
               _loc9_++;
            }
         }
         if(this.objectVo.properties.hasOwnProperty("bgs"))
         {
            _loc7_ = this.objectVo.properties.bgs.split(";");
            _loc8_ = 0;
            while(_loc8_ < _loc7_.length)
            {
               _loc5_ = _loc7_[_loc8_];
               _loc4_ = BattleMapBase.Ins.map.GetLayerByName(_loc5_);
               if(_loc4_)
               {
                  _loc4_.visible = this.open;
               }
               _loc8_++;
            }
         }
      }
   }
}

