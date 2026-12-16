package modules.loverDay.view.item
{
   import com.ywxgame.face.IData;
   import com.ywxgame.models.manager.LoverDayManager;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPageArrowNoText;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   
   public class LDListView extends BasicViewNumPageArrowNoText
   {
      
      private var txtTip:TextField;
      
      public function LDListView(param1:String)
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
         this.addEvent("btnBuy");
         this.addEvent("btnCopy");
         this.createText();
      }
      
      private function createText() : void
      {
         txtTip = TextManager.createTextMultiline(251,367,436,46,16);
         this.addChild(txtTip);
         txtTip.text = Unify.tip(760);
      }
      
      private function addEvent(param1:String) : void
      {
         if(this.getBtn(param1))
         {
            this.getBtn(param1).addEventListener("click",onClick);
         }
      }
      
      private function removeEvent(param1:String) : void
      {
         if(this.getBtn(param1))
         {
            this.getBtn(param1).addEventListener("click",onClick);
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               this.removeFromParent();
               break;
            case "btnBuy":
               this.newDispatchEvent("add");
               break;
            case "btnCopy":
               _loc3_ = "";
               _loc4_ = 0;
               while(_loc4_ < vos.length)
               {
                  _loc3_ += vos[_loc4_] + "\n";
                  _loc4_++;
               }
               Unify.copyString(_loc3_);
         }
      }
      
      protected function onCheck(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      private function initData() : void
      {
         this.setVosData(LoverDayManager.getIns().codes);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 4;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onCheck);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,5,319,161);
      }
      
      public function update() : void
      {
         if(mcNumberBar)
         {
            this.setVosData(LoverDayManager.getIns().codes);
            mcNumberBar.totalPage = Math.ceil(total / onePageNum);
            mcNumberBar.setCurrentPageAndUpdatePage(1);
            updatePos();
         }
      }
      
      public function updatePos() : void
      {
         this.showHideArrow();
         this.getBtn("btnCopy").visible = vos.length >= 2;
         if(total == 0)
         {
            this.getBtn("btnBuy").y = 311;
            txtTip.y = 255;
         }
         else
         {
            this.getBtn("btnBuy").y = 423;
            txtTip.y = 367;
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:IData = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               Sprite(_loc2_).visible = true;
               _loc2_.setData({
                  "index":int(_loc3_ + 1),
                  "code":vos[_loc3_]
               });
            }
            _loc4_++;
         }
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
      this.txtName = this.createTextField(2,5,98,25,"left",18);
      this.txtCode = this.createTextField(85,5,156,25,"left",18);
      this.getBtn("btn").addEventListener("click",onClick);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      Unify.copyString(this.txtCode.text);
   }
   
   public function setData(param1:Object) : void
   {
      this.txtName.text = "爱心码" + param1.index + "：";
      this.txtCode.text = param1.code;
   }
   
   override public function dispose() : void
   {
      this.getBtn("btn").removeEventListener("click",onClick);
      super.dispose();
   }
}
