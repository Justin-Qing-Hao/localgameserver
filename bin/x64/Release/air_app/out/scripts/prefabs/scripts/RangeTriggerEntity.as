package prefabs.scripts
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class RangeTriggerEntity extends TriggerEntity
   {
      
      public function RangeTriggerEntity(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function onEnter() : void
      {
         super.onEnter();
      }
      
      override protected function whoExit(param1:GameObject) : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:String = null;
         var _loc3_:GameObject = null;
         super.whoExit(param1);
         if(this._enters.length == 0)
         {
            if(this.objectVo.properties.hasOwnProperty("onExitTriggerNames"))
            {
               _loc4_ = this.objectVo.properties["onExitTriggerNames"].split(";");
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  _loc2_ = _loc4_[_loc5_];
                  _loc3_ = GameObject.FindGameObjectByName(_loc2_);
                  if(_loc3_)
                  {
                     _loc3_.TriggerIn(this.gameObject);
                  }
                  _loc5_++;
               }
            }
         }
      }
   }
}

