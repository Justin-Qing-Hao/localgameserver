package modules.petWar.view
{
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.OpenTimeVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.petWar.model.PetWarProxy;
   import modules.petWar.view.item.OtherRole;
   import modules.petWar.view.item.ShowRole;
   import modules.utils.Unify;
   import modules.utils.time.TimeFactory;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class PWWaitView extends BasicView
   {
      
      private var txtTime:TextField;
      
      private var txtNum:TextField;
      
      private var txtTimeOpen:TextField;
      
      private var mcBtn:McMoreButton;
      
      private var showRole:ShowRole;
      
      private var otherRole:OtherRole;
      
      public function PWWaitView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("waitPanel");
         super.render();
         showRole = new ShowRole(this.getMc("container"));
         this.addChild(showRole);
         otherRole = new OtherRole();
         otherRole.setPanelByMc(this.getMc("other"));
         mcBtn = this.createMcMoreButton("btnStart");
         txtTime = this.createTextField(382,265,183,28,"center",20,0);
         txtNum = this.createTextField(452,109,33,31,"center",24,16777164);
         txtTimeOpen = TextManager.createTextMultiline(400,468,141,80,16);
         this.addChild(txtTimeOpen);
         var _loc1_:int = Unify.getOpenTimeId(PetWarProxy.help.openTimeType);
         var _loc2_:OpenTimeVo = ItemVoManager.getIns().getConfigVoById(_loc1_,"OpenTime") as OpenTimeVo;
         this.txtTimeOpen.htmlText = "<p align=\'center\'>" + _loc2_.describe + "</p>";
         this.updateTxtNum();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1194);
      }
      
      private function updateTxtNum() : void
      {
         txtNum.text = String(PetWarProxy.help.pvp);
      }
      
      public function initData() : void
      {
         mcBtn.currentPage = 0;
      }
      
      public function get isMatch() : Boolean
      {
         return mcBtn.currentPage == 1;
      }
      
      public function startLoad(param1:Object) : void
      {
         if(param1)
         {
            this.hides(["btn_close","btn_bag","btnStart","btn_setFight","btn_hl","btn_tf","btn_rank","btn_log","btn_shop","btn_help","btn_reward_season","txtTime"]);
            cancelTime();
         }
         else
         {
            this.shows(["btn_close","btn_bag","btnStart","btn_setFight","btn_hl","btn_tf","btn_rank","btn_log","btn_shop","btn_help","btn_reward_season","txtTime"]);
         }
      }
      
      public function startTime() : void
      {
         this.addCover();
         this.addChild(mcBtn.buttonmc);
         mcBtn.currentPage = 1;
         TimeFactory.getIns().removeTime(this.name);
         TimeFactory.getIns().createUpTime(this.name,this.onTime,3);
         otherRole.match(1);
      }
      
      public function cancelTime() : void
      {
         this.removeCover();
         txtTime.text = "";
         mcBtn.currentPage = 0;
         TimeFactory.getIns().removeTime(this.name);
         otherRole.match(0);
      }
      
      private function onTime(param1:Object) : void
      {
         if(this.parent)
         {
            txtTime.text = "匹配时间：" + param1.show;
         }
         else
         {
            TimeFactory.getIns().removeTime(this.name);
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",mcBtn.currentPage);
      }
   }
}

