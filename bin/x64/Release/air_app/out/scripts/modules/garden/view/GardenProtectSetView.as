package modules.garden.view
{
   import com.ywxgame.models.manager.EveryWeekSetting;
   import flash.text.TextField;
   import models.vo.module.GardenProtectVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicViewNumPage;
   
   public class GardenProtectSetView extends BasicViewNumPage
   {
      
      private var txtTip:TextField;
      
      public function GardenProtectSetView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("protectSetPanel");
         super.render();
         this.createTitleText(315,331,309,"",469,"center",18,15553536);
         this.txtTip = this.createTextField(273,444,392,25,"center",18);
         this.update();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:String = null;
         var _loc4_:GardenProtectVo = null;
         if(mainPanel)
         {
            _loc3_ = EveryWeekSetting.getIns().gardenProtectCnt;
            _loc1_ = _loc3_ + 1;
            _loc2_ = ItemVoManager.getIns().getTipsContentById(470);
            if(ItemVoManager.getIns().hasConfigVoById(_loc1_,"GardenProtect"))
            {
               _loc4_ = ItemVoManager.getIns().getConfigVoById(_loc1_,"GardenProtect") as GardenProtectVo;
               _loc2_ = _loc4_.describe;
            }
            this.txtTip.text = _loc2_;
         }
      }
   }
}

