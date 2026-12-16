package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.prefabs.scripts.ChangeOnOffEntity;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.SimpleTextLog;
   
   public class TriggerLev2_1Entity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var body:IComponent;
      
      private var _cb:Collision2D;
      
      public function TriggerLev2_1Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = TriggerEntity(this.gameObject.getComponent(TriggerEntity)).objectVo;
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         checkconditionObjectNames();
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         _cb = param1;
      }
      
      private function checkconditionObjectNames() : void
      {
         var _loc5_:GameObject = null;
         var _loc11_:int = 0;
         var _loc10_:ChangeOnOffEntity = null;
         var _loc1_:Boolean = false;
         var _loc6_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:Array = String(this._objectVo.properties["conditionObjectNames"]).split(";");
         var _loc9_:Array = String(this._objectVo.properties["completeObjectNames"]).split(";");
         var _loc12_:Array = [];
         _loc11_ = 0;
         while(_loc11_ < _loc2_.length)
         {
            _loc5_ = GameObject.FindGameObjectByName(_loc2_[_loc11_]);
            _loc10_ = _loc5_.getComponent(ChangeOnOffEntity) as ChangeOnOffEntity;
            if(!_loc10_)
            {
               break;
            }
            if(_loc10_.getComplete())
            {
               _loc12_.push(_loc2_[_loc11_]);
            }
            _loc11_++;
         }
         if(_loc12_.length == _loc9_.length)
         {
            _loc1_ = true;
            _loc6_ = 0;
            while(_loc6_ < _loc12_.length)
            {
               if(_loc9_.indexOf(_loc12_[_loc6_]) == -1)
               {
                  _loc1_ = false;
                  return;
               }
               _loc6_++;
            }
            if(this._objectVo.properties.hasOwnProperty("otherCondition"))
            {
               _loc1_ = true;
               _loc4_ = JSON.parse(this._objectVo.properties.otherCondition);
               if(_loc4_.properties)
               {
                  _loc3_ = _loc4_.names;
                  _loc7_ = 0;
                  while(_loc7_ < _loc3_.length)
                  {
                     _loc5_ = GameObject.FindGameObjectByName(_loc3_[_loc7_]);
                     if(_loc5_)
                     {
                        if(_loc5_.objectVo && _loc5_.objectVo.properties)
                        {
                           for(var _loc8_:String in _loc4_.properties)
                           {
                              if(_loc5_.objectVo.properties[_loc8_] != _loc4_.properties[_loc8_])
                              {
                                 _loc1_ = false;
                                 SimpleTextLog.getIns().log2("otherCondition",_loc5_.name,_loc8_,"=" + _loc5_.objectVo.properties[_loc8_]);
                              }
                           }
                        }
                     }
                     _loc7_++;
                  }
                  if(!_loc1_)
                  {
                     return;
                  }
               }
            }
            onEnter();
            return;
         }
      }
      
      private function onEnter() : void
      {
         var _loc1_:String = null;
         var _loc4_:GameObject = null;
         var _loc5_:Array = null;
         var _loc7_:int = 0;
         _loc5_ = null;
         _loc7_ = 0;
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         if(this._objectVo.properties.hasOwnProperty("triggerNames"))
         {
            _loc5_ = this._objectVo.properties["triggerNames"].split(";");
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length)
            {
               _loc1_ = _loc5_[_loc7_];
               _loc4_ = GameObject.FindGameObjectByName(_loc1_);
               _loc4_.TriggerIn(this.gameObject);
               _loc7_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("triggerPlayNames"))
         {
            _loc5_ = this._objectVo.properties["triggerPlayNames"].split(";");
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length)
            {
               _loc1_ = _loc5_[_loc7_];
               _loc4_ = GameObject.FindGameObjectByName(_loc1_);
               _loc4_.TriggerInPlay(this.gameObject);
               _loc7_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("onDeleteDelotherNames"))
         {
            _loc2_ = this._objectVo.properties.onDeleteDelotherNames;
            _loc3_ = _loc2_.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc1_ = _loc3_[_loc6_];
               _loc4_ = GameObject.FindGameObjectByName(_loc1_);
               _loc4_.Destroy();
               _loc6_++;
            }
         }
         Debug.Log("onEnter",this);
         this.gameObject.Destroy();
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         super.OnSensorExit(param1);
         _cb = null;
      }
   }
}

