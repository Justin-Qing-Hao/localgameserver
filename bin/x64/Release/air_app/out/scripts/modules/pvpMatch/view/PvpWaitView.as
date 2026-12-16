package modules.pvpMatch.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.module.OpenTimeVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class PvpWaitView extends BasicView
   {
      
      private var mcBtn:McMoreButton;
      
      private var txtTimeMatch:TextField;
      
      private var txtTimeOpen:TextField;
      
      private var timeName:String = "PvpWaitTime";
      
      private var btnHelp:SimpleButton;
      
      public function PvpWaitView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("waitPanel");
         super.render();
         this.mcBtn = createMcMoreButton("btn");
         this.txtTimeMatch = this.createTextField(377,315,183,27,"left",20,0);
         this.txtTimeOpen = TextManager.createTextMultiline(400,468,141,80,16);
         this.addChild(this.txtTimeOpen);
         var _loc1_:int = Unify.getOpenTimeId(CommonConfig.openTimePvp);
         var _loc2_:OpenTimeVo = ItemVoManager.getIns().getConfigVoById(_loc1_,"OpenTime") as OpenTimeVo;
         this.txtTimeOpen.htmlText = "<p align=\'center\'>" + _loc2_.describe + "</p>";
         btnHelp = getBtn("btn_help");
         btnHelp.addEventListener("mouseOver",onMOver);
      }
      
      protected function onMOver(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimpleById(391,btnHelp);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",this.mcBtn.currentPage);
      }
      
      public function initButton(param1:int) : void
      {
         this.mcBtn.currentPage = param1;
      }
      
      public function cancelTime() : void
      {
         TimeFactory.getIns().removeTime(timeName);
         if(txtTimeMatch)
         {
            txtTimeMatch.text = "";
         }
         this.getBtn("btn_ajsz").visible = true;
      }
      
      public function startTime() : void
      {
         this.cancelTime();
         var _loc1_:ITime = TimeFactory.getIns().createTime(timeName,"up");
         _loc1_.setBackFunction(timeFunction);
         _loc1_.showNum = 2;
         _loc1_.setTimeStart(0);
         this.getBtn("btn_ajsz").visible = false;
      }
      
      private function timeFunction(param1:Object) : void
      {
         txtTimeMatch.text = "匹配时间：" + param1.show;
      }
      
      override public function dispose() : void
      {
         if(btnHelp)
         {
            btnHelp.removeEventListener("mouseOver",onMOver);
            btnHelp = null;
            this.removeMcBtnEvent(mcBtn);
            mcBtn.removeFromParent(true);
            mcBtn = null;
            this.cancelTime();
         }
         super.dispose();
      }
   }
}

