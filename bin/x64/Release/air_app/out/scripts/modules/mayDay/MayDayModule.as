package modules.mayDay
{
   import flash.text.TextField;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class MayDayModule extends BasicModule
   {
      
      protected var fightView:FightView;
      
      private var txtTime:TextField;
      
      private var tabbar:McTabBar;
      
      public function MayDayModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         fightView = new FightView(this.moduleName);
         fightView.newAddEventListener("event-click",onMoonHandler);
         this.addChild(fightView);
         txtTime = createTitleText(350,501,295,"时间",0,"center",20,9816638,true);
         tabbar = this.getMcTabBar(["btn1","btn2","btn3"]);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         fightView.visible = tabbar.tabbarIndex == 0;
         this.newDispatchEvent("change",tabbar.tabbarIndex);
         var _loc2_:Array = Unify.tip(381).split(";");
         txtTime.text = _loc2_[tabbar.tabbarIndex];
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.MayDayManager;
import flash.text.TextField;
import modules.basic.BasicView;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class FightView extends BasicView
{
   
   protected var btnFight:McMoreButton;
   
   private var txtNum:TextField;
   
   private var remain:int;
   
   public function FightView(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function render() : void
   {
      mainPanel = addMovieClipAt("fightPanel");
      super.render();
      btnFight = createMcMoreButton("btnFight");
      txtNum = createTextField(390,464,237,28,"left",20,16776960,true);
      mainPanel.addChild(txtNum);
      remain = MayDayManager.getIns().remain;
      remain = remain >= 0 ? remain : 0;
      txtNum.text = "今日剩余挑战次数：" + remain;
      btnFight.currentPage = remain > 0 ? 0 : 1;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(btnFight.currentPage == 0)
      {
         btnFight.buttonIsEnabled(false);
      }
      this.newDispatchEvent("event-click",btnFight.currentPage);
   }
   
   override public function dispose() : void
   {
      if(btnFight)
      {
         removeMcBtnEvent(btnFight);
         btnFight.dispose();
         btnFight = null;
      }
      super.dispose();
   }
}
