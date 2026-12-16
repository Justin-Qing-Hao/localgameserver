package modules.union.view
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.union.view.utils.UnionReDevotePanelView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class UnionReDevoteView extends BasicView
   {
      
      private var items:Array = [];
      
      private var txtSpirit:TextField;
      
      private var txtGem:TextField;
      
      private var txtNum:TextField;
      
      private var reDevotePanel:UnionReDevotePanelView;
      
      public function UnionReDevoteView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClip("unionReDevote");
         super.render();
         txtSpirit = createTextField(524,122,128,23,"left");
         txtGem = createTextField(709,122,128,23,"left");
         txtNum = createTextField(92,414,144,25,"left",18,15553536);
         createTextField(92,121,345,25,"left",18).text = "每次补贡：联盟资金+10,个人贡献+10" + UnionManager.getIns().vipNum;
         this.createTitleText(92,445,345,"",501,"left");
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            _loc2_ = _loc3_ + 1;
            _loc1_ = new Item(mainPanel["item" + _loc2_]);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.setData(_loc2_);
            items.push(_loc1_);
            _loc3_++;
         }
         reDevotePanel = new UnionReDevotePanelView(this.moduleName);
         reDevotePanel.newAddEventListener("event-click",onSendMessage);
         updateMoney();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.addChild(reDevotePanel);
         reDevotePanel.setData(param1.data);
      }
      
      public function updateMoney() : void
      {
         if(txtSpirit)
         {
            txtSpirit.text = "灵魂：" + Unify.spirit;
            txtGem.text = "点券：" + Unify.ticket;
            txtNum.text = "本周已补贡：" + UnionManager.getIns().myUnionInfo.reDevoteCount + "次";
         }
      }
      
      public function updateItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(reDevotePanel && this.contains(reDevotePanel))
         {
            this.removeChild(reDevotePanel);
         }
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.updateText();
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.EveryWeekSetting;
import com.ywxgame.models.manager.UnionManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
import modules.basic.BasicView;

class Item extends BasicView implements IData
{
   
   private var index:int;
   
   private var week:MovieClip;
   
   private var ybgIcon:MovieClip;
   
   private var btn:SimpleButton;
   
   private var txt1:TextField;
   
   private var txt2:TextField;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      week = mainPanel["week"];
      ybgIcon = mainPanel["ybgIcon"];
      btn = mainPanel["btn"];
      btn.addEventListener("click",onClick);
      txt1 = createTextField(28,88,78,25,"center",18,0);
      txt2 = createTextField(24,117,78,25,"center",18,0);
      mainPanel.addChild(txt1);
      mainPanel.addChild(txt2);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"index":index});
   }
   
   public function setData(param1:Object) : void
   {
      index = int(param1);
      updateText();
      week.gotoAndStop(index);
      ybgIcon.visible = false;
      var _loc2_:int = DateModelManager.getIns().week;
      if(index >= _loc2_ && _loc2_ != 0)
      {
         buttonIsGray(btn,true);
      }
      checkIsReDevote();
   }
   
   private function checkIsReDevote() : void
   {
      var _loc1_:Object = null;
      if(EveryWeekSetting.getIns().devote.hasOwnProperty(index))
      {
         _loc1_ = EveryWeekSetting.getIns().devote[index];
         if(_loc1_[1])
         {
            btn.visible = false;
            ybgIcon.visible = true;
         }
      }
   }
   
   public function updateText() : void
   {
      txt1.text = "当日资金";
      var _loc1_:int = int(UnionManager.getIns().myUnionInfo.weekDevote[index] || 0);
      var _loc2_:int = int(UnionManager.getIns().myUnionInfo.unionVo.unionDevoteMaxs[0]);
      txt2.text = _loc1_ + "/" + _loc2_;
      checkIsReDevote();
   }
}
