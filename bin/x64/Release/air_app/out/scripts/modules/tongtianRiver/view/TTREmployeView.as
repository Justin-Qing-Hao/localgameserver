package modules.tongtianRiver.view
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.TimeTextManager;
   import modules.utils.Unify;
   import modules.utils.time.TimeText;
   import org.moon.event.MoonEvent;
   
   public class TTREmployeView extends BasicView
   {
      
      private var onePageNum:int = 10;
      
      private var items:Array = [];
      
      private var icon:MovieClip;
      
      private var txtTime:TimeText;
      
      private var txtMoney:TextField;
      
      private var btnRefresh:SimpleButton;
      
      public var timeName:String = "TTREmployeView";
      
      public function TTREmployeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("employePanel");
         super.render();
         txtMoney = this.createTextField(137,514,136,25,"left",18);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this,this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,137,99);
         Unify.hide(items);
         icon = this.getMc("icon");
         this.createTextTime();
         this.update();
         Unify.hide(items);
      }
      
      public function setRefreshTime() : void
      {
         txtTime.setTime();
         buttonIsGray(btnRefresh,true);
      }
      
      private function createTextTime() : void
      {
         btnRefresh = mainPanel["btn_refresh"];
         txtTime = TimeTextManager.getIns().createTimeText(timeName,10,16777215,16,"center");
         txtTime.timeOverFun = timeOverFun;
         mainPanel.addChild(txtTime.text);
         txtTime.text.x = btnRefresh.x + (btnRefresh.width + 15);
         txtTime.text.y = btnRefresh.y + 6;
         if(txtTime.downTime > 0)
         {
            buttonIsGray(btnRefresh,true);
         }
      }
      
      private function timeOverFun() : void
      {
         buttonIsGray(btnRefresh,false);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function update() : void
      {
         icon.visible = EveryDaySetting.getIns().tongtianHireApply == 1;
         this.getBtn("btn_apply").visible = !icon.visible;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         var _loc3_:Array = param1 as Array;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            if(_loc4_ < _loc3_.length)
            {
               _loc2_ = items[_loc4_];
               _loc2_.setData(_loc3_[_loc4_]);
               _loc2_.visible = true;
            }
            _loc4_++;
         }
         this.updateMoney();
      }
      
      private function updateMoney() : void
      {
         txtMoney.text = "个人贡献：" + Unify.unionMoney;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.TTRManager;
import com.ywxgame.models.vo.tongtianRiver.TTRHireVo;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ConsumeConfigVo;
import modules.basic.BasicListItem;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicListItem
{
   
   private var btnGo:SimpleButton;
   
   private var vo:TTRHireVo;
   
   private var txtRemain:TextField;
   
   private var txtConsume:TextField;
   
   public function Item(param1:Sprite, param2:String)
   {
      super(param1,0,0,param2);
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClipAt("employeItem");
      btnGo = getBtn("btnGo");
      btnGo.addEventListener("click",onClick);
      createTxt();
   }
   
   private function createTxt() : void
   {
      txtName = this.createTextField(56,7,115,25,"left",18);
      txtFight = this.createTextField(201,7,79,25,"center",18,13122593);
      txtRemain = this.createTextField(344,7,15,25,"center",18);
      txtConsume = this.createTextField(414,7,95,25,"center",18);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",vo);
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc2_:ConsumeConfigVo = null;
      vo = param1 as TTRHireVo;
      var _loc3_:MovieClip = this.getMc("container");
      _loc3_.removeChildren();
      _loc3_.scaleX = _loc3_.scaleY = 0.55;
      getRoleHead(_loc3_,vo.charId);
      this.setName(vo.name);
      txtFight.text = String(vo.fightPower);
      txtRemain.text = String(vo.remain);
      var _loc4_:int = TTRManager.getIns().getHireConsumeId(vo.fightPower);
      if(_loc4_ > 0)
      {
         _loc2_ = Unify.vo(_loc4_,"ConsumeConfig") as ConsumeConfigVo;
         txtConsume.text = "个人贡献x" + _loc2_.consume_count;
      }
      else
      {
         txtConsume.htmlText = TipsManager.selectColor("免费","#28BB19");
      }
   }
   
   override public function dispose() : void
   {
      if(btnGo)
      {
         btnGo.removeEventListener("click",onClick);
         btnGo = null;
      }
   }
}
