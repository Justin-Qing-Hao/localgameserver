package modules.teacherDay
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.teacherDay.model.TeacherDayProxy;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class TeacherDayModule extends BasicModule
   {
      
      private var tipEvent:TipEvent;
      
      private var txtScore:TextField;
      
      private var txtRemain:TextField;
      
      private var mcBtn:McMoreButton;
      
      private var remain:int;
      
      public function TeacherDayModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addDisplayEvent("btn_help",478);
         mcBtn = this.createMcMoreButton("btnStart");
         this.createText();
         this.update();
      }
      
      private function createText() : void
      {
         var _loc1_:TextField = TextManager.createTextMultiline(355,165,384,160,20);
         this.addChild(_loc1_);
         _loc1_.htmlText = TipsManager.align(ItemVoManager.getIns().getTipsContentById(479),"center");
         this.createTitleText(399,316,280,"",480,"center",20,16737792);
         txtScore = this.createTextField(431,413,226,25,"center",18,16777215);
         txtRemain = this.createTextField(451,490,177,25,"center",18,16737792);
      }
      
      public function update() : void
      {
         var _loc1_:int = BagModelManager.getIns().getUseItemNumById(TeacherDayProxy.teach.itemId);
         remain = TeacherDayProxy.teach.freeNum - EveryDaySetting.getIns().teachFreeNum;
         remain = remain < 0 ? 0 : remain;
         this.txtScore.text = "奖券：" + _loc1_ + "      点券：" + Unify.ticket;
         this.txtRemain.text = "今日剩余免费次数：" + remain;
         mcBtn.currentPage = remain > 0 ? 0 : 1;
      }
      
      public function get remainCount() : int
      {
         return remain;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",mcBtn.currentPage);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

