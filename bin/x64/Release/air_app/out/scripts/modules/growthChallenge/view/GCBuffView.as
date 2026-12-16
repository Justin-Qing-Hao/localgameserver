package modules.growthChallenge.view
{
   import com.ywxgame.models.manager.GrowthManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import modules.basic.BasicView;
   import modules.growthChallenge.model.GrowthChallengeProxy;
   import modules.utils.Unify;
   
   public class GCBuffView extends BasicView
   {
      
      public function GCBuffView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("BuffView");
         super.render();
         this.createText();
         this.update();
      }
      
      protected function createText() : void
      {
         var _loc1_:TextField = this.createTextField(644,548,265,28,"center",20,16777215,true,6233605);
         var _loc2_:Number = GrowthManager.getIns().overTime_1;
         var _loc3_:String = DateModelManager.getIns().getFullDatetime(_loc2_,"/").replace(" ","-");
         var _loc4_:Object = {"underTime":_loc3_};
         _loc1_.text = Unify.getEndTime(_loc4_);
      }
      
      public function update() : void
      {
         var _loc3_:MovieClip = null;
         var _loc1_:int = GrowthChallengeProxy.helpVo.buffTaskId;
         var _loc4_:TaskDataVo = TaskManager.getIns().getGrowthCollectTask(_loc1_);
         var _loc2_:SimpleButton = this.getBtn("btn_getReward");
         if(_loc4_ && _loc4_.status == 3)
         {
            _loc3_ = this.getMovieClip("eightGet");
            this.addChild(_loc3_);
            _loc3_.x = _loc2_.x;
            _loc3_.y = _loc2_.y;
            _loc2_.visible = false;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

