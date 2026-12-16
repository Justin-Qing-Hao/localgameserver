package modules.union.view.utils
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.events.MouseEvent;
   
   public class UnionWhSetBuy extends UnionWhBuy
   {
      
      private var items:Array = [];
      
      public function UnionWhSetBuy(param1:String)
      {
         super(param1);
      }
      
      override protected function initialization() : void
      {
         var _loc1_:int = 0;
         this.initView();
         names = ["btn_close","btn_sure"];
         _loc1_ = 0;
         while(_loc1_ < names.length)
         {
            this.addBtnEventByName(names[_loc1_]);
            _loc1_++;
         }
         if(!UnionManager.getIns().jobFmzUp)
         {
            this.hide("btn_sure");
         }
         this.createTitleText(236,502,355,"",1112,"left",16);
      }
      
      override protected function initView() : void
      {
         type = "whSetBuy";
         this.mainPanel = this.addMovieClip(type);
         this.createItem();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ <= 4)
         {
            _loc1_ = new Item(this.getMc("numMc" + _loc2_));
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         switch(param1.target.name)
         {
            case "btn_close":
               this.removeFromParent();
               break;
            case "btn_sure":
               _loc3_ = [];
               _loc4_ = 0;
               while(_loc4_ < items.length)
               {
                  _loc3_.push(items[_loc4_].number);
                  _loc4_++;
               }
               _loc2_ = {
                  "buyItemLimit":_loc3_,
                  "type":type
               };
               this.newDispatchEvent("event-click",_loc2_);
               this.removeFromParent();
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(items.length > 0)
         {
            _loc1_ = 0;
            while(_loc1_ < items.length)
            {
               items[_loc1_].update();
               _loc1_++;
            }
         }
      }
   }
}

import com.ywxgame.models.manager.UnionManager;
import flash.display.MovieClip;
import flash.text.TextField;
import models.configs.CommonConfig;
import modules.basic.BasicView;
import org.moon.TextManager;
import org.moon.sun.McButton;
import org.moon.sun.McNumberBar;

class Item extends BasicView
{
   
   protected var mcNumberBar:McNumberBar;
   
   private var txtName:TextField;
   
   private var txtNumber:TextField;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.txtName = this.createTextField(0,1,55,25,"left",18);
      this.txtNumber = this.createTextField(372,1,55,25,"left",18);
      this.addItem(this.txtName);
      this.addItem(this.txtNumber);
      this.createMcNumberBar();
      this.update();
   }
   
   protected function createMcNumberBar() : void
   {
      var createMcButton:* = function(param1:String, param2:MovieClip):McButton
      {
         var _loc3_:McButton = new McButton();
         _loc3_.buttonmc = param2[param1];
         return _loc3_;
      };
      mcNumberBar = new McNumberBar();
      var txt:TextField = TextManager.createInputTextField(220,1,44,23,"none",16,6233605);
      var numMc:MovieClip = this.mainPanel;
      numMc.addChild(txt);
      txt.text = "1";
      mcNumberBar.addMcItem(createMcButton("btn_remove",numMc),"remove");
      mcNumberBar.addMcItem(createMcButton("btn_add",numMc),"add");
      mcNumberBar.addTextItem(txt);
   }
   
   public function update() : void
   {
      var _loc2_:int = int(this.mainPanel.name.split("Mc")[1]);
      var _loc1_:int = int(CommonConfig.uninJobBuyNum.split(";")[_loc2_]);
      mcNumberBar.totalPage = _loc1_;
      mcNumberBar.setCurrentPageAndUpdatePage(UnionManager.getIns().getMyBuyNumber(_loc2_));
      this.txtName.text = UnionManager.getIns().getMyJobName(_loc2_);
      this.txtNumber.text = "1~" + _loc1_;
   }
   
   public function get number() : int
   {
      return mcNumberBar.currentPage;
   }
}
