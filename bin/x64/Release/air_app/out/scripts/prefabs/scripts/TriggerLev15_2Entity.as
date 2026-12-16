package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import viewers.entitys.enemys.E150601;
   
   public class TriggerLev15_2Entity extends ComponentBase
   {
      
      private var boss:GameObject;
      
      public function TriggerLev15_2Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc2_:E150601 = null;
         super.TriggerIn(param1);
         if(!this.boss)
         {
            this.boss = GameFrame.battleModelManager.getEntityByCharId(this.gameObject.objectVo.properties.mid);
         }
         if(boss)
         {
            _loc2_ = boss.getComponent(E150601) as E150601;
            if(_loc2_)
            {
               _loc2_.OnHitBattleItem(param1.getComponent(BattleItemEntity));
            }
         }
      }
   }
}

