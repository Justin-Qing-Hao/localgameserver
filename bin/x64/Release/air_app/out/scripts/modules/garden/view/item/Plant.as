package modules.garden.view.item
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.net.vo.AssetVO;
   import flash.display.MovieClip;
   import models.vo.module.GardenPlantVo;
   import models.vo.module.ItemVoManager;
   
   public class Plant extends BasicGardenItem
   {
      
      private var effect:MovieClip;
      
      private var fruit:Fruit;
      
      public function Plant()
      {
         super();
      }
      
      public function setFruit(param1:Fruit) : void
      {
         this.fruit = param1;
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc3_:GardenPlantVo = null;
         var _loc2_:AssetVO = null;
         super.setData(param1);
         if(mainPanel == null)
         {
            _loc3_ = ItemVoManager.getIns().getConfigVoById(soilVo.plantId,"GardenPlant") as GardenPlantVo;
            _loc2_ = new AssetVO(AssetsURL.PATH + "assets/cartoon/garden/" + _loc3_.url,"swf",{"name":_loc3_.url});
            ResourceManager.getIns().addAssetVo(_loc2_,true,_loc3_.url);
            this.moduleName = _loc3_.url;
            AssetManager.getIns().loadAsset(_loc2_.url,"swf",onLoadComplete,onProgree);
         }
         else
         {
            onLoadComplete([]);
         }
      }
      
      protected function onProgree(... rest) : void
      {
      }
      
      protected function onLoadComplete(... rest) : void
      {
         if(isActivity && mainPanel == null)
         {
            mainPanel = addMovieClipAt("plant");
            mainPanel.stop();
            effect = mainPanel["effect"];
            effect.stop();
            effect.visible = false;
            effect.addFrameScript(effect.totalFrames - 1,effectOver);
            mainPanel.addFrameScript(mainPanel.totalFrames - 1,showFruit);
         }
         growUp(remainTime);
      }
      
      public function growUp(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(mainPanel)
         {
            _loc2_ = 4;
            _loc3_ = Math.ceil(_loc2_ - param1 / soilVo.needTime * _loc2_);
            if(_loc3_ == _loc2_ && param1 > 3000)
            {
               _loc3_ = _loc2_ - 1;
            }
            mainPanel.gotoAndStop(_loc3_);
         }
      }
      
      private function showFruit() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < mainPanel.numChildren)
         {
            _loc2_ = mainPanel.getChildByName("s" + _loc3_) as MovieClip;
            if(_loc2_)
            {
               _loc2_.gotoAndStop("s1");
               _loc1_.push(_loc2_);
            }
            _loc3_++;
         }
         fruit.setFruit(_loc1_);
      }
      
      override public function playAction() : void
      {
         fruit.playAction();
      }
      
      override public function playEffect() : void
      {
         if(effect)
         {
            effect.play();
            effect.visible = true;
         }
      }
      
      override public function removeData() : void
      {
         if(mainPanel)
         {
            fruit.removeData();
            this.removeChild(mainPanel);
            mainPanel = null;
         }
         super.removeData();
      }
      
      protected function effectOver() : void
      {
         effect.gotoAndStop(1);
         effect.visible = false;
      }
   }
}

