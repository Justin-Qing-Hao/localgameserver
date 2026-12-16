package modules.warehouse
{
   import modules.BasicModule;
   import modules.mall.view.SeekItemView;
   import org.moon.event.MoonEvent;
   
   public class WarehouseModule extends BasicModule
   {
      
      private var bag:ItemBag;
      
      private var warehouse:WarehouseBag;
      
      protected var seekView:SeekItemView;
      
      protected var findName:String;
      
      public function WarehouseModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         bag = new ItemBag(mainPanel["bag"]);
         warehouse = new WarehouseBag(mainPanel["warehouse"]);
         bag.newAddEventListener("change",onClick);
         warehouse.newAddEventListener("change",onClick);
         bag.newAddEventListener("event-click",onClick);
         warehouse.newAddEventListener("event-click",onClick);
         bag.newAddEventListener("BAG_EXTEND",onClick);
         warehouse.newAddEventListener("BAG_EXTEND",onClick);
         seekView = new SeekItemView(mainPanel["seekPanel"]);
         seekView.setMaxChars(4);
         seekView.setTextWidth(80);
         seekView.newAddEventListener("complete",onSeekCom);
      }
      
      protected function onSeekCom(param1:*) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_.type == 0)
         {
            this.findName = param1.data.name;
            bag.seekName(this.findName);
            warehouse.seekName(this.findName);
         }
         else
         {
            this.findName = null;
            bag.seekName(null);
            warehouse.seekName(null);
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.type == "change")
         {
            bag.setIndex(int(param1.data));
            warehouse.setIndex(int(param1.data));
         }
         else if(param1.type == "event-click")
         {
            this.addCover(1);
            this.newDispatchEvent(param1.type,param1.data,param1.dataType);
         }
         else if(param1.type == "BAG_EXTEND")
         {
            this.newDispatchEvent(param1.type,param1.data);
         }
      }
      
      public function updateItem() : void
      {
         bag.updateItem();
         warehouse.updateItem();
         this.removeCover();
      }
      
      override public function dispose() : void
      {
         if(bag)
         {
            bag.dispose();
            bag = null;
            warehouse.dispose();
            warehouse = null;
         }
         super.dispose();
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import flash.display.MovieClip;
import flash.utils.setTimeout;
import models.configs.CommonConfig;
import models.vo.players.BagVO;
import models.vo.players.ItemVo;
import modules.backpack.view.BagView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class ItemBag extends BagView
{
   
   protected var type:int;
   
   protected var sName:String;
   
   public function ItemBag(param1:MovieClip)
   {
      types = ["equipment","item common","item use"];
      this.mainPanel = param1;
      super();
      this.setTypes();
      this.type = 0;
   }
   
   protected function setTypes() : void
   {
   }
   
   override protected function updateSpirit() : void
   {
   }
   
   override protected function initialization() : void
   {
      onePageNum = 25;
      propMessage = this.createPropBodyMessage(0,38,onePageNum,5,5,5);
      mainPanel.addChild(propMessage);
      tabbar = this.getMcTabBar(["btn0","btn1","btn2"]);
      mainPanel["btn0"].visible = 0;
      tabbar.tabbarIndex = 1;
      this.updateIndex();
   }
   
   public function seekName(param1:String, param2:Boolean = true) : void
   {
      var _loc3_:BagVO = null;
      var _loc5_:IIterator = null;
      var _loc4_:ItemVo = null;
      this.sName = param1;
      if(param1)
      {
         bm.type = types[tabbar.tabbarIndex];
         _loc3_ = new BagVO();
         _loc3_.itemMax = 50;
         _loc5_ = bm.iterator;
         _loc5_.reset();
         while(_loc5_.hasNext())
         {
            _loc4_ = _loc5_.next() as ItemVo;
            if(Unify.seekName(param1,_loc4_.configVo.name))
            {
               _loc3_.addItem(_loc4_);
            }
         }
         bm.setCurrentBag(_loc3_);
      }
      if(param2)
      {
         setCurrentBag();
         createBarNum();
      }
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      this.newDispatchEvent("change",tabbar.tabbarIndex);
   }
   
   public function setIndex(param1:int) : void
   {
      tabbar.setTabbarIndexNoEvent(param1);
      this.updateIndex();
   }
   
   protected function setCurrentBag() : void
   {
      hasLock = !this.sName;
      if(this.sName)
      {
         seekName(this.sName,false);
      }
      else
      {
         bm.type = types[tabbar.tabbarIndex];
      }
   }
   
   override protected function onNumberBarChange(param1:MoonEvent) : void
   {
      this.setCurrentBag();
      super.onNumberBarChange(param1);
   }
   
   override public function updateItem() : void
   {
      this.setCurrentBag();
      super.updateItem();
   }
   
   protected function updateIndex() : void
   {
      this.setCurrentBag();
      createBarNum();
   }
   
   override protected function createBarNum() : void
   {
      this.createBarNumByMax(CommonConfig.packMaxNum);
   }
   
   protected function createBarNumByMax(param1:int) : void
   {
      var _loc2_:int = bm.itemMax + 25;
      _loc2_ = _loc2_ > param1 ? param1 : _loc2_;
      this.createNumPageBarNew(_loc2_,185,363);
      if(numberBar)
      {
         mainPanel.addChild(numberBar);
      }
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop && param1.type == "mouseOver")
      {
         TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
      }
      else
      {
         this.newDispatchEvent("event-click",_loc2_.prop.itemVo,type);
      }
   }
   
   override public function dispose() : void
   {
      this.removePropBodyAll(propMessage);
      propMessage.removeFromParent(true);
      propMessage = null;
   }
}

class WarehouseBag extends ItemBag
{
   
   public function WarehouseBag(param1:MovieClip)
   {
      super(param1);
      this.type = 1;
   }
   
   override protected function setTypes() : void
   {
      types = ["equipment","item common wh","item use wh"];
      typeNames = ["装备仓库","材料仓库","消耗品仓库"];
      openBackIndex = 4;
      setTimeout(this.updateIndex,50);
   }
   
   override protected function createBarNum() : void
   {
      this.createBarNumByMax(CommonConfig.wareHouseMaxNum);
   }
}
