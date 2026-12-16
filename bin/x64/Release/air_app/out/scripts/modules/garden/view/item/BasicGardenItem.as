package modules.garden.view.item
{
   import models.vo.module.GardenPlantVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.garden.iface.IGardenItem;
   import modules.garden.model.SoilVo;
   import modules.utils.Unify;
   
   public class BasicGardenItem extends BasicView implements IGardenItem
   {
      
      protected var soilVo:SoilVo;
      
      protected var plantVo:GardenPlantVo;
      
      public function BasicGardenItem()
      {
         super();
      }
      
      private function setConfigData() : void
      {
         plantVo = ItemVoManager.getIns().getConfigVoById(soilVo.plantId,"GardenPlant") as GardenPlantVo;
      }
      
      public function get remainTime() : Number
      {
         return Unify.getRemainTime(soilVo.finishTime);
      }
      
      public function setData(param1:Object) : void
      {
         soilVo = param1 as SoilVo;
         setConfigData();
      }
      
      public function updateData(param1:Object) : void
      {
         soilVo = param1 as SoilVo;
         setConfigData();
      }
      
      public function removeData() : void
      {
         soilVo = null;
         plantVo = null;
      }
      
      public function playAction() : void
      {
      }
      
      public function playEffect() : void
      {
      }
      
      public function get svo() : SoilVo
      {
         return soilVo;
      }
      
      public function get fertilizerData() : Array
      {
         return [plantVo.fertilizePropNum,plantVo.name];
      }
      
      override public function dispose() : void
      {
         removeData();
         super.dispose();
      }
   }
}

