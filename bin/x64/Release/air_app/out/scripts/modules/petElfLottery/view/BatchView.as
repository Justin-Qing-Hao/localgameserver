package modules.petElfLottery.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.events.MouseEvent;
   import models.vo.pet.PetElfLotteryVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   
   public class BatchView extends BasicView
   {
      
      private var prev:ItemPrev;
      
      private var next:ItemNext;
      
      private var itemVo:ItemVo;
      
      private var vo:PetElfLotteryVo;
      
      private var isMake:Boolean;
      
      public function BatchView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("batchPanel");
         super.render();
         prev = new ItemPrev(mainPanel["prev"]);
         next = new ItemNext(mainPanel["next"]);
         prev.getBtn("btnStart").addEventListener("click",onClick);
         initData();
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         switch(param1.currentTarget.name)
         {
            case "btnStart":
               if(prev.hasCan)
               {
                  prev.getMainPanel().visible = false;
                  next.getMainPanel().visible = true;
                  isMake = true;
                  next.totalPage = prev.getTotalPage();
                  this.start();
               }
               else
               {
                  alert(0,"道具不足");
               }
               break;
            case "btnStop":
               isMake = false;
               next.stopHandler();
               break;
            case "btnReturn":
               prev.getMainPanel().visible = true;
               next.getMainPanel().visible = false;
               next.removeData();
               prev.reset();
               break;
            case "btnContinue":
               next.continueHandler();
               isMake = true;
               this.start();
         }
      }
      
      private function start() : void
      {
         this.newDispatchEvent("event-click");
         next.continueHandler();
      }
      
      public function setData(param1:Object) : void
      {
         prev.getMainPanel().visible = true;
         next.getMainPanel().visible = false;
         vo = param1 as PetElfLotteryVo;
         itemVo = new ItemVo(Number(vo.consume_subType));
         itemVo.count = BagModelManager.getIns().getUseItemNumById(itemVo.id);
         initData();
      }
      
      public function updateData(param1:Object) : void
      {
         if(next)
         {
            next.updateData(param1);
         }
      }
      
      private function initData() : void
      {
         if(prev && itemVo)
         {
            prev.setData(itemVo);
            next.removeData();
         }
      }
      
      public function get isContinue() : Boolean
      {
         return isMake && next.remain > 0;
      }
      
      public function get data() : Object
      {
         return {"id":vo.id};
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.basic.BasicViewScroll;
import modules.double11Dog.model.D11DProxy;
import modules.utils.prop.ItemType;
import modules.utils.prop.PropBody;
import org.moon.TextManager;
import org.moon.sun.McNumberBar;

class ItemPrev extends BasicView
{
   
   private var mcNumberBar:McNumberBar;
   
   private var totalPage:int = 1;
   
   private var itemVo:ItemVo;
   
   public function ItemPrev(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      propMessage = createPropBodyMessage(166,113,1,1);
      this.mainPanel.addChild(propMessage);
      getBtn("btnMax").addEventListener("click",onClick);
      createMcNumberBar();
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
   }
   
   public function setData(param1:Object) : void
   {
      itemVo = param1 as ItemVo;
      setDataUpdate();
   }
   
   private function createMcNumberBar() : void
   {
      mcNumberBar = new McNumberBar();
      var _loc2_:TextField = TextManager.createInputTextField(120,1,44,23,"none",16,16777215);
      var _loc1_:MovieClip = mainPanel["numMc"];
      _loc1_.addChild(_loc2_);
      _loc2_.text = "1";
      mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
      mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
      mcNumberBar.addTextItem(_loc2_);
      mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
   }
   
   public function reset() : void
   {
      setDataUpdate();
   }
   
   private function setDataUpdate() : void
   {
      removePropBodyAll(propMessage);
      var _loc1_:PropBody = propMessage.propBodys[0];
      _loc1_.addPropByItemVo(itemVo.clone);
      addPropBodyEvent(propMessage);
      totalPage = itemVo.count;
      mcNumberBar.totalPage = totalPage;
      mcNumberBar.setCurrentPageAndUpdatePage(1);
   }
   
   public function getTotalPage() : int
   {
      return mcNumberBar.currentPage;
   }
   
   public function get hasCan() : Boolean
   {
      return true;
   }
}

class ItemNext extends BasicViewScroll
{
   
   private var index:int = 1;
   
   public var totalPage:int = 1;
   
   public var remain:int = 1;
   
   private var txtNum:TextField;
   
   public function ItemNext(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      continueHandler();
      createScroll(370,5,357,265);
      mainPanel.addChild(container);
      mainPanel.addChild(scrollBar);
      scrollBar.isAutoBottom = true;
      txtNum = createTextField(4,288,187,25,"left");
      mainPanel.addChild(txtNum);
   }
   
   public function removeData() : void
   {
      index = 1;
      remain = 1;
      container.removeChildren();
   }
   
   public function updateData(param1:Object) : void
   {
      var _loc2_:Array = null;
      var _loc6_:TextField = null;
      var _loc7_:int = 0;
      var _loc4_:Object = null;
      var _loc5_:Object = null;
      if(param1.hasOwnProperty("give"))
      {
         _loc2_ = param1.give;
         _loc6_ = createTextField(0,0,10,10,"left",16);
         _loc6_.text = "第" + index + "次使用获得:";
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc7_];
            if(ItemType.isSeven(_loc4_.type))
            {
               _loc4_.id = _loc4_.subType;
               _loc6_.appendText(ItemVoManager.getIns().getPropName(_loc4_.id) + "X" + _loc4_.count);
            }
            else if(_loc4_.type == "coin")
            {
               _loc6_.appendText(ItemType.getMoneyName(_loc4_.subType) + "X" + _loc4_.count);
               if(String(_loc4_.subType).split("_")[0] == "dog")
               {
                  _loc5_ = ItemVoManager.getIns().getConfigData("ObjectType");
                  for each(var _loc3_:Object in _loc5_)
                  {
                     if(_loc3_.subType == _loc4_.subType)
                     {
                        D11DProxy.doubleDogVo.addDog(_loc4_.subType);
                     }
                  }
               }
            }
            _loc7_++;
         }
         if(_loc2_.length == 0)
         {
            _loc6_.text = "第" + index + "次使用失败:";
         }
         addItem(_loc6_);
         _loc6_.y = _loc6_.height * (index - 1);
      }
      remain = int(totalPage - index);
      txtNum.text = "剩余使用次数：" + remain;
      index = Number(index) + 1;
      if(remain == 0)
      {
         overHandler();
      }
   }
   
   public function overHandler() : void
   {
   }
   
   public function stopHandler() : void
   {
   }
   
   public function continueHandler() : void
   {
   }
}
