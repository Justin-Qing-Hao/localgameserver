package modules.growthChallenge.view
{
   import com.ywxgame.models.manager.DailyTaskManager;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.ModuleRole;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class GCNewFashionView extends BasicView
   {
      
      private var items:Array = [];
      
      private var progress:McProgressBar;
      
      private var tipEvent:TipEvent;
      
      private var role:ModuleRole;
      
      private var txtTime:TextField;
      
      private var txtExp:TextField;
      
      public function GCNewFashionView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("NewFashion");
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(506);
         this.createItem();
         this.createProgress();
         this.createRole();
         this.createText();
         this.update();
      }
      
      private function createText() : void
      {
         this.txtTime = this.createTextField(410,545,317,25,"center",18);
         var _loc1_:Number = DailyTaskManager.getIns().overTime;
         this.txtTime.text = "活动截止时间：" + DateModelManager.getIns().getFullDateTime(_loc1_);
         this.txtExp = this.createTextField(528,333,72,18,"center",13,16777215,true);
      }
      
      private function createRole() : void
      {
         var _loc6_:int = 0;
         var _loc4_:FashionVo = null;
         var _loc5_:String = null;
         var _loc1_:int = 0;
         var _loc3_:ItemVo = null;
         role = new ModuleRole();
         this.addChild(role);
         role.x = 341;
         role.y = 282;
         var _loc2_:Array = DailyTaskManager.getIns().fashionIds;
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc4_ = ItemVoManager.getIns().getConfigVoById(_loc2_[_loc6_],"Fashion") as FashionVo;
            _loc5_ = _loc4_.part;
            _loc1_ = ItemVoManager.getIns().getPropAttribute(_loc4_.id,"resourceId") as int;
            _loc3_ = new ItemVo(_loc4_.id);
            _loc3_.entityId = "fashion" + _loc3_.id;
            _loc3_.part = _loc5_;
            role.updateBodyFashion(_loc3_,_loc1_);
            _loc6_++;
         }
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         var _loc2_:Array = ItemVoManager.getIns().getConfigVosByKey("DailyTaskReward");
         Unify.arraySortByParam(_loc2_,"id");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = new Item(mainPanel["btn_" + _loc3_]);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.setData(_loc2_[_loc3_]);
            items.push(_loc1_);
            _loc3_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      private function createProgress() : void
      {
         progress = this.getMcProgress(mainPanel["progress"]);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         progress.value = DailyTaskManager.getIns().expProgress;
         this.txtExp.text = DailyTaskManager.getIns().expString;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("event-click",onClick);
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
         items = null;
         if(role)
         {
            role.dispose();
            role = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.DailyTaskManager;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import models.vo.module.DailyTaskRewardVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView
{
   
   private var mcBtn:McButton;
   
   private var getIcon:MovieClip;
   
   private var content:MovieClip;
   
   private var light:MovieClip;
   
   private var vo:DailyTaskRewardVo;
   
   public function Item(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mcBtn = new McButton();
      mcBtn.buttonmc = mainPanel;
      addMcBtnEvent(mcBtn);
      content = mainPanel.content;
      getIcon = mainPanel.getIcon;
      light = mainPanel.light;
      getIcon.visible = light.visible = false;
      mainPanel.addEventListener("mouseOver",onTips);
   }
   
   protected function onTips(param1:MouseEvent) : void
   {
      var _loc3_:Boolean = DailyTaskManager.getIns().exp >= vo.id;
      var _loc2_:String = _loc3_ ? TipsManager.green("已完成") : TipsManager.red("未完成");
      var _loc4_:String = vo.describe.replace("num",_loc2_);
      TipsManager.getIns().showSimple(_loc4_,mainPanel);
   }
   
   public function setData(param1:DailyTaskRewardVo) : void
   {
      this.vo = param1;
      var _loc2_:IconLoad = new IconLoad();
      _loc2_.load(_loc2_.getIconUrlByType("dailyTask",param1.iconId));
      content.addChild(_loc2_);
      this.update();
   }
   
   public function update() : void
   {
      if(DailyTaskManager.getIns().reward[vo.id])
      {
         removeMcBtnEvent(mcBtn);
         getIcon.visible = true;
         light.visible = false;
      }
      else if(DailyTaskManager.getIns().exp >= vo.id)
      {
         light.visible = true;
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",vo);
   }
   
   override public function dispose() : void
   {
      this.removeEventListener("mouseOver",onTips);
      removeMcBtnEvent(mcBtn);
      mcBtn.dispose();
      mcBtn = null;
      vo = null;
      super.dispose();
   }
}
