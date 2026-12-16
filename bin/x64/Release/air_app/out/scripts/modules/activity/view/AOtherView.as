package modules.activity.view
{
   import models.vo.module.ActivityCommon;
   import models.vo.module.ActivityVo;
   import modules.basic.BasicView;
   
   public class AOtherView extends BasicView
   {
      
      private var items:Array = [];
      
      private var view:BasicView;
      
      public function AOtherView()
      {
         super();
         this.x = 311;
         this.y = 105;
      }
      
      override protected function render() : void
      {
         super.render();
      }
      
      public function setData(param1:ActivityVo) : void
      {
         var _loc2_:int = param1.id;
         if(_loc2_ == ActivityCommon.xiongShouId)
         {
            view = new XiongShou(moduleName);
         }
         this.addChild(view);
      }
   }
}

import com.ywxgame.models.manager.ActivityManager;
import com.ywxgame.models.manager.EveryDaySetting;
import models.configs.CommonConfig;
import models.proxys.RequestProxy;
import models.vo.module.ActivityCommon;
import models.vo.module.ActivityVo;
import models.vo.players.ItemVo;
import modules.activityAlone.iface.IActivityAlone;
import modules.activityAlone.view.ActivtiyAloneBasic;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class XiongShou extends ActivtiyAloneBasic implements IActivityAlone
{
   
   protected var mcBtn:McMoreButton;
   
   public function XiongShou(param1:String)
   {
      super();
      this.moduleName = param1;
   }
   
   override protected function render() : void
   {
      this.setName();
      super.render();
      this.createTxt();
      this.initOther();
   }
   
   protected function setName() : void
   {
      mainPanel = addMovieClip("xiongShou");
   }
   
   protected function createTxt() : void
   {
      this.createTitleText(290,392,218,Unify.getEndTime(null,ActivityCommon.xiongShouId),0,"left",16,16774656,true);
      this.createTitleText(236,364,285,"",1133,"left",16,16777215);
   }
   
   protected function initOther() : void
   {
      initText();
      initView();
      setConfigVo(ActivityCommon.xiongShouId);
      mcBtn = this.createMcMoreButton("btn_gx");
      if(ActivityManager.getIns().getDataOtherState(ActivityCommon.xiongShouId))
      {
         mcBtn.currentPage = 1;
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      mcBtn.currentPage = 1 - mcBtn.currentPage;
      var _loc2_:int = ActivityCommon.xiongShouId;
      var _loc4_:int = int(mcBtn.currentPage);
      var _loc3_:RequestProxy = new RequestProxy();
      _loc3_.sendMessage("scene.activityHandler.setActivityClose",null,{
         "id":_loc2_,
         "state":_loc4_
      });
      ActivityManager.getIns().updateDataOtherState(_loc2_,_loc4_);
   }
   
   override protected function setConfigVo(param1:int) : void
   {
      vo = Unify.vo(param1,"Activity") as ActivityVo;
      var _loc2_:int = int(vo.itemId);
      propMessage = this.createPropBodyMessage(329,295);
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc2_,0));
      this.addPropBodyEvent(propMessage);
   }
   
   override protected function initText() : void
   {
      txtNum = createTextField(474,264,43,28,"left",20,16774656,true,6034432);
      var _loc1_:String = TipsManager.white(String(EveryDaySetting.getIns().dungeonActivityCnt));
      txtNum.htmlText = _loc1_ + "/" + CommonConfig.dungeonActivityMax;
   }
   
   override public function dispose() : void
   {
      if(mcBtn)
      {
         mcBtn.dispose();
         mcBtn = null;
      }
      super.dispose();
   }
}
