package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E190501 extends MonsterEntity
   {
      
      private var sons:Array = [];
      
      public function E190501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:Boolean = false;
         var _loc3_:int = 0;
         super.doIn1Second();
         var _loc2_:BuffVO = BuffManager.getIns().getEntityBuffByBuffConfigId(this,52000401);
         if(_loc2_)
         {
            _loc1_ = true;
            _loc3_ = 0;
            while(_loc3_ < this.sons.length)
            {
               if(GameObject(this.sons[_loc3_]).deleted == false)
               {
                  _loc1_ = false;
                  break;
               }
               _loc3_++;
            }
            if(_loc1_)
            {
               this.sons.length = 0;
               BuffManager.getIns().removeEntityBuffByBuffId(this,[52000401]);
            }
         }
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc2_:CharEntity = null;
         super.OnSummon(param1);
         if(param1)
         {
            _loc2_ = param1.getComponent(CharEntity) as CharEntity;
            this.sons.push(param1);
         }
      }
   }
}

