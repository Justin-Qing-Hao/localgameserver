package modules.mall.view
{
   import com.ywxgame.face.IUpdate;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import localfix.MallCatalog;
   import models.vo.module.MallVo;
   import modules.basic.BasicViewNumPage;
   import modules.mall.iface.IBuy;
   import modules.mall.iface.IMall;
   import modules.mall.utils.MallConst;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNextPrevNumBar;
   
   public class MallBasic extends BasicViewNumPage implements IMall, IUpdate
   {
      
      protected var items:Array = [];
      
      protected var datas:Array;
      
      public function MallBasic()
      {
         this.moduleName = MallConst.moduleName;
         super();
         initView();
         addEvent();
      }
      
      public function setMallData(param1:Array) : void
      {
         this.datas = MallCatalog.filter(this,param1,this.onClick);
         this.updateData();
      }
      
      protected function initView() : void
      {
      }
      
      protected function addEvent() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IBuy = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = items[_loc2_];
            BuyBasic(_loc1_).newAddEventListener("event-click",onClick);
            _loc2_++;
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var button:McButton = param1.currentTarget as McButton;
         if(button != null && button.data.hasOwnProperty("localCategory"))
         {
            var marker:Array = [];
            marker["_localCategory"] = button.data["localCategory"];
            setMallData(marker);
            return;
         }
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      protected function updateData() : void
      {
         var previous:McNextPrevNumBar = getChildByName("__localShopPager") as McNextPrevNumBar;
         if(previous != null)
         {
            previous.newRemoveEventListener("change",onNumTabBarHandler);
            previous.removeFromParent(true);
         }
         recordPage = 0;
         if(datas == null)
         {
            datas = [];
         }
         total = Math.ceil(datas.length / onePageNum);
         var info:TextField = getChildByName("__localShopCount") as TextField;
         if(info == null)
         {
            info = new TextField();
            info.name = "__localShopCount";
            info.defaultTextFormat = new TextFormat("Microsoft YaHei",11,6233605,false,null,null,null,null,"right");
            info.width = 96;
            info.height = 20;
            info.x = 790;
            info.selectable = false;
            info.mouseEnabled = false;
            addChild(info);
         }
         info.y = MallConst.isMall ? 522 : 533;
         info.text = "共 " + datas.length + " 件";
         var empty:TextField = getChildByName("__localShopEmpty") as TextField;
         if(empty == null)
         {
            empty = new TextField();
            empty.name = "__localShopEmpty";
            empty.defaultTextFormat = new TextFormat("Microsoft YaHei",18,6233605,false,null,null,null,null,"center");
            empty.x = 350;
            empty.y = 290;
            empty.width = 450;
            empty.height = 65;
            empty.selectable = false;
            empty.mouseEnabled = false;
            empty.multiline = true;
            addChild(empty);
         }
         empty.visible = datas.length == 0;
         empty.text = MallConst.isMall ? "当前分类或搜索条件下没有商品" : "本地配置中此分类暂无可售商品\n可切换到“时装”查看元宝商品";
         updateViewer(0);
         if(total >= 2)
         {
            var pager:McNextPrevNumBar = new McNextPrevNumBar();
            pager.name = "__localShopPager";
            pager.setPageNum(10);
            pager.setData(total);
            pager.newAddEventListener("change",onNumTabBarHandler);
            addChild(pager);
            pager.createPageBar(650,MallConst.isMall ? 520 : 531);
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc2_:IBuy = null;
         var _loc5_:MallVo = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = _loc4_ + param1 * onePageNum;
            if(_loc3_ < datas.length)
            {
               _loc5_ = datas[_loc3_];
               _loc2_ = items[_loc4_];
               BuyBasic(_loc2_).visible = true;
               _loc2_.setBuyData(_loc5_);
            }
            _loc4_++;
         }
      }
      
      public function updateItem() : void
      {
         var _loc1_:IBuy = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            if(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.updateLimit();
            }
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         var state:MovieClip = getChildByName("__localShopState") as MovieClip;
         if(state != null)
         {
            for each(var button:McButton in state["buttons"])
            {
               button.newRemoveEventListener("event-up",onClick);
               button.removeEvent();
               button.removeFromParent(true);
            }
            state["buttons"] = [];
            state["source"] = [];
            removeChild(state);
         }
         var pager:McNextPrevNumBar = getChildByName("__localShopPager") as McNextPrevNumBar;
         if(pager != null)
         {
            pager.newRemoveEventListener("change",onNumTabBarHandler);
            pager.removeFromParent(true);
         }
         if(items != null)
         {
            for each(var item:BuyBasic in items)
            {
               if(item != null)
               {
                  item.removeFromParent(true);
               }
            }
            items.length = 0;
            items = null;
         }
         datas = null;
         super.dispose();
      }
   }
}

