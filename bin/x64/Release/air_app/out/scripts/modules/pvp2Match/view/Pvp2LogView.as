package modules.pvp2Match.view
{
   import com.ywxgame.models.manager.PvpMatchManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   
   public class Pvp2LogView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var datas:Array = [];
      
      public function Pvp2LogView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("logPanel");
         super.render();
         this.createItem();
         this.setData(null);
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
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,136,88);
         Unify.hide(items);
      }
      
      public function setData(param1:Object) : void
      {
         datas = PvpMatchManager.getIns().pvp2Vo.log;
         createNumPageBar(datas.length,459,495);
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

import flash.display.SimpleButton;
import flash.display.Sprite;
import models.managers.DateModelManager;
import models.vo.module.ItemVoManager;
import modules.basic.BasicListItem;
import modules.utils.TipEvent;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicListItem
{
   
   public var btn:SimpleButton;
   
   public var targetId:String;
   
   private var cdKey:String;
   
   private var tipEvent:TipEvent;
   
   public function Item(param1:Sprite, param2:String)
   {
      super(param1,0,0,param2);
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("logItem");
      txtName = createTextField(14,8,700,25,"left");
      tipEvent = new TipEvent(mainPanel);
   }
   
   override public function setData(param1:Object) : void
   {
      var start:Number;
      var isWin:Number;
      var name:String;
      var names:Array;
      var winCount:int;
      var isShowBtn:Boolean;
      var timeStr:String;
      var id:int;
      var color:String;
      var winConStr:String;
      var str:String;
      var data:Object = param1;
      var array:Array = String(data).split(" ");
      if(array.length < 6)
      {
         array = ["数据有错误","数据有错误","数据有错误","数据有错误","数据有错误","数据有错误"];
      }
      start = Number(array[0]);
      isWin = Number(array[1]);
      name = array[2];
      names = name.split("$");
      if(names.length == 2)
      {
         name = Unify.getSimpleString(names[0]) + "、" + Unify.getSimpleString(names[1]);
      }
      else
      {
         name = "名字异常";
      }
      winCount = int(array[3]);
      cdKey = array[5];
      isShowBtn = cdKey.length > 3 && cdKey.substr(0,3) == "pvp";
      this.getBtn("btn").visible = isShowBtn;
      timeStr = DateModelManager.getIns().getFullDateTimeHz(start);
      color = "#ED5400";
      name = TipsManager.selectColor(name,color);
      winConStr = TipsManager.selectColor(String(winCount),color);
      if(isWin == 1)
      {
         id = 392;
         str = ItemVoManager.getIns().getTipIdAndReplaces(id,"num",[name,winConStr]);
      }
      else if(isWin == 0)
      {
         id = 394;
         str = ItemVoManager.getIns().getTipReplace(id,name);
      }
      else if(isWin == 2)
      {
         id = 841;
         str = ItemVoManager.getIns().getTipReplace(id,name);
      }
      txtName.htmlText = timeStr + " " + str;
      tipEvent.removeAll();
      tipEvent.addDisplayEvent("btn",0,Unify.tip(577,cdKey));
      tipEvent.addClickEvent("btn",(function():*
      {
         var click:Function;
         return click = function():void
         {
            Unify.copyString(cdKey);
         };
      })());
   }
   
   override public function dispose() : void
   {
      if(tipEvent)
      {
         tipEvent.dispose();
         tipEvent = null;
      }
      super.dispose();
   }
}
