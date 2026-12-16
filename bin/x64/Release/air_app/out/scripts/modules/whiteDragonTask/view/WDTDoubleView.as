package modules.whiteDragonTask.view
{
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.display.Bitmap;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.whiteDragonTask.model.WDTProxy;
   
   public class WDTDoubleView extends BasicView
   {
      
      private var icon:Bitmap;
      
      private var buffIcon:IconLoad;
      
      public function WDTDoubleView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("doublePanel");
         super.render();
         icon = getBitmap("getIconMax");
         setSamePos(icon,getBtn("btnGet"),27,8);
         this.addBuffIcon();
         this.addChild(icon);
         this.update();
      }
      
      private function addBuffIcon() : void
      {
         buffIcon = new IconLoad();
         this.getMc("buffIcon").addChild(buffIcon);
         buffIcon.load(buffIcon.getIconUrlByType("whiteDragonTask",WDTProxy.help.buffIcon));
      }
      
      public function update() : void
      {
         var _loc2_:Boolean = false;
         var _loc1_:TaskDataVo = TaskManager.getIns().getWhiteDragonTask1(WDTProxy.help.buffTaskId);
         if(_loc1_)
         {
            _loc2_ = _loc1_.isCanGetComplete;
            icon.visible = _loc2_;
            getBtn("btnGet").visible = !_loc2_;
         }
         else
         {
            this.alert(0,"任务未接");
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

