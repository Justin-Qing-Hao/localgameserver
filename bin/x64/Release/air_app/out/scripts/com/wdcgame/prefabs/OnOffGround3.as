package com.wdcgame.prefabs
{
   import com.wdcgame.prefabs.scripts.OnOffGroundEntity3;
   import com.wdcgame.tile.model.ObjectVO;
   import nape.phys.Material;
   
   public class OnOffGround3 extends BattleItemBase
   {
      
      public function OnOffGround3(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         var _loc1_:String = null;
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
         var _loc2_:int = 512;
         if(this.objectVo.properties.hasOwnProperty("tag"))
         {
            _loc1_ = this.objectVo.properties.tag;
            switch(_loc1_)
            {
               case "ground":
                  _loc2_ = 256;
                  break;
               case "wall":
                  _loc2_ = 1024;
            }
         }
         this.objectVo.properties["collisionGroup"] = _loc2_;
         this.objectVo.properties["sensorGroup"] = _loc2_;
         this.objectVo.properties["collisionMask"];
         super.beforeInit();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.rigidBody.material = new Material(0,1,0);
         this.gameObject.addComponent(new OnOffGroundEntity3(this.objectVo));
      }
   }
}

