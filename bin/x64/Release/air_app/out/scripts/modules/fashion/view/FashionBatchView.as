package modules.fashion.view
{
   import com.ywxgame.face.IData;
   import com.ywxgame.models.manager.BagModelManager;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.FashionGradeVo;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   
   public class FashionBatchView extends BasicView implements IData
   {
      
      protected var itemCurr:FashionAItem;
      
      protected var itemBack:FashionAItem;
      
      protected var panelName:String;
      
      protected var txtValue:TextField;
      
      protected var propCount:int = 0;
      
      protected var itemPrev:ItemPrev;
      
      protected var itemId:int;
      
      protected var itemNum:int;
      
      public function FashionBatchView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         panelName = "batchPanel";
         itemId = 101020001;
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip(panelName);
         super.render();
         createView();
      }
      
      protected function createView() : void
      {
         propMessage = createPropBodyMessage(436,310,1,1);
         txtValue = this.createTextField(418,235,99,20,"center",14);
         itemCurr = new FashionAItem(mainPanel["prop1"]);
         itemBack = new FashionAItem(mainPanel["prop2"]);
         itemCurr.isSelfRemove = false;
         itemBack.isSelfRemove = false;
         addEvent();
         itemPrev = new ItemPrev(this.getMc("prev"));
         itemPrev.getBtn("btnSubmit").addEventListener("click",onClick);
         itemPrev.callBack = changeNumber;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc2_:Object = null;
         if(hasParam)
         {
            _loc4_ = itemBack.fashionVo.id;
            _loc3_ = itemCurr.itemVo.entityId;
            _loc2_ = {
               "targetId":_loc4_,
               "entityId":_loc3_,
               "itemId":itemId,
               "count":itemNum
            };
            this.newDispatchEvent("event-click",_loc2_);
         }
      }
      
      protected function addEvent() : void
      {
         itemCurr.newAddEventListener("change",onChange);
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         itemBack.setData(param1.data,true);
      }
      
      public function update() : void
      {
         itemCurr.update();
         itemPrev.setMaxNum(0);
         this.updateItem();
      }
      
      protected function updateItem() : void
      {
         removePropBodyAll(propMessage);
         var _loc2_:PropBody = propMessage.propBodys[0];
         var _loc3_:int = BagModelManager.getIns().commonItems.getItemNumById(itemId);
         var _loc1_:ItemVo = new ItemVo(itemId,_loc3_);
         _loc2_.addPropByItemVo(_loc1_);
         if(_loc3_ == 0)
         {
            _loc2_.addFenShu("0");
         }
         itemPrev.setData(_loc1_);
         addPropBodyEvent(propMessage);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:ItemVo = param1 as ItemVo;
         itemCurr.setData(_loc2_);
         this.updateItem();
      }
      
      protected function changeNumber(param1:int) : void
      {
         this.itemNum = param1;
         itemBack.setData(itemCurr.itemVo,true);
         this.setExp(param1,1);
      }
      
      protected function setExp(param1:int, param2:int) : void
      {
         var _loc4_:PropVo = null;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:FashionGradeVo = null;
         var _loc7_:String = null;
         var _loc3_:int = 0;
         if(itemBack.itemVo)
         {
            _loc4_ = Unify.vo(itemId) as PropVo;
            _loc8_ = int(_loc4_.attributeV2);
            _loc6_ = _loc8_ * param1;
            _loc5_ = Unify.vo(CommonConfig.fashionRefineMaxLev,"FashionGrade") as FashionGradeVo;
            _loc7_ = itemBack.fashionVo.fashionGrade;
            _loc3_ = _loc5_[_loc7_] - itemCurr.itemVo.exp;
            if(_loc6_ <= _loc3_)
            {
               itemBack.setExp(_loc6_,param2);
               updateTxtValue();
            }
            else
            {
               this.itemNum = _loc3_ / _loc8_;
               itemBack.setExp(_loc3_,param2);
               updateTxtValue();
               itemPrev.setMaxNum(this.itemNum);
               if(this.itemNum > 0)
               {
                  alert(0,"上限使用个数是" + this.itemNum);
               }
            }
         }
      }
      
      private function updateTxtValue() : void
      {
         if(txtValue)
         {
            if(itemBack.itemVo)
            {
               txtValue.text = "合成值" + itemBack.addValue;
            }
            else
            {
               txtValue.text = "";
            }
         }
      }
      
      public function get expRemain() : int
      {
         return itemBack.expRemain;
      }
      
      public function get hasParam() : Boolean
      {
         if(itemCurr.itemVo.level == itemCurr.fashionVo.fashionMaxLev && itemCurr.fashionVo.nextFashionId == -1)
         {
            alert(0,"此时装已经满级，不可以再合成");
            return false;
         }
         if(itemNum == 0)
         {
            alert(0,"道具数量不足");
            return false;
         }
         return true;
      }
      
      public function get param() : Object
      {
         var _loc6_:int = 0;
         var _loc1_:PropBody = null;
         var _loc4_:ItemVo = null;
         var _loc2_:Array = [];
         var _loc5_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < propMessage.propBodys.length)
         {
            _loc1_ = propMessage.propBodys[_loc6_];
            if(_loc1_.prop)
            {
               _loc4_ = _loc1_.prop.itemVo;
               if(_loc4_.entityId)
               {
                  _loc2_.push(_loc4_.entityId);
               }
               else
               {
                  _loc5_.push(_loc4_.id);
               }
            }
            _loc6_++;
         }
         return {
            "entityId":itemCurr.itemVo.entityId,
            "consumeEntityId":_loc2_,
            "itemId":_loc5_
         };
      }
      
      override public function dispose() : void
      {
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            propMessage.removeFromParent(true);
            propMessage = null;
            itemPrev.getBtn("btnSubmit").removeEventListener("click",onClick);
            itemCurr.removeFromParent(true);
            itemCurr = null;
            if(itemBack)
            {
               itemBack.removeFromParent(true);
               itemBack = null;
            }
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import org.moon.TextManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McNumberBar;

class ItemPrev extends BasicView
{
   
   private var mcNumberBar:McNumberBar;
   
   private var totalPage:int = 1;
   
   private var itemVo:ItemVo;
   
   private var txtNum:TextField;
   
   public var callBack:Function;
   
   public function ItemPrev(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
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
      txtNum = TextManager.createInputTextField(120,1,44,23,"none",16,16777215);
      var _loc1_:MovieClip = mainPanel["numMc"];
      _loc1_.addChild(txtNum);
      mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
      mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
      mcNumberBar.addTextItem(txtNum);
      mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
      mcNumberBar.newAddEventListener("change",onChangeNumber);
   }
   
   private function onChangeNumber(param1:MoonEvent) : void
   {
      if(totalPage > 0)
      {
         this.callBack(currentPage);
      }
      else
      {
         txtNum.text = "0";
         this.callBack(0);
      }
   }
   
   public function reset() : void
   {
      setDataUpdate();
   }
   
   private function setDataUpdate() : void
   {
      totalPage = itemVo.count;
      mcNumberBar.totalPage = totalPage;
      mcNumberBar.setCurrentPageAndUpdatePage(1);
   }
   
   public function get currentPage() : int
   {
      return mcNumberBar.currentPage;
   }
   
   public function setMaxNum(param1:int) : void
   {
      mcNumberBar.currentPage = param1;
      txtNum.text = String(param1);
   }
}
