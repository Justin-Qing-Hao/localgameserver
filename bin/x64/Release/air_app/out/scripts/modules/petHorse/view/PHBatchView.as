package modules.petHorse.view
{
   import flash.events.MouseEvent;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   
   public class PHBatchView extends BasicView
   {
      
      private var prev:ItemPrev;
      
      private var next:ItemNext;
      
      private var itemVo:ItemVo;
      
      private var isMake:Boolean;
      
      public function PHBatchView()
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
                  next.totalPage = 1;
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
         itemVo = param1 as ItemVo;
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
         return {
            "id":itemVo.id,
            "count":prev.getTotalPage()
         };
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
import models.managers.UserModelManager;
import models.vo.ExpConfigVO;
import models.vo.pet.PetExpFeedVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.basic.BasicViewScroll;
import modules.petHorse.model.PetHorseProxy;
import modules.utils.Unify;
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
      totalPage = checkTotalPage();
      totalPage = Math.min(itemVo.count,totalPage);
      mcNumberBar.totalPage = totalPage;
      mcNumberBar.setCurrentPageAndUpdatePage(1);
   }
   
   public function checkTotalPage() : int
   {
      var _loc10_:int = 0;
      var _loc2_:ExpConfigVO = null;
      var _loc4_:PetExpFeedVo = null;
      var _loc5_:PropBody = propMessage.propBodys[0];
      var _loc9_:int = int(userVo.level);
      var _loc3_:int = 0;
      _loc10_ = 1;
      while(_loc10_ <= _loc9_)
      {
         _loc2_ = Unify.vo(_loc10_,"EXP");
         _loc3_ += _loc2_.upgradeEXP;
         _loc10_++;
      }
      var _loc7_:int = PetHorseProxy.currPetInfoVo.petItemVo.level;
      var _loc8_:int = 0;
      _loc10_ = 1;
      while(_loc10_ <= _loc7_)
      {
         _loc2_ = Unify.vo(_loc10_,"EXP");
         _loc8_ += _loc2_.upgradeEXP;
         _loc10_++;
      }
      _loc8_ += PetHorseProxy.currPetInfoVo.petUserVo.exp;
      var _loc6_:int = int(_loc5_.prop.propVo.attributeV2);
      if(_loc5_.prop.propVo.attributeV2 == "PetExpFeed")
      {
         _loc4_ = Unify.vo(UserModelManager.getIns().playerUserVo1.level,"PetExpFeed") as PetExpFeedVo;
         _loc6_ = int(_loc4_.cloneToObject()["item_" + _loc5_.prop.ID]);
      }
      return int((_loc3_ - _loc8_) / _loc6_);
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
      var _loc5_:TextField = null;
      var _loc6_:int = 0;
      var _loc4_:Object = null;
      var _loc3_:int = 0;
      if(param1.hasOwnProperty("give"))
      {
         _loc2_ = param1.give;
         _loc5_ = createTextField(0,0,10,10,"left",16);
         _loc5_.text = "本次使用获得:";
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc6_];
            _loc3_ = int(param1.pet.level);
            _loc5_.appendText("宠物经验+" + _loc4_.count + ",等级" + _loc3_);
            _loc6_++;
         }
         if(_loc2_.length == 0)
         {
            _loc5_.text = "第" + index + "次使用失败:";
         }
         addItem(_loc5_);
         _loc5_.y = _loc5_.height * (index - 1);
      }
      remain = int(totalPage - index);
      txtNum.text = "";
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
