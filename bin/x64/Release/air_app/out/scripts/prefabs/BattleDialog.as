package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import models.managers.UserModelManager;
   import prefabs.scripts.BattleDialogEntity;
   
   public class BattleDialog extends PrefabBasic
   {
      
      public function BattleDialog(param1:ObjectVO)
      {
         var _loc2_:Dictionary = param1.properties;
         _loc2_["body"] = true;
         _loc2_["shapeType"] = "Polygon";
         _loc2_["active"] = true;
         if(_loc2_.hasOwnProperty("show_level"))
         {
            if(UserModelManager.getIns().playerUserVo1.level < _loc2_.show_level)
            {
               _loc2_["active"] = false;
            }
         }
         _loc2_["whoTriggerTag"] = "player";
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         rigidBody.setSensor(true,268435456,2);
         this.gameObject.addComponent(new BattleDialogEntity(this.objectVo));
      }
   }
}

