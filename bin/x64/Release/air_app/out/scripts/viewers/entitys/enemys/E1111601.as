package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import models.managers.BattleModelManager;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E1111601 extends MonsterEntity
   {
      
      private var _childs:Vector.<GameObject>;
      
      public function E1111601(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc6_:GameObject = null;
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         var _loc3_:ManEntity = null;
         var _loc5_:int = 0;
         if(!_childs)
         {
            _childs = new Vector.<GameObject>();
            _loc4_ = [1111602,1111603,1111604,1111605];
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               _loc6_ = BattleModelManager.getIns().getEntityByCharId(_loc4_[_loc7_]);
               _childs.push(_loc6_);
               _loc7_++;
            }
         }
         if(param1 == "skill2" || param1 == "skill3")
         {
            _loc5_ = 0;
            while(_loc5_ < _childs.length)
            {
               _loc6_ = _childs[_loc5_];
               if(_loc6_)
               {
                  _loc3_ = _loc6_.getComponent(ManEntity) as ManEntity;
                  _loc3_.ClearCurrentAI();
                  _loc3_.ToIdle();
                  _loc3_.ToAttack(param1);
               }
               _loc5_++;
            }
         }
         super.ToAttack(param1,param2);
      }
   }
}

