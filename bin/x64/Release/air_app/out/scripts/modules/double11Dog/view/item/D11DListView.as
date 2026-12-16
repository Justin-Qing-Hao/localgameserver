package modules.double11Dog.view.item
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.basic.BasicViewNumPageArrowNoText;
   import modules.double11Dog.model.D11DProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class D11DListView extends BasicViewNumPageArrowNoText
   {
      
      public function D11DListView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("listPanel");
         super.render();
         this.initData();
         this.createItem();
         this.createMcNumberBar();
         this.addEvent("btn_close");
      }
      
      private function addEvent(param1:String) : void
      {
         this.getBtn(param1).addEventListener("click",onClick);
      }
      
      private function removeEvent(param1:String) : void
      {
         this.getBtn(param1).addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            this.removeFromParent();
         }
      }
      
      protected function onCheck(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      private function initData() : void
      {
         this.setVosData(D11DProxy.doubleDogVo.codeLog);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 6;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onCheck);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,5,303,190);
      }
      
      public function update() : void
      {
         this.setVosData(D11DProxy.doubleDogVo.codeLog);
         mcNumberBar.setCurrentPageAndUpdatePage(1);
         mcNumberBar.totalPage = Math.ceil(total / onePageNum);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.double11Dog.model.D11DProxy;
import modules.utils.Unify;

class Item extends BasicView implements IData
{
   
   private var txtName:TextField;
   
   private var txtCode:TextField;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("listItem");
      this.txtName = this.createTextField(7,2,98,25,"left",18);
      this.txtCode = this.createTextField(104,2,156,25,"left",18);
      this.getBtn("btn").addEventListener("click",onClick);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      Unify.copyString(this.txtCode.text,"",-1);
      this.newDispatchEvent("event-click",{
         "activeId":D11DProxy.commonVo.startActivityId,
         "cdkey":txtCode.text
      });
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:Array = param1 as Array;
      this.txtName.text = Unify.vo(_loc2_[1],"Double11Dog").name;
      this.txtCode.text = _loc2_[2];
   }
   
   override public function dispose() : void
   {
      this.getBtn("btn").removeEventListener("click",onClick);
      super.dispose();
   }
}
