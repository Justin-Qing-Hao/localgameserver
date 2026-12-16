package modules.unionBoss.view
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class UnBossRankView extends BasicViewNumPage
   {
      
      private var txtMyRank:TextField;
      
      private var mcTabbar:McTabBar;
      
      private var items:Array = [];
      
      private var bossIds:Array;
      
      private var rows:Array;
      
      private var boosTabbar:BoosTabbar;
      
      public function UnBossRankView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rankPanel");
         super.render();
         this.createItem();
         this.createMcTabbar();
         txtMyRank = createTextField(300,80,466,28,"left",20);
      }
      
      private function createMcTabbar() : void
      {
         boosTabbar = new BoosTabbar(this.moduleName);
         boosTabbar.newAddEventListener("event-click",onTabbarChange);
         this.addChild(boosTabbar);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 9;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(moduleName);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.hide(items);
         Unify.displayRank(items,1,0,0,281,145);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Number = NaN;
         var _loc4_:String = null;
         rows = param1.rows;
         _loc6_ = 0;
         while(_loc6_ < rows.length)
         {
            _loc3_ = rows[_loc6_];
            if(_loc3_.leagueId == UnionManager.getIns().myUnionId)
            {
               _loc5_ = _loc3_;
            }
            _loc6_++;
         }
         if(_loc5_)
         {
            _loc2_ = Number(_loc5_.time || 0);
            _loc2_ /= 1000;
            _loc4_ = DateModelManager.getIns().getTimeFormatByNum(_loc2_,";",2);
            _loc4_ = _loc4_.split(";")[0] + "分" + _loc4_.split(";")[1] + "秒";
            txtMyRank.text = _loc5_.leagueName + "       挑战排名 " + (int(_loc5_.rank + 1)) + "       用时 " + _loc4_;
         }
         else
         {
            txtMyRank.text = "未上榜";
         }
         total = rows.length;
         this.createNumPageBar(total,534,510);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Item = null;
         var _loc2_:Object = null;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc4_ = getArrayIndex(_loc5_);
            if(_loc4_ < total)
            {
               _loc3_ = items[_loc5_];
               _loc2_ = rows[_loc4_];
               _loc3_.visible = true;
               _loc3_.setData(_loc2_);
            }
            _loc5_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.display.MovieClip;
import flash.display.Sprite;
import flash.text.TextField;
import flash.utils.setTimeout;
import models.GameData;
import models.configs.CommonConfig;
import models.managers.DateModelManager;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.basic.BasicViewNumPage;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.basic.BasicUI;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;
import org.moon.sun.McTabBar;

class Item extends BasicView implements IData
{
   
   private var iconRank:MovieClip;
   
   private var txtRank:TextField;
   
   private var txtUnName:TextField;
   
   private var txtUnHost:TextField;
   
   private var txtUseTime:TextField;
   
   private var txtMaxOutput:TextField;
   
   protected var colors:Array = ["#FF0000","#FF6600","#CC6633","#5F1E05"];
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClipAt("rankItem");
      iconRank = mainPanel["iconRank"];
      txtRank = createText(4,51);
      txtUnName = createText(58,117);
      txtUnHost = createText(175,138);
      txtUseTime = createText(326,90);
      txtMaxOutput = createText(432,90);
   }
   
   private function createText(param1:Number, param2:int, param3:uint = 6233605) : TextField
   {
      return createTextField(param1,7,param2,25,"center",18,param3);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:String = null;
      var _loc3_:int = int(param1.rank);
      iconRank.visible = false;
      txtRank.text = "";
      if(_loc3_ < 3)
      {
         _loc5_ = colors[_loc3_];
         iconRank.gotoAndStop(_loc3_ + 1);
         iconRank.visible = true;
      }
      else
      {
         _loc5_ = colors[3];
         txtRank.htmlText = TipsManager.selectColor(String(_loc3_ + 1),_loc5_);
      }
      var _loc4_:String = param1.maxHitName || GameData.playerName;
      _loc4_ = Unify.getSimpleString(_loc4_);
      var _loc2_:Number = Number(param1.time || 0);
      _loc2_ /= 1000;
      var _loc6_:String = DateModelManager.getIns().getTimeFormatByNum(_loc2_,";",2);
      _loc6_ = _loc6_.split(";")[0] + "分" + _loc6_.split(";")[1] + "秒";
      txtUnName.htmlText = TipsManager.selectColor(Unify.getSimpleString(param1.leagueName),_loc5_);
      txtUnHost.htmlText = TipsManager.selectColor(Unify.getSimpleString(param1.leaderName),_loc5_);
      txtUseTime.htmlText = TipsManager.selectColor(_loc6_,_loc5_);
      txtMaxOutput.htmlText = TipsManager.selectColor(_loc4_,_loc5_);
   }
}

class BoosTabbar extends BasicViewNumPage
{
   
   private var txtMyRank:TextField;
   
   private var mcTabbar:McTabBar;
   
   private var items:Array = [];
   
   private var bossIds:Array = [];
   
   private var names:Array = [];
   
   private var container:Sprite;
   
   public function BoosTabbar(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.createMcTabbar();
   }
   
   private function createMcTabbar() : void
   {
      var mask:Sprite;
      var i:int;
      var btnmcs:Array;
      var btnmc:MovieClip;
      var txt:TextField;
      var button:McButton;
      container = new Sprite();
      this.addChild(container);
      mask = BasicUI.getRect(150,420,0,125,70);
      container.mask = mask;
      bossIds = CommonConfig.unionBossId.split(";");
      i = 0;
      while(i < bossIds.length)
      {
         names.push(ItemVoManager.getIns().getMonsterNameById(bossIds[i]));
         i = i + 1;
      }
      btnmcs = [];
      mcTabbar = new McTabBar();
      i = 0;
      while(i < names.length)
      {
         btnmc = addMovieClip("rankTabbarBtn");
         container.addChild(btnmc);
         txt = createTextField(0,14,btnmc.width);
         txt.text = names[i];
         btnmc.addChild(txt);
         btnmcs.push(btnmc);
         button = new McButton();
         button.buttonmc = btnmc;
         mcTabbar.addMcItem(button);
         i = i + 1;
      }
      Unify.displayRank(btnmcs,1,0,0,125,68);
      mcTabbar.newAddEventListener("change",onTabbarChange);
      setTimeout((function():*
      {
         var delay:Function;
         return delay = function():void
         {
            mcTabbar.tabbarIndex = 0;
         };
      })(),100);
      this.createNumPageBar(16,200,500);
   }
   
   override protected function updateViewer(param1:int) : void
   {
      container.y = param1 == 0 ? 0 : -422;
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",{"bossId":bossIds[mcTabbar.tabbarIndex]});
   }
}
