package prefabs
{
   import com.wdcgame.prefabs.BattleItemBase;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import prefabs.scripts.GatewayEntity;
   import prefabs.scripts.TransferCircleFadeEntity;
   import prefabs.scripts.TransferCircleFadeToScreenEntity;
   
   public class Gateway extends BattleItemBase
   {
      
      TransferCircleFadeEntity;
      TransferCircleFadeToScreenEntity;
      
      public function Gateway(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         var _loc1_:Dictionary = this.objectVo.properties;
         _loc1_.active = true;
         _loc1_.body = true;
         if(!_loc1_.hasOwnProperty("bodyType"))
         {
            _loc1_.bodyType = "st";
         }
         _loc1_.tag = "items";
         _loc1_["collisionGroup"] = 268435456;
         _loc1_["collisionMask"] = 0;
         _loc1_["sensorGroup"] = 268435456;
         _loc1_["allowRotation"] = false;
         _loc1_["shapeType"] = "Polygon";
         if(this.objectVo.properties.hasOwnProperty("opened") == false)
         {
            _loc1_["opened"] = false;
         }
         _loc1_["howOpen"] = 0;
         if(this.objectVo.properties.hasOwnProperty("howOpen_AllClear") && this.objectVo.properties.howOpen_AllClear == true)
         {
            _loc1_["howOpen"] = 1;
         }
         else if(this.objectVo.properties.hasOwnProperty("howOpen_BossDead") && this.objectVo.properties.howOpen_BossDead == true)
         {
            _loc1_["howOpen"] = 2;
         }
         else if(this.objectVo.properties.hasOwnProperty("howOpen_MidsDead") && this.objectVo.properties.howOpen_MidsDead != "")
         {
            _loc1_["howOpen"] = 3;
            _loc1_["mids"] = String(this.objectVo.properties.howOpen_MidsDead).split(";");
         }
         else if(this.objectVo.properties.hasOwnProperty("howOpen_Trigger") && this.objectVo.properties.howOpen_Trigger == true)
         {
            _loc1_["howOpen"] = 4;
         }
         else if(this.objectVo.properties.hasOwnProperty("howOpen_TimeUp") && this.objectVo.properties.howOpen_TimeUp == true)
         {
            _loc1_["howOpen"] = 5;
         }
         else if(this.objectVo.properties.hasOwnProperty("howOpen_BirthDead") && this.objectVo.properties.howOpen_BirthDead != "")
         {
            _loc1_["howOpen"] = 6;
            _loc1_["mids"] = String(this.objectVo.properties.howOpen_BirthDead).split(";");
         }
         if(this.objectVo.properties.hasOwnProperty("isHowOpens"))
         {
            _loc1_["howOpens"] = [];
            if(this.objectVo.properties.hasOwnProperty("howOpen_AllClear") && this.objectVo.properties.howOpen_AllClear == true)
            {
               _loc1_["howOpens"].push(1);
            }
            if(this.objectVo.properties.hasOwnProperty("howOpen_BossDead") && this.objectVo.properties.howOpen_BossDead == true)
            {
               _loc1_["howOpens"].push(2);
            }
            if(this.objectVo.properties.hasOwnProperty("howOpen_MidsDead") && this.objectVo.properties.howOpen_MidsDead != "")
            {
               _loc1_["howOpens"].push(3);
               _loc1_["mids"] = String(this.objectVo.properties.howOpen_MidsDead).split(";");
            }
            if(this.objectVo.properties.hasOwnProperty("howOpen_Trigger") && this.objectVo.properties.howOpen_Trigger == true)
            {
               _loc1_["howOpens"].push(4);
            }
            if(this.objectVo.properties.hasOwnProperty("howOpen_TimeUp") && this.objectVo.properties.howOpen_TimeUp == true)
            {
               _loc1_["howOpens"].push(5);
            }
            if(this.objectVo.properties.hasOwnProperty("howOpen_BirthDead") && this.objectVo.properties.howOpen_BirthDead != "")
            {
               _loc1_["howOpens"].push(6);
               _loc1_["mids"] = String(this.objectVo.properties.howOpen_BirthDead).split(";");
            }
         }
         super.beforeInit();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.rigidBody.setSensor(true,this.objectVo.properties["sensorGroup"],2);
         this.gameObject.addComponent(new GatewayEntity(this.objectVo));
      }
      
      override protected function endInit() : void
      {
         super.endInit();
         if(this.objectVo.properties["opened"] == false)
         {
            this.gameObject.visible = false;
         }
         this.gameObject.mouseEnabled = this.gameObject.mouseChildren = false;
      }
   }
}

