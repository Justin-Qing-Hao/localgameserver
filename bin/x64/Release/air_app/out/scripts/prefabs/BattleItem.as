package prefabs
{
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.prefabs.BattleItemBase;
   import com.wdcgame.tile.model.ObjectVO;
   import prefabs.scripts.BattleItemEntity;
   
   public class BattleItem extends BattleItemBase
   {
      
      public function BattleItem(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         if(this.objectVo.properties.hasOwnProperty("body") == false)
         {
            this.objectVo.properties["body"] = true;
         }
         if(this.objectVo.properties.hasOwnProperty("shapeType") == false)
         {
            this.objectVo.properties["shapeType"] = "Polygon";
         }
         this.objectVo.properties["collisionGroup"] = 0;
         this.objectVo.properties["sensorGroup"] = 0;
         if(this.objectVo.properties["campId"] == 2)
         {
            this.objectVo.properties["collisionGroup"] = 1048576;
            this.objectVo.properties["sensorGroup"] = 1048576;
            this.objectVo.properties["collisionMask"] = CollisionGroup.SKILL_ROLE;
         }
         else if(this.objectVo.properties["campId"] == 1)
         {
            this.objectVo.properties["collisionGroup"] = 2;
            this.objectVo.properties["sensorGroup"] = 2;
            this.objectVo.properties["collisionMask"] = CollisionGroup.SKILL_MONSTER;
         }
         super.beforeInit();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.rigidBody.setSensor(true,this.rigidBody.collisionGroup,this.rigidBody.collisionMask);
         this.gameObject.addComponent(new BattleItemEntity(this.objectVo));
      }
   }
}

