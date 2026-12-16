package modules.sweep.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.managers.VipModelManager;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropItem;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class MiniSweepView extends BasicView
   {
      
      private var progress:McProgressBar;
      
      private var propPanel:PropItem;
      
      private var txtTitle:TextField;
      
      private var txtExp:TextField;
      
      public function MiniSweepView(param1:MovieClip)
      {
         super();
         this.mainPanel = param1;
         help = new BasicHelp(param1);
         progress = this.getMcProgress(param1["progress"]);
         propPanel = new PropItem(421,1037);
         propPanel.newAddEventListener("event-click",onClick);
         setTimeout(delayInit,100);
      }
      
      private function delayInit() : void
      {
         if(this.moduleName == "arena" || this.moduleName == "arenaPet")
         {
            txtTitle = this.createTextField(73,6,62,21,"center",14);
            txtExp = this.createTextField(100,27,46,18,"center",12);
            if(this.moduleName == "arena")
            {
               help.setHelpTipId(1191);
            }
            else
            {
               help.setHelpTipId(1216);
            }
         }
         else if(this.moduleName == "其它的后面加")
         {
         }
         this.addItem(txtTitle);
         this.addItem(txtExp);
         txtTitle.text = "扫荡能量";
         this.updateText();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function addPropPanel() : void
      {
         mainPanel.parent.parent.addChild(propPanel);
         propPanel.update();
      }
      
      public function updatePropPanel() : void
      {
         this.updateText();
         propPanel.update();
      }
      
      public function updateText() : void
      {
         var _loc1_:int = Unify.sweepEnergy;
         var _loc2_:int = VipModelManager.getIns().vipVo.sweepEnergyMax;
         progress.value = _loc1_ / _loc2_;
         this.txtExp.text = _loc1_ + "/" + _loc2_;
      }
   }
}

