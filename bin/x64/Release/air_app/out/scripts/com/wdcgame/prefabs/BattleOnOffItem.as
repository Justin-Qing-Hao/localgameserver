package com.wdcgame.prefabs
{
   import com.wdcgame.prefabs.scripts.ChangeOnOffEntity;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class BattleOnOffItem extends BattleItemBase
   {
      
      public function BattleOnOffItem(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         if(this.objectVo.properties.hasOwnProperty("body") == false)
         {
            this.objectVo.properties["body"] = true;
         }
         if(this.objectVo.properties.hasOwnProperty("active") == false)
         {
            this.objectVo.properties["active"] = true;
         }
         if(this.objectVo.properties.hasOwnProperty("shapeType") == false)
         {
            this.objectVo.properties["shapeType"] = "Polygon";
         }
         this.objectVo.properties["campId"] = 0;
         if(this.objectVo.properties["campId"] == 2)
         {
            this.objectVo.properties["collisionGroup"] = 128;
            this.objectVo.properties["sensorGroup"] = 128;
            this.objectVo.properties["collisionMask"];
         }
         else
         {
            this.objectVo.properties["collisionGroup"] = 0;
            this.objectVo.properties["sensorGroup"] = 0;
            this.objectVo.properties["collisionMask"] = 0;
            this.objectVo.properties["sensorMask"] = 0;
         }
         super.beforeInit();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.rigidBody.setSensor(true,this.objectVo.properties["sensorGroup"],this.objectVo.properties["sensorMask"]);
         this.gameObject.addComponent(new ChangeOnOffEntity(this.objectVo));
      }
   }
}

