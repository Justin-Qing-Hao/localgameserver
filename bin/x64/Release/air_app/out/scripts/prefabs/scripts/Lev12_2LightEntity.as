package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   
   public class Lev12_2LightEntity extends ComponentBase
   {
      
      private var _isComplete:Boolean;
      
      public function Lev12_2LightEntity()
      {
         super();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc4_:CheckMonsterBirthDeadEntity = null;
         var _loc2_:Lev12_2CollLightEntity = null;
         var _loc3_:Animator = null;
         super.TriggerIn(param1);
         var _loc5_:GameObject = param1 as GameObject;
         if(_loc5_)
         {
            _loc4_ = _loc5_.getComponent(CheckMonsterBirthDeadEntity) as CheckMonsterBirthDeadEntity;
            if(_loc4_)
            {
               this.gameObject.objectVo.properties["canDestroy"] = true;
            }
            _loc2_ = _loc5_.getComponent(Lev12_2CollLightEntity) as Lev12_2CollLightEntity;
            if(_loc2_)
            {
               delete this.gameObject.objectVo.properties["canDestroy"];
               _loc3_ = this.gameObject.getComponent(Animator) as Animator;
               if(_loc3_)
               {
                  _loc3_.Play("idle2");
               }
               this._isComplete = true;
            }
         }
      }
      
      public function getComplete() : Boolean
      {
         return this._isComplete;
      }
   }
}

