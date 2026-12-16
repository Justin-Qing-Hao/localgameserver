package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import prefabs.scripts.MonsterEntity;
   import prefabs.scripts.TriggerOnlyEntity;
   
   public class E170501 extends MonsterEntity
   {
      
      public function E170501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
         E170901;
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc7_:GameObject = null;
         var _loc3_:TriggerOnlyEntity = null;
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:GameObject = null;
         super.ToAttack(param1,param2);
         if(CurrentState == "skill3")
         {
            _loc7_ = GameObject.FindGameObjectByName("triggerMovewater");
            if(_loc7_)
            {
               _loc3_ = _loc7_.getComponent(TriggerOnlyEntity) as TriggerOnlyEntity;
               if(_loc3_)
               {
                  _loc3_.TriggerIn(this.gameObject);
               }
            }
            _loc6_ = ["下雨触发器"];
            _loc5_ = 0;
            while(_loc5_ < _loc6_.length)
            {
               _loc4_ = GameObject.FindGameObjectByName(_loc6_[_loc5_]);
               if(_loc4_)
               {
                  _loc4_.TriggerIn(this.gameObject);
               }
               _loc5_++;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:BuffVO = null;
         super.doInAdvance(param1);
         if(CurrentState == "skill5" || CurrentState == "protect")
         {
            if(this._animator.currentFrame > 15)
            {
               _loc3_ = Number(this.manConfig.custom.skill5BuffId);
               _loc2_ = BuffManager.getIns().getEntityBuffByBuffConfigId(this,_loc3_);
               if(!_loc2_)
               {
                  BuffManager.getIns().removeEntityBuffByBuffId(this,[27001601]);
                  this.ToIdle();
                  this.ToAttack("attack2");
               }
            }
         }
      }
   }
}

