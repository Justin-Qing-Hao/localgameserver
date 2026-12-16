package modules.garden.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import models.vo.module.GardenPlantVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class GardenBagView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var datas:Array = [];
      
      public function GardenBagView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("bagPanel");
         super.render();
         this.createItem();
         this.setData();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 8;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,4,2,0,155,103);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:GardenPlantVo = null;
         datas = ItemVoManager.getIns().getConfigVosByKey("GardenPlant");
         total = datas.length;
         _loc2_ = 0;
         while(_loc2_ < total)
         {
            _loc1_ = datas[_loc2_];
            _loc1_.ownSeedNum = BagModelManager.getIns().getUseItemNumById(_loc1_.seedPropId);
            _loc2_++;
         }
         Unify.arraySortByParams(datas,["ownSeedNum","order"],true);
         this.createNumPageBar(total,475,495);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(datas[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      public function update() : void
      {
         if(items.length > 0)
         {
            updateViewer(recordPage);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.BagModelManager;
import flash.text.TextField;
import models.vo.module.GardenPlantVo;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView implements IData
{
   
   private var txtNum:TextField;
   
   private var vo:GardenPlantVo;
   
   private var iconLoad:IconLoad;
   
   private var mcBtn:McMoreButton;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClipAt("seedItem");
      txtNum = createTextField(8,125,138,23);
      iconLoad = new IconLoad();
      this.addChild(iconLoad);
      iconLoad.x = 14;
      iconLoad.y = 6;
      mcBtn = createMcMoreButton("mcBtn");
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:Object = {"type":mcBtn.currentPage};
      if(mcBtn.currentPage == 0)
      {
         _loc2_["plantId"] = vo.id;
      }
      this.newDispatchEvent("event-click",_loc2_);
   }
   
   public function setData(param1:Object) : void
   {
      this.vo = param1 as GardenPlantVo;
      vo.ownSeedNum = BagModelManager.getIns().getUseItemNumById(vo.seedPropId);
      txtNum.text = ItemVoManager.getIns().getPropName(vo.seedPropId) + "x" + vo.ownSeedNum;
      iconLoad.load(iconLoad.getIconUrlByType("garden",vo.icon));
      if(vo.ownSeedNum == 0)
      {
         mcBtn.currentPage = 1;
      }
      else
      {
         mcBtn.currentPage = 0;
      }
   }
   
   override public function dispose() : void
   {
      if(mcBtn)
      {
         mcBtn.removeFromParent(true);
         mcBtn = null;
      }
   }
}
