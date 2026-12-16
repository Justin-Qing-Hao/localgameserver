package modules.unionBoss.view
{
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   
   public class UnBossLogView extends BasicViewNumPage
   {
      
      public static var hpMax:Number;
      
      public static var finallyKillCid:String;
      
      private var items:Array = [];
      
      private var bossIds:Array;
      
      private var users:Array;
      
      private var txtTime:TextField;
      
      private var txtCostTime:TextField;
      
      protected var numberBar:McNextPrevNumBar;
      
      public function UnBossLogView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("logPanel");
         super.render();
         this.createItem();
         txtTime = createTextField(607,512,128,25,"right",18);
         txtCostTime = createTextField(200,512,128,25,"left",18);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 10;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(moduleName);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.hide(items);
         Unify.displayRank(items,1,0,0,204,99);
      }
      
      public function setData(param1:String) : void
      {
         var _loc2_:Object = JSON.parse(param1);
         var _loc3_:Number = _loc2_.costTime / 1000;
         txtTime.text = DateModelManager.getIns().getFullDateTime(_loc2_.time).split("年")[1];
         txtCostTime.text = "用时" + DateModelManager.getIns().getTimeStringByNumber(_loc3_);
         hpMax = _loc2_.hpMax || 10000000000;
         finallyKillCid = _loc2_.finallyKillCid || "kill";
         users = _loc2_.users;
         total = users.length;
         this.createNumPageBarNew(total,490,510);
      }
      
      protected function createNumPageBarNew(param1:*, param2:int, param3:int) : void
      {
         if(numberBar)
         {
            numberBar.removeFromParent(true);
            numberBar.newRemoveEventListener("change",onNumberBarChange);
            numberBar = null;
         }
         numberBar = new McNextPrevNumBar();
         numberBar.newAddEventListener("change",onNumberBarChange);
         numberBar.setPageNum(8);
         numberBar.setData(Math.ceil(param1 / 10));
         numberBar.createPageBar(param2,param3);
         this.addChild(numberBar);
      }
      
      protected function onNumberBarChange(param1:MoonEvent) : void
      {
         recordPage = int(param1.data) - 1;
         this.updateViewer(recordPage);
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
               _loc2_ = users[_loc4_];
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

import com.wdcgame.utils.MathUtils;
import com.ywxgame.face.IData;
import flash.display.MovieClip;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.unionBoss.view.UnBossLogView;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   private var iconRank:MovieClip;
   
   private var txtRank:TextField;
   
   private var txtName:TextField;
   
   private var txtJob:TextField;
   
   private var txtPower:TextField;
   
   private var txtPercent:TextField;
   
   protected var colors:Array = ["#FF0000","#FF6600","#CC6633","#5F1E05"];
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClipAt("logItem");
      iconRank = mainPanel["iconRank"];
      txtRank = createText(4,51);
      txtName = createText(52,138);
      txtJob = createText(212,81);
      txtPower = createText(316,111);
      txtPercent = createText(470,60);
   }
   
   private function createText(param1:Number, param2:int, param3:uint = 6233605) : TextField
   {
      return createTextField(param1,7,param2,25,"center",18,param3);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:String = null;
      var _loc2_:int = int(param1.rank);
      iconRank.visible = false;
      txtRank.text = "";
      if(_loc2_ <= 3)
      {
         _loc3_ = colors[_loc2_ - 1];
         iconRank.gotoAndStop(_loc2_);
         iconRank.visible = true;
      }
      else
      {
         _loc3_ = colors[3];
         txtRank.htmlText = TipsManager.selectColor(String(_loc2_),_loc3_);
      }
      txtName.htmlText = TipsManager.selectColor(Unify.getSimpleString(param1.name),_loc3_);
      txtJob.htmlText = TipsManager.selectColor(Unify.getRoleName(param1.charId),_loc3_);
      txtPower.htmlText = TipsManager.selectColor(param1.power,_loc3_);
      var _loc4_:Number = Math.floor(param1.hit * 10000 / UnBossLogView.hpMax) / 100;
      _loc4_ = MathUtils.decimal(_loc4_,2);
      txtPercent.htmlText = TipsManager.selectColor(_loc4_ + "%",_loc3_);
      if(UnBossLogView.finallyKillCid == param1.cid)
      {
         txtJob.htmlText += TipsManager.selectColor("（击败）","#FF0000");
      }
   }
}
