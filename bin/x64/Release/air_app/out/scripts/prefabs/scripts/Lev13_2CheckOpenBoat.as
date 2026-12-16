package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class Lev13_2CheckOpenBoat extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      public function Lev13_2CheckOpenBoat()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = this.gameObject.objectVo;
      }
      
      override protected function doIn1Second() : void
      {
         var _loc3_:GameObject = null;
         var _loc5_:int = 0;
         var _loc4_:Array = null;
         var _loc1_:String = null;
         super.doIn1Second();
         var _loc2_:Array = String(this._objectVo.properties["conditionObjectNames"]).split(";");
         var _loc6_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = GameObject.FindGameObjectByName(_loc2_[_loc5_]);
            if(!_loc3_)
            {
               _loc6_.push(_loc2_[_loc5_]);
            }
            _loc5_++;
         }
         if(_loc6_.length >= _loc2_.length)
         {
            if(this._objectVo.properties.hasOwnProperty("triggerNames"))
            {
               _loc4_ = this._objectVo.properties["triggerNames"].split(";");
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  _loc1_ = _loc4_[_loc5_];
                  _loc3_ = GameObject.FindGameObjectByName(_loc1_);
                  if(_loc3_)
                  {
                     _loc3_.TriggerIn(this.gameObject);
                  }
                  _loc5_++;
               }
            }
            this.gameObject.Destroy();
         }
      }
   }
}

