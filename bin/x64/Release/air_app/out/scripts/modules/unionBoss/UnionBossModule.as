package modules.unionBoss
{
   import com.bit101.components.Label;
   import com.bit101.components.PushButton;
   import com.bit101.components.Text;
   import com.bit101.components.VBox;
   import com.bit101.components.Window;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.unionBoss.model.UnionBossProxy;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McProgressBar;
   
   public class UnionBossModule extends BasicModule
   {
      
      private var txtTitle:TextField;
      
      private var txtContent:TextField;
      
      private var txtNumTime:TextField;
      
      private var mcProgress:McProgressBar;
      
      private var mcMoreBtn:McMoreButton;
      
      private var totalMan:int;
      
      private var currMan:int;
      
      private var btnAdd:SimpleButton;
      
      public function UnionBossModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc4_:Window = null;
         var _loc1_:VBox = null;
         var _loc3_:Text = null;
         var _loc2_:String = null;
         var _loc7_:PushButton = null;
         var _loc5_:Label = null;
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         btnAdd = getBtn("btn_add");
         mcMoreBtn = createMcMoreButton("btn_fight");
         mcProgress = getMcProgress(mainPanel["mcProgress"]);
         mcProgress.value = 0;
         txtTitle = TextManager.createTextMultiline(460,191,394,60,20);
         txtContent = TextManager.createTextMultiline(460,254,404,60,18);
         txtNumTime = createTextField(504,312,262,21,"left",14,0);
         this.addChild(txtTitle);
         this.addChild(txtContent);
         txtTitle.text = ItemVoManager.getIns().getTipsContentById(350);
         totalMan = UnionManager.getIns().myUnionInfo.unionVo.battleNum;
         var _loc6_:Object = UnionManager.getIns().myUnionInfo.bossCopySetting;
         if(_loc6_.hasOwnProperty("bossId"))
         {
            this.update();
         }
         else
         {
            mcMoreBtn.currentPage = 0;
            txtContent.htmlText = ItemVoManager.getIns().getTipsContentById(351);
            txtNumTime.text = "";
            btnAdd.visible = false;
         }
         getBtn("btn_help").addEventListener("mouseOver",onMOver);
         btnAdd.addEventListener("mouseOver",onMOver);
         if(GameData.isDevelopLocal || GameData.isDebug)
         {
            _loc4_ = new Window(this,0,0,"联盟Boss调试窗口（本地才有）");
            _loc4_.setSize(400,200);
            _loc4_.hasCloseButton = true;
            _loc4_.hasMinimizeButton = true;
            _loc1_ = new VBox(_loc4_);
            _loc3_ = new Text(_loc1_);
            _loc2_ = "bossCopyBeginTime=" + DateModelManager.getIns().getFullDateTimeHz(UnionManager.getIns().myUnionInfo.bossCopyBeginTime);
            _loc2_ += "\n可进时间=" + DateModelManager.getIns().getFullDateTimeHz(UnionManager.getIns().myUnionInfo.bossCopyBeginTime - 600000);
            _loc3_.text = _loc2_;
            _loc3_.setSize(300,100);
            _loc7_ = new PushButton(_loc1_,0,0,"13分钟后开启",this.onTestReset);
            _loc7_.setSize(120,20);
            _loc5_ = new Label(_loc1_,0,0,"点完后，去加应战人数，应战，重开联盟界面");
         }
      }
      
      protected function onMOver(param1:MouseEvent) : void
      {
         var _loc3_:String = param1.target.name;
         var _loc4_:int = _loc3_ == "btn_help" ? 355 : 836;
         var _loc2_:* = _loc3_ == "btn_help" ? null : [remain,money];
         TipsManager.getIns().showSimple(Unify.tip(_loc4_,_loc2_),getBtn(_loc3_));
      }
      
      public function update() : void
      {
         var _loc5_:Object = UnionManager.getIns().myUnionInfo.bossCopySetting;
         var _loc4_:String = ItemVoManager.getIns().getMonsterNameById(_loc5_.bossId);
         var _loc1_:Number = Number(_loc5_.hour);
         var _loc6_:String = UnionBossProxy.fightWeek;
         var _loc3_:String = _loc1_ < 12 ? _loc6_ + "上午" + _loc1_ + ":00" : _loc6_ + "下午" + _loc1_ + ":00";
         currMan = _loc5_["cnt"] || 0;
         _loc4_ = TipsManager.red(_loc4_);
         _loc3_ = TipsManager.red(_loc3_);
         txtContent.htmlText = ItemVoManager.getIns().getTipIdAndReplaces(352,"num",[_loc4_,_loc3_,totalMan]);
         txtNumTime.text = ItemVoManager.getIns().getTipIdAndReplaces(353,"num",[currMan]);
         mcProgress.value = currMan / totalMan;
         mcProgress.setText(currMan + "/" + totalMan,284,0,-1);
         mcMoreBtn.currentPage = 1;
         if(EveryWeekSetting.getIns().leagueBossCopyCnt > 0)
         {
            if(currMan < totalMan)
            {
               mcMoreBtn.currentPage = 2;
            }
            else if(DateModelManager.getIns().week == 6)
            {
               mcMoreBtn.currentPage = 3;
            }
         }
         var _loc2_:int = UnionManager.getIns().myUnionInfo.bossCopyStatus;
         if(_loc2_ == 0)
         {
            mcMoreBtn.currentPage = 3;
         }
         btnAdd.visible = currMan < totalMan;
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("bossCopyBeginTime=",DateModelManager.getIns().getFullDateTimeHz(UnionManager.getIns().myUnionInfo.bossCopyBeginTime));
         }
      }
      
      private function onTestReset(param1:Event) : void
      {
         setTimeout(t1,100);
         setTimeout(t2,500);
         setTimeout(t3,1000);
      }
      
      private function t2() : void
      {
         var _loc1_:RequestVO = new RequestVO("scene.gmHandler.leagueEveryDayReset",{"day":1});
         _loc1_.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function t1() : void
      {
         var _loc1_:RequestVO = new RequestVO("scene.gmHandler.resetBossCopy",null);
         _loc1_.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function t3() : void
      {
         var _loc3_:Date = new Date();
         _loc3_.time += 780000;
         var _loc2_:int = _loc3_.hours;
         var _loc1_:int = _loc3_.minutes;
         var _loc4_:RequestVO = new RequestVO("scene.leagueHandler.changeBossCopySetting",{
            "hour":_loc2_,
            "min":_loc1_,
            "bossId":903301
         });
         _loc4_.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc4_);
         ApplicationFacade.getInstance().sendNotification("CMD_CLOSE_MODULE",null,"closeAllModule");
      }
      
      public function get hasEnoughMan() : Boolean
      {
         return currMan >= totalMan;
      }
      
      public function get money() : int
      {
         return remain * CommonConfig.unionBossBattleTicket;
      }
      
      public function get remain() : int
      {
         return totalMan - currMan;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(param1.currentTarget == mcMoreBtn)
         {
            this.newDispatchEvent("event-click",mcMoreBtn.currentPage);
         }
      }
      
      override public function dispose() : void
      {
         if(isActivity)
         {
            getBtn("btn_help").removeEventListener("mouseOver",onMOver);
         }
         super.dispose();
      }
   }
}

