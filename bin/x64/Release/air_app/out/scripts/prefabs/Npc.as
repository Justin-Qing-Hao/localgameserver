package prefabs
{
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import prefabs.scripts.NpcEntity;
   
   public class Npc extends PrefabBasic
   {
      
      private var uvo:UserVOBase;
      
      public function Npc(param1:ObjectVO, param2:UserVOBase, param3:SkillParam, param4:Object, param5:Boolean = true)
      {
         if(param4)
         {
            param1.properties["active"] = param4.properties["active"];
            param1.properties["mouseEnabled"] = param4.properties["mouseEnabled"];
         }
         this.uvo = param2;
         super(param1);
      }
      
      override protected function getAssetUrl() : String
      {
         this.manConfig = ManModelManager.getIns().getNPCById(this.objectVo.properties.manId);
         return super.getAssetUrl();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.gameObject.addComponent(new NpcEntity(uvo));
      }
   }
}

