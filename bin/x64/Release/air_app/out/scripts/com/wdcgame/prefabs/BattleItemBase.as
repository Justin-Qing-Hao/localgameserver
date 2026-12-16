package com.wdcgame.prefabs
{
   import com.wdcgame.tile.model.ObjectVO;
   
   public class BattleItemBase extends PrefabBasic
   {
      
      public function BattleItemBase(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         if(_resvo)
         {
            if(_resvo.resourceType == 11)
            {
               this.objectVo.properties.bres = getAssetUrl();
            }
            else if(_resvo.resourceType == 31)
            {
               this.objectVo.properties.dres = getAssetUrl();
            }
            else if(_resvo.resourceType == 41)
            {
               this.objectVo.properties.mres = getAssetUrl();
            }
            else if(_resvo.resourceType == 12 || _resvo.resourceType == 120)
            {
               this.objectVo.properties.dres12 = getAssetUrl();
            }
         }
         super.beforeInit();
      }
   }
}

