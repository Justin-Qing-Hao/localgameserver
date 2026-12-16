package modules.wing.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import modules.backpack.view.BagView;
   import modules.utils.MenuManager;
   import modules.utils.prop.Prop;
   import org.moon.TipsManager;
   
   public class WingFeatherView extends BagView
   {
      
      private var txtMoney:TextField;
      
      public function WingFeatherView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("featherPanel");
         this.renderComplete();
         types = ["feather"];
         typeNames = ["羽毛背包"];
         this.onePageNum = 8;
         this.propMessage = this.createPropBodyMessage(561,116,onePageNum,4,5,2);
         this.createBarNum();
         txtMoney = this.createTextField(600,280,82,23);
         this.updateMoney();
      }
      
      override protected function updateSpirit() : void
      {
      }
      
      override protected function createBarNum() : void
      {
         bm.type = types[0];
         var _loc1_:int = bm.itemMax + CommonConfig.featherPackageNum;
         _loc1_ = _loc1_ > CommonConfig.featherMaxNum ? CommonConfig.featherMaxNum : _loc1_;
         this.createNumPageBar(_loc1_,690,240);
      }
      
      override protected function createMenu() : void
      {
         MenuManager.getIns().backpackMenu(clickPropBody,clickPropBody.prop,"feather");
         MenuManager.getIns().backFunction = menuBackFunction;
         TipsManager.getIns().removeTips();
      }
      
      override protected function menuBackFunction(param1:String) : void
      {
         var _loc2_:* = null;
         var _loc3_:Prop = clickPropBody.prop;
         this.newDispatchEvent("event-click",{
            "type":param1,
            "itemVo":_loc3_.itemVo
         });
      }
      
      override protected function getIndexData(param1:String) : String
      {
         return 7 + param1;
      }
      
      public function updateMoney() : void
      {
         if(this.txtMoney)
         {
            this.txtMoney.text = "" + BagModelManager.getIns().getUseItemNumById(101026002);
         }
      }
      
      public function update() : void
      {
         bm.type = types[0];
         if(this.propMessage)
         {
            updateViewer(recordPage);
            updateMoney();
         }
      }
      
      public function updateMore() : void
      {
         bm.type = types[0];
         if(this.propMessage)
         {
            updateMoney();
            numPagebar.tabbarIndex = 0;
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         this.setBmType();
         super.updateViewer(param1);
      }
      
      protected function setBmType() : void
      {
         bm.type = types[0];
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

