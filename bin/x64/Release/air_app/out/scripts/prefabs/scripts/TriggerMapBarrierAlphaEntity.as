package prefabs.scripts
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.LayerVO;
   import com.wdcgame.tile.model.ObjectVO;
   import viewers.container.BattleMapBase;
   
   public class TriggerMapBarrierAlphaEntity extends TriggerEntity
   {
      
      public var barrierAlphaByTrigger:Number;
      
      public function TriggerMapBarrierAlphaEntity(param1:ObjectVO)
      {
         super(param1);
         if(param1.properties.hasOwnProperty("barrierAlphaByTrigger"))
         {
            this.barrierAlphaByTrigger = param1.properties.barrierAlphaByTrigger;
         }
      }
      
      override protected function inTriggerTargetName(param1:String) : void
      {
         var _loc2_:LayerVO = null;
         super.inTriggerTargetName(param1);
         var _loc3_:TMXLayer = BattleMapBase.Ins.map.GetLayerByName(param1);
         if(_loc3_)
         {
            if(isNaN(this.barrierAlphaByTrigger) == false)
            {
               _loc3_.alpha = this.barrierAlphaByTrigger;
            }
            else
            {
               _loc2_ = _loc3_.layerVo;
               _loc3_.alpha = _loc2_.properties.barrierAlphaByTrigger;
            }
         }
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:String = null;
         var _loc3_:GameObject = null;
         super.OnCollisionEnter(param1);
         if(_enters.length > 0)
         {
            _loc4_ = this._objectVo.properties["triggerNames"].split(";");
            _loc5_ = 0;
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc2_ = _loc4_[_loc5_];
               _loc3_ = GameObject.FindGameObjectByName(_loc2_);
               if(_loc3_)
               {
                  _loc3_.TriggerIn(this.gameObject);
               }
               inTriggerTargetName(_loc2_);
               _loc5_++;
            }
         }
      }
      
      override protected function outTriggerTargetName(param1:String) : void
      {
         var _loc3_:TMXLayer = null;
         var _loc2_:LayerVO = null;
         super.outTriggerTargetName(param1);
         if(_enters.length == 0)
         {
            _loc3_ = BattleMapBase.Ins.map.GetLayerByName(param1);
            if(_loc3_)
            {
               _loc2_ = _loc3_.layerVo;
               _loc3_.alpha = 1;
            }
         }
      }
      
      override public function OnSensorOnGoing(param1:Collision2D) : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:String = null;
         var _loc3_:GameObject = null;
         super.OnSensorOnGoing(param1);
         if(_enters.length > 0)
         {
            _loc4_ = this._objectVo.properties["triggerNames"].split(";");
            _loc5_ = 0;
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc2_ = _loc4_[_loc5_];
               _loc3_ = GameObject.FindGameObjectByName(_loc2_);
               if(_loc3_)
               {
                  _loc3_.TriggerIn(this.gameObject);
               }
               inTriggerTargetName(_loc2_);
               _loc5_++;
            }
         }
      }
   }
}

