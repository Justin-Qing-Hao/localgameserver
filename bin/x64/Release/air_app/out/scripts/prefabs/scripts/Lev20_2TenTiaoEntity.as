package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   
   public class Lev20_2TenTiaoEntity extends ComponentBase
   {
      
      public function Lev20_2TenTiaoEntity()
      {
         super();
      }
      
      public function hitMove(param1:GameObject, param2:int) : void
      {
         var _loc3_:BattleItemEntity = this.gameObject.getComponent(BattleItemEntity) as BattleItemEntity;
         param2 *= -1;
         _loc3_.ResetHitSwitchDir(param2);
         _loc3_.TriggerMove();
      }
   }
}

