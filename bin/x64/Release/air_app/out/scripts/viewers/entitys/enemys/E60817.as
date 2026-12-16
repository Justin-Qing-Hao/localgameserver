package viewers.entitys.enemys
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.entitys.AttackRecViewControl;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E60817 extends MonsterEntity
   {
      
      private var _hasAttack:Boolean;
      
      public function E60817(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         needWudiEffect = false;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:AttackRecViewControl = null;
         var _loc2_:Vector.<IAIUnit> = undefined;
         super.doInAdvance(param1);
         if(_hasAttack == false && isDie == false)
         {
            _loc3_ = this.gameObject.getComponent(AttackRecViewControl) as AttackRecViewControl;
            if(_loc3_)
            {
               _loc3_.Refresh();
               _loc2_ = GetManInAttackRangeView("skill1");
               if(_loc2_.length > 0)
               {
                  this._hasAttack = true;
                  ToAttack("skill1");
               }
            }
         }
      }
   }
}

