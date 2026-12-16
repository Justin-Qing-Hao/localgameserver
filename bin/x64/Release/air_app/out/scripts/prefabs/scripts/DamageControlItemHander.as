package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class DamageControlItemHander extends ComponentBase
   {
      
      private var objectVo:ObjectVO;
      
      private var onOffParam:Object;
      
      private var useCurr:Boolean;
      
      public function DamageControlItemHander(param1:ObjectVO)
      {
         super();
         this.objectVo = param1;
         onOffParam = JSON.parse(this.objectVo.properties.triggers).param;
      }
      
      override public function Awake() : void
      {
         super.Awake();
      }
      
      public function OnDamage(param1:*, param2:EntityBase, param3:SkillParam, param4:int, param5:int) : void
      {
         var _loc7_:Array = null;
         var _loc10_:int = 0;
         var _loc9_:Object = null;
         var _loc8_:GameObject = null;
         var _loc6_:CollectPowerEntity = null;
         if(this.onOffParam)
         {
            _loc7_ = this.onOffParam.trigger;
            if(_loc7_)
            {
               _loc10_ = 0;
               while(_loc10_ < _loc7_.length)
               {
                  _loc9_ = _loc7_[_loc10_];
                  _loc8_ = GameObject.FindGameObjectByName(_loc9_.name);
                  if(_loc8_)
                  {
                     if(_loc9_.func == "CollectPowerEntity.addPower")
                     {
                        if(_loc9_.useCurr || _loc9_.value == -1 && _loc9_.value_skill == 1)
                        {
                           _loc9_.value = param5;
                           _loc9_.useCurr = true;
                        }
                        _loc6_ = _loc8_.getComponent(CollectPowerEntity) as CollectPowerEntity;
                        _loc6_.addPower(param2.gameObject,_loc9_.value);
                     }
                  }
                  _loc10_++;
               }
            }
         }
      }
   }
}

