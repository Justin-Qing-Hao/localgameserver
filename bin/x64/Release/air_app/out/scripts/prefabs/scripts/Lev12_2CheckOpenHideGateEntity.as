package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class Lev12_2CheckOpenHideGateEntity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      public function Lev12_2CheckOpenHideGateEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = this.gameObject.objectVo;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:GameObject = null;
         var _loc7_:int = 0;
         var _loc6_:Lev12_2LightEntity = null;
         var _loc5_:Array = null;
         var _loc2_:String = null;
         super.doInAdvance(param1);
         var _loc3_:Array = String(this._objectVo.properties["conditionObjectNames"]).split(";");
         var _loc8_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc4_ = GameObject.FindGameObjectByName(_loc3_[_loc7_]);
            _loc6_ = _loc4_.getComponent(Lev12_2LightEntity) as Lev12_2LightEntity;
            if(_loc6_ && _loc6_.getComplete())
            {
               _loc8_.push(_loc3_[_loc7_]);
            }
            _loc7_++;
         }
         if(_loc8_.length >= _loc3_.length)
         {
            if(this._objectVo.properties.hasOwnProperty("triggerNames"))
            {
               _loc5_ = this._objectVo.properties["triggerNames"].split(";");
               _loc7_ = 0;
               while(_loc7_ < _loc5_.length)
               {
                  _loc2_ = _loc5_[_loc7_];
                  _loc4_ = GameObject.FindGameObjectByName(_loc2_);
                  if(_loc4_)
                  {
                     _loc4_.TriggerIn(this.gameObject);
                  }
                  _loc7_++;
               }
            }
            this.gameObject.Destroy();
         }
      }
   }
}

