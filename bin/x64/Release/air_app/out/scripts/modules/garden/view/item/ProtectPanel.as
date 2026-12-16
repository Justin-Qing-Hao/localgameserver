package modules.garden.view.item
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.garden.model.GardenProxy;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   
   public class ProtectPanel extends BasicView
   {
      
      private var txtTime:TextField;
      
      public function ProtectPanel(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("protectPanel");
         super.render();
         txtTime = this.createTextField(463,490,88,25,"center",18,16777215,true);
         mainPanel.addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.alert(473,"有能量罩保护无法浇灌");
      }
      
      public function set energy(param1:Boolean) : void
      {
         this.mouseChildren = param1;
         this.buttonMode = param1;
         this.mouseEnabled = param1;
      }
      
      public function setTime(param1:int) : void
      {
         var _loc3_:String = "EnergyPanel";
         TimeFactory.getIns().removeTime("name");
         var _loc2_:ITime = TimeFactory.getIns().createTime(_loc3_);
         _loc2_.showNum = 3;
         _loc2_.setBackFunction(backFunction);
         _loc2_.setTimeStart(param1);
      }
      
      private function backFunction(param1:Object) : void
      {
         txtTime.text = param1.show;
         if(param1.value == 0)
         {
            this.removeFromParent();
            GardenProxy.gardenSeverVo.removeEnergyTime();
         }
      }
   }
}

