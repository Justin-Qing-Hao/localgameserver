package prefabs.scripts
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   
   public class StayShiRenHuaEntity extends StayTriggerEntity
   {
      
      private var _isTriggered:Boolean;
      
      private var target:CharEntity;
      
      private var idle1TriggerGa:GameObject;
      
      public function StayShiRenHuaEntity(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         if(this.target && (this.target.CurrentState == "idle" || !this.target.CurrentState) && _isTriggered)
         {
            this._isTriggered = false;
         }
         super.doInAdvance(param1);
         if(this.target && this.objectVo.properties.idle1TriggerNames)
         {
            SimpleTextLog.getIns().log2("-----------idle1TriggerNames-");
            if(!idle1TriggerGa)
            {
               idle1TriggerGa = GameObject.FindGameObjectByName(this.objectVo.properties.idle1TriggerNames);
            }
            idle1TriggerGa.active = this.target.CurrentState == "idle1";
         }
         if(this.target && this.target.CurrentState == "skill2")
         {
            this._isTriggered = false;
         }
      }
      
      override protected function toTrigger() : void
      {
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         if(_isTriggered)
         {
            return;
         }
         this._isTriggered = true;
         super.toTrigger();
         var _loc3_:Array = this._objectVo.properties["triggerNames"].split(";");
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc2_)
            {
               this.target = _loc2_.getComponent(CharEntity) as CharEntity;
            }
            _loc4_++;
         }
      }
   }
}

