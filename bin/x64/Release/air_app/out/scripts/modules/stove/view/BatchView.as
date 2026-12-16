package modules.stove.view
{
   import flash.events.MouseEvent;
   import models.vo.module.ComposeVo;
   import modules.basic.BasicView;
   
   public class BatchView extends BasicView
   {
      
      private var prev:ItemPrev;
      
      private var next:ItemNext;
      
      private var comVo:ComposeVo;
      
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
         next.getBtn("btnStop").addEventListener("click",onClick);
         next.getBtn("btnReturn").addEventListener("click",onClick);
         next.getBtn("btnContinue").addEventListener("click",onClick);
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
         comVo = param1 as ComposeVo;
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
         if(prev && comVo)
         {
            prev.setData(comVo);
            next.removeData();
         }
      }
      
      public function get isContinue() : Boolean
      {
         return isMake && next.remain > 0;
      }
      
      public function get data() : Object
      {
         return {"composeId":comVo.id};
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.ConsumeManager;
import com.ywxgame.models.vo.ConsumeVo;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ComposeVo;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.basic.BasicViewScroll;
import modules.utils.Unify;
import modules.utils.prop.ItemType;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.TextManager;
import org.moon.sun.McNumberBar;

class ItemPrev extends BasicView
{
   
   private var mcNumberBar:McNumberBar;
   
   private var totalPage:int = 1;
   
   private var positions:Array = new Array(166,128,92,60,22);
   
   private var comVo:ComposeVo;
   
   private var _hasCan:Boolean;
   
   private var propMessageTarget:PropMessage;
   
   public function ItemPrev(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      propMessage = createPropBodyMessage(20,39,5,5,11);
      propMessageTarget = createPropBodyMessage(124,175,2,2,12);
      this.mainPanel.addChild(propMessage);
      this.mainPanel.addChild(propMessageTarget);
      getBtn("btnMax").addEventListener("click",onClick);
      createMcNumberBar();
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
   }
   
   public function setData(param1:Object) : void
   {
      comVo = param1 as ComposeVo;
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
      var _loc9_:int = 0;
      var _loc8_:ConsumeVo = null;
      var _loc2_:PropBody = null;
      var _loc5_:ItemVo = null;
      var _loc4_:Array = null;
      _hasCan = false;
      var _loc3_:int = 0;
      removePropBodyAll(propMessage);
      removePropBodyAll(propMessageTarget);
      var _loc7_:Vector.<ConsumeVo> = ConsumeManager.getIns().getShowValues(comVo);
      Unify.hide(propMessage.array);
      var _loc6_:Array = [];
      _loc9_ = 0;
      while(_loc9_ < _loc7_.length)
      {
         _loc8_ = _loc7_[_loc9_];
         _loc2_ = propMessage.propBodys[_loc9_];
         _loc5_ = new ItemVo();
         _loc5_.setItemIdNum(_loc8_.id);
         _loc2_.addPropByItemVo(_loc5_);
         _loc2_.visible = true;
         _loc2_.addFenShu(_loc8_.numFormat,_loc8_.colorItem);
         if(_loc8_.hasItem)
         {
            _loc3_++;
            _loc4_ = _loc8_.numFormat.split("/");
            _loc6_.push(int(int(_loc4_[0]) / int(_loc4_[1])));
         }
         _loc9_++;
      }
      if(_loc3_ == _loc7_.length)
      {
         _hasCan = true;
      }
      var _loc1_:int = int(_loc7_.length);
      propMessage.x = positions[_loc1_ - 1];
      _loc5_ = new ItemVo();
      _loc5_.setItemIdNum(comVo.targetId);
      propMessageTarget.propBodys[0].addPropByItemVo(_loc5_);
      if(comVo.specialPropId == -1)
      {
         propMessageTarget.x = 163;
         Unify.hide(propMessageTarget.propBodys[1]);
      }
      else
      {
         propMessageTarget.x = 124;
         _loc5_ = new ItemVo();
         _loc5_.setItemIdNum(comVo.specialPropId);
         propMessageTarget.propBodys[1].addPropByItemVo(_loc5_);
      }
      addPropBodyEvent(propMessage);
      addPropBodyEvent(propMessageTarget);
      _loc6_.sort(16);
      totalPage = _loc6_[0];
      mcNumberBar.totalPage = totalPage;
      mcNumberBar.setCurrentPageAndUpdatePage(1);
   }
   
   public function getTotalPage() : int
   {
      return mcNumberBar.currentPage;
   }
   
   public function get hasCan() : Boolean
   {
      return _hasCan;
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
      var _loc4_:TextField = null;
      var _loc5_:int = 0;
      var _loc3_:Object = null;
      if(param1.hasOwnProperty("give"))
      {
         _loc2_ = param1.give;
         _loc4_ = createTextField(0,0,10,10,"left",16);
         _loc4_.text = "第" + index + "次炼制获得:";
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc5_];
            if(ItemType.isSeven(_loc3_.type))
            {
               _loc3_.id = _loc3_.subType;
               _loc4_.appendText(ItemVoManager.getIns().getPropName(_loc3_.id) + "X" + _loc3_.count + " ");
            }
            _loc5_++;
         }
         if(_loc2_.length == 0)
         {
            _loc4_.text = "第" + index + "次炼制失败:";
         }
         addItem(_loc4_);
         _loc4_.y = _loc4_.height * (index - 1);
      }
      remain = int(totalPage - index);
      txtNum.text = "剩余炼制次数：" + remain;
      index = Number(index) + 1;
      if(remain == 0)
      {
         overHandler();
      }
   }
   
   public function overHandler() : void
   {
      getBtn("btnStop").visible = false;
      getBtn("btnReturn").visible = true;
      getBtn("btnContinue").visible = true;
      buttonIsGray(getBtn("btnContinue"),true);
   }
   
   public function stopHandler() : void
   {
      getBtn("btnStop").visible = false;
      getBtn("btnReturn").visible = true;
      getBtn("btnContinue").visible = true;
      buttonIsGray(getBtn("btnContinue"),false);
   }
   
   public function continueHandler() : void
   {
      getBtn("btnStop").visible = true;
      getBtn("btnReturn").visible = false;
      getBtn("btnContinue").visible = false;
   }
}
