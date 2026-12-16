package modules.arena.view
{
   import models.vo.module.ItemVoManager;
   import modules.arena.model.ArenaProxy;
   import modules.basic.BasicView;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class ArenaReportView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var datas:Array = [];
      
      public function ArenaReportView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("reportPanel");
         super.render();
         createTextField(57,130,414,25,"left",18,0).text = ItemVoManager.getIns().getTipsContentById(277);
         createItem();
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 10;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this,this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,39,162);
         Unify.hide(items);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         var self:BasicView = this;
         var item:Item = e.currentTarget as Item;
         var array:Array = [String(ArenaProxy.challengeVo.challengeAgainTicket),Unify.getMoneyName(this.moduleName == "arena" ? "arenaMoney" : "petArenaMoney",false)];
         var tips:String = ItemVoManager.getIns().getTipIdAndReplaces(289,"num",array);
         againSure(0,tips).backFunction = (function():*
         {
            var back:Function;
            return back = function():void
            {
               self.newDispatchEvent("event-click",{"targetId":item.targetId});
            };
         })();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:int = int(param1.index);
         var _loc6_:Array = param1.rows;
         _loc6_.reverse();
         datas = [];
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc3_ = String(_loc6_[_loc5_]).split(" ");
            _loc4_ = int(_loc3_[1]);
            if(_loc4_ == _loc2_)
            {
               datas.push(_loc3_);
            }
            _loc5_++;
         }
         createNumPageBar(datas.length,470,525);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc4_ = _loc5_ + param1 * onePageNum;
            if(_loc4_ < datas.length)
            {
               _loc3_ = datas[_loc4_];
               _loc2_ = items[_loc5_];
               _loc2_.visible = true;
               _loc2_.setData(_loc3_);
            }
            _loc5_++;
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
               _loc1_.removeEventListener("click",onClick);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import flash.display.SimpleButton;
import flash.display.Sprite;
import flash.events.MouseEvent;
import models.managers.DateModelManager;
import models.vo.module.ItemVoManager;
import modules.basic.BasicListItem;
import org.moon.TipsManager;

class Item extends BasicListItem
{
   
   private var btn:SimpleButton;
   
   public var targetId:String;
   
   public function Item(param1:Sprite, param2:String)
   {
      super(param1,0,0,param2);
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("reportItem");
      btn = this.addBtnEventByName("btn");
      btn.visible = false;
      txtName = createTextField(42,5,700,25,"left");
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click");
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc11_:int = 0;
      var _loc17_:Array = param1 as Array;
      var _loc13_:Number = Number(_loc17_[0]);
      var _loc2_:Boolean = _loc17_[3] == 1;
      targetId = _loc17_[2];
      var _loc15_:String = _loc17_[4];
      var _loc6_:Boolean = _loc17_[5] == 0;
      var _loc10_:int = int(_loc17_[6]);
      var _loc7_:String = DateModelManager.getIns().getFullDateTimeHz(_loc13_);
      if(_loc6_ == true)
      {
         if(_loc2_)
         {
            _loc11_ = 284;
         }
         else
         {
            _loc11_ = 283;
         }
      }
      else if(_loc2_)
      {
         _loc11_ = 286;
      }
      else
      {
         _loc11_ = 285;
      }
      var _loc16_:String = ItemVoManager.getIns().getTipsContentById(_loc11_);
      var _loc8_:String = _loc16_.split(";")[0];
      var _loc3_:String = _loc8_.split("name")[0];
      var _loc4_:String = _loc8_.split("name")[1];
      var _loc9_:String = _loc16_.split(";")[1] || "";
      if(_loc9_ != "")
      {
         _loc9_ = _loc9_.replace("num",_loc10_);
      }
      var _loc14_:Array = [_loc7_ + " " + _loc3_,_loc15_,_loc4_,_loc9_];
      var _loc5_:Array = ["#5F1E05","#FF6600","#5F1E05","#FF0000"];
      var _loc12_:String = TipsManager.selectColors(_loc14_,_loc5_,true);
      txtName.htmlText = _loc12_;
      if(_loc6_ == false && _loc2_ == false)
      {
         btn.visible = true;
      }
      else
      {
         btn.visible = false;
      }
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn");
      btn = null;
      super.dispose();
   }
}
