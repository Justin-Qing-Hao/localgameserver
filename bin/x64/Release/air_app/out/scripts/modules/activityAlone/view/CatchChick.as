package modules.activityAlone.view
{
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.configs.CommonConfig;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityCommon;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.activityAlone.iface.IActivityAlone;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class CatchChick extends ActivtiyAloneBasic implements IActivityAlone
   {
      
      protected var mcBtn:McMoreButton;
      
      public function CatchChick()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("catchChick");
         super.render();
         initView();
         setConfigVo(ActivityCommon.catchChickId);
         createProp();
         this.createTitleText(411,445,233,"",726,"center",18,4727302);
         this.initMcBtnGx();
      }
      
      protected function initMcBtnGx() : void
      {
         this.createTitleText(389,418,285,"",1133,"left",16,16777215);
         mcBtn = this.createMcMoreButton("btn_gx");
         if(ActivityManager.getIns().getDataOtherState(ActivityCommon.catchChickId))
         {
            mcBtn.currentPage = 1;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         mcBtn.currentPage = 1 - mcBtn.currentPage;
         var _loc2_:int = ActivityCommon.catchChickId;
         var _loc4_:int = mcBtn.currentPage;
         var _loc3_:RequestProxy = new RequestProxy();
         _loc3_.sendMessage("scene.activityHandler.setActivityClose",null,{
            "id":_loc2_,
            "state":_loc4_
         });
         ActivityManager.getIns().updateDataOtherState(_loc2_,_loc4_);
      }
      
      override protected function setConfigVo(param1:int) : void
      {
         vo = ItemVoManager.getIns().getConfigVoById(param1,"Activity") as ActivityVo;
         var _loc2_:int = int(vo.dungeonId.split(";")[0]);
         var _loc3_:String = EveryDaySetting.getIns().dungeonActivityCnt + "/" + CommonConfig.dungeonActivityMax;
         txtNum.text = "今日已击败火鸡数：" + _loc3_;
      }
      
      private function createProp() : void
      {
         var _loc3_:int = 0;
         var _loc1_:ItemVo = null;
         var _loc2_:int = int(vo.itemIds.length);
         propMessage = this.createPropBodyMessage(493,350,_loc2_,_loc2_,5);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = new ItemVo(vo.itemIds[_loc3_],0);
            propMessage.propBodys[_loc3_].addPropByItemVo(_loc1_);
            _loc3_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(391,311,270,25,"center",20,16750848,true);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

