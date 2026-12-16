package modules.petQualityUp.view
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.PetHorseManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class PetListView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var petVos:Array = [];
      
      public function PetListView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("listPanel");
         super.render();
         initPet();
      }
      
      private function initPet() : void
      {
         var _loc1_:IIterator = PetHorseManager.getIns().iterator;
         _loc1_.reset();
         while(_loc1_.hasNext())
         {
            petVos.push(_loc1_.next());
         }
         Unify.arraySortByParams(petVos,["isArearPk","fightPower"],true);
         this.createItem();
      }
      
      private function createItem() : void
      {
         var _loc1_:Item = null;
         var _loc2_:int = 0;
         onePageNum = 6;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(getMovieClip("listItem"));
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,1,1,99,83);
         createNumPageBar(PetHorseManager.getIns().petNumber,204,525);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         this.updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.setData(petVos[_loc3_]);
               _loc2_.visible = true;
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(isActivity)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.dispose();
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import modules.petQualityUp.view.PetItem;

class Item extends PetItem
{
   
   public function Item(param1:MovieClip)
   {
      super(param1);
      icon.gotoAndStop(1);
   }
}
