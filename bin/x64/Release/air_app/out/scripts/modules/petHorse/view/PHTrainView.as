package modules.petHorse.view
{
   import flash.geom.Point;
   import flash.text.TextField;
   import models.vo.pet.PetTrainVo;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class PHTrainView extends PHAttributeView
   {
      
      protected var txtExpTz:TextField;
      
      protected var txtExpGg:TextField;
      
      protected var txtExpQl:TextField;
      
      protected var tz_progress:McProgressBar;
      
      protected var gg_progress:McProgressBar;
      
      protected var ql_progress:McProgressBar;
      
      protected var eatItem:EatItem;
      
      protected var isMore:Boolean;
      
      public function PHTrainView()
      {
         super();
         this.setPosition(491,93);
      }
      
      override protected function render() : void
      {
         super.render();
      }
      
      override protected function initView() : void
      {
         super.initView();
         this.initEatItem();
      }
      
      protected function initEatItem() : void
      {
         eatItem = new EatItem();
         eatItem.setData(2);
         eatItem.displayRank(13,330,12);
         eatItem.newAddEventListener("event-click",onSend);
         this.addChild(eatItem);
      }
      
      override protected function initMainPanel() : void
      {
         mainPanel = addMovieClip("trainPanel");
      }
      
      override protected function initProgress() : void
      {
         txtExpTz = createTextField(91,172,189,21,"center",14);
         txtExpGg = createTextField(91,205,189,21,"center",14);
         txtExpQl = createTextField(91,239,189,21,"center",14);
         tz_progress = getMcProgress(mainPanel["tz_progress"]);
         gg_progress = getMcProgress(mainPanel["gg_progress"]);
         ql_progress = getMcProgress(mainPanel["ql_progress"]);
      }
      
      override public function updateProgress() : void
      {
         this.updateProgressHandler(this.petItemVo.physicalProgress,tz_progress,txtExpTz);
         this.updateProgressHandler(this.petItemVo.boneProgress,gg_progress,txtExpGg);
         this.updateProgressHandler(this.petItemVo.capacityProgress,ql_progress,txtExpQl);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         propMessage.visible = false;
         eatItem.update();
      }
      
      private function updateProgressHandler(param1:Object, param2:McProgressBar, param3:TextField) : void
      {
         var _loc4_:int = int(param1.exp);
         var _loc5_:PetTrainVo = Unify.vo(param1.level,"PetTrain") as PetTrainVo;
         if(_loc5_ && petInfoVo.petItemVo.quality < _loc5_.quality)
         {
            _loc5_ = null;
         }
         if(_loc5_)
         {
            param2.value = _loc4_ / _loc5_.trainValue;
            param3.text = _loc4_ + "/" + _loc5_.trainValue;
         }
         else
         {
            param2.value = 1;
            param3.text = "满级";
         }
      }
      
      protected function onSend(param1:MoonEvent) : void
      {
         clickPropBody = param1.data as PropBody;
         isMore = Boolean(param1.dataType);
         this.menuBackFunction("4");
      }
      
      override protected function menuBackFunction(param1:String) : void
      {
         var _loc3_:Prop = clickPropBody.prop;
         var _loc2_:int = _loc3_.ID;
         super.menuBackFunction(param1);
      }
      
      override protected function sendMessage(param1:String, param2:int) : void
      {
         this.newDispatchEvent("event-click",{
            "type":param1,
            "id":param2,
            "entityId":petItemVo.entityId,
            "targetType":"pet",
            "isMore":isMore
         });
      }
      
      public function getBtnPos(param1:int) : Point
      {
         return eatItem.getBtnPos(param1);
      }
      
      override public function dispose() : void
      {
         if(tm)
         {
            tz_progress.dispose();
            gg_progress.dispose();
            ql_progress.dispose();
            tz_progress = null;
            gg_progress = null;
            ql_progress = null;
         }
         super.dispose();
      }
   }
}

