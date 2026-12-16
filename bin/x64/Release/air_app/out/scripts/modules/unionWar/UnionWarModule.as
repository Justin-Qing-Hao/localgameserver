package modules.unionWar
{
   import com.wdcgame.filters.Filter;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.union.UnionWarVo;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.unionWar.model.UnionWarManager;
   import modules.unionWar.view.UnWarAppointView;
   import modules.unionWar.view.UnWarBuildView;
   import modules.unionWar.view.UnWarMapView;
   import modules.unionWar.view.UnWarMessageView;
   import modules.unionWar.view.UnWarRankView;
   import modules.unionWar.view.UnWarReportView;
   import modules.unionWar.view.UnWarViewBase;
   import modules.unionWar.view.UnWarVoteView;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.sun.McProgressBar;
   import viewers.component.WButton;
   import viewers.component.WButtonHasHit;
   
   public class UnionWarModule extends BasicModule
   {
      
      public static const test:Boolean = false;
      
      protected var progress:McProgressBar;
      
      protected var txtPress:TextField;
      
      protected var txtMan:TextField;
      
      protected var txtTip:TextField;
      
      private var maskProgressBar:Bitmap;
      
      private var _state1Displays:Sprite;
      
      private var _state2Displays:Sprite;
      
      private var _state3Displays:Sprite;
      
      private var _hold:Sprite;
      
      private var timerInter:uint;
      
      private var _testFirstTime:Boolean = true;
      
      private var deleted:Boolean;
      
      public function UnionWarModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc9_:int = 0;
         var _loc1_:WButtonHasHit = null;
         _hold = new Sprite();
         addChild(_hold);
         _state1Displays = new Sprite();
         addChild(_state1Displays);
         _state2Displays = new Sprite();
         addChild(_state2Displays);
         _state2Displays.visible = false;
         var _loc2_:Bitmap = getBitmap("maskbg");
         _loc2_.width = 940;
         _loc2_.height = 590;
         _hold.addChild(_loc2_);
         var _loc7_:Bitmap = getBitmap("bg1");
         _loc7_.x = 31.5;
         _loc7_.y = 91;
         _hold.addChild(_loc7_);
         var _loc5_:SimpleButton = getSimpleButton("btn_close");
         _loc5_.name = "btn_close";
         _loc5_.addEventListener("click",onBtnClick);
         _loc5_.x = 834;
         _loc5_.y = 118;
         _hold.addChild(_loc5_);
         var _loc4_:TextField = this.createTextField(573,436,130,21,"center",18);
         _loc4_.text = ItemVoManager.getIns().getTipsContentById(1246);
         _hold.addChild(_loc4_);
         txtTip = this.createtTitleTextMultiline(476,246,364,55,"",0,18);
         txtTip.text = Unify.tip(1181);
         _state1Displays.addChild(txtTip);
         _loc5_ = getSimpleButton("btn_yz");
         _loc5_.name = "btn_yz";
         _loc5_.addEventListener("click",onBtnClick);
         _loc5_.x = 469;
         _loc5_.y = 369;
         _state1Displays.addChild(_loc5_);
         _loc2_ = getBitmap("progress_bg0");
         _loc2_.x = 485;
         _loc2_.y = 322;
         _state1Displays.addChild(_loc2_);
         _loc2_ = getBitmap("headIcon");
         _loc2_.x = 469;
         _loc2_.y = 305;
         _state1Displays.addChild(_loc2_);
         _loc2_ = getBitmap("progress_bg");
         _state1Displays.addChild(_loc2_);
         _loc2_.x = 518;
         _loc2_.y = 325;
         var _loc3_:Bitmap = getBitmap("progress_bar");
         _loc3_.x = _loc2_.x + 1;
         _loc3_.y = _loc2_.y + 1;
         _state1Displays.addChild(_loc3_);
         maskProgressBar = new Bitmap();
         var _loc8_:BitmapData = new BitmapData(_loc2_.width,_loc2_.height,false,0);
         maskProgressBar.bitmapData = _loc8_;
         maskProgressBar.x = 518;
         maskProgressBar.y = 327;
         _state1Displays.addChild(maskProgressBar);
         _loc3_.mask = maskProgressBar;
         maskProgressBar.scaleX = 0;
         txtPress = this.createTextField(631,324,42,21,"center",14,16777215);
         _state1Displays.addChild(txtPress);
         _loc5_ = getSimpleButton("btn_wh");
         _loc5_.name = "btn_wh";
         _loc5_.addEventListener("click",onBtnClick);
         _loc5_.x = 807;
         _loc5_.y = 321;
         _state1Displays.addChild(_loc5_);
         _loc5_.addEventListener("mouseOver",this.onHelpOver);
         txtMan = this.createTextField(522,300,252,21,"center",14,0);
         txtMan.text = "已应战人数：0（截止星期五晚上24点）";
         _state1Displays.addChild(txtMan);
         var _loc6_:Array = [{
            "name":"btn_jxts",
            "scale":1,
            "x":488,
            "y":280
         },{
            "name":"btn_tstp",
            "scale":1
         },{
            "name":"btn_rmcm",
            "scale":1
         },{
            "name":"btn_lyb",
            "scale":1
         },{
            "name":"btn_ld",
            "scale":1,
            "x":488,
            "y":371
         },{
            "name":"btn_zb",
            "scale":1
         },{
            "name":"btn_qyzg",
            "scale":1
         },{
            "name":"bnt_shop",
            "scale":1
         }];
         _loc9_ = 0;
         while(_loc9_ < _loc6_.length)
         {
            _loc1_ = new WButtonHasHit([getBitmap(_loc6_[_loc9_].name + "1"),getBitmap(_loc6_[_loc9_].name + "2"),getBitmap(_loc6_[_loc9_].name + "3"),getBitmap("btn_hit1")],true);
            _loc1_.name = _loc6_[_loc9_].name;
            _loc1_.hit.name = _loc6_[_loc9_].name;
            if(!_loc6_[_loc9_].x)
            {
               _loc6_[_loc9_].x = _loc6_[_loc9_ - 1].x + 100;
               _loc6_[_loc9_].y = _loc6_[_loc9_ - 1].y;
            }
            _loc1_.x = _loc6_[_loc9_].x;
            _loc1_.y = _loc6_[_loc9_].y;
            _loc1_.hit.addEventListener("click",onBtnClick);
            _state2Displays.addChild(_loc1_);
            _loc9_++;
         }
         _loc5_ = getSimpleButton("btn_wh2");
         _loc5_.name = "btn_wh2";
         _loc5_.x = 795;
         _loc5_.y = 126;
         _hold.addChild(_loc5_);
         _loc5_.addEventListener("mouseOver",this.onHelpOver2);
         EventManager.on("evt_closeUnionWar",this.evt_closeUnionWar);
         if(this.unionWarVo)
         {
            this.initData();
         }
      }
      
      protected function onHelpOver(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = _state1Displays.getChildByName("btn_wh") as SimpleButton;
         TipsManager.getIns().showSimpleById(1230,_loc2_);
      }
      
      protected function onHelpOver2(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = _hold.getChildByName("btn_wh2") as SimpleButton;
         if(_loc2_)
         {
            TipsManager.getIns().showSimpleById(1247,_loc2_);
         }
      }
      
      public function initData() : void
      {
         var _loc1_:int = unionWarVo.state;
         SimpleTextLog.getIns().log("UnionModule state==========" + _loc1_);
         _state1Displays.visible = _loc1_ == 1;
         _state2Displays.visible = _loc1_ != 1;
         if(_loc1_ == 1)
         {
            updateYzManNum();
         }
         else if(_loc1_ == 2)
         {
            checkAllButtonOpen(0);
            timerInter = setInterval(do1Second,10000);
         }
         else if(_loc1_ == 3)
         {
            checkAllButtonOpen(0);
            timerInter = setInterval(do1Second,10000);
         }
         else if(_loc1_ == 4)
         {
            checkAllButtonOpen(0);
            timerInter = setInterval(do1Second,10000);
         }
      }
      
      override public function getBitmap(param1:String) : Bitmap
      {
         var _loc2_:Bitmap = super.getBitmap(param1);
         _loc2_.smoothing = true;
         return _loc2_;
      }
      
      private function evt_closeUnionWar() : void
      {
         var _loc1_:UnionWarMediator = ApplicationFacade.getInstance().retrieveMediator("unionWar") as UnionWarMediator;
         _loc1_.removeMySelf();
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         super.onBtnClick(param1);
         switch(param1.currentTarget.name)
         {
            case "btn_close":
               evt_closeUnionWar();
               break;
            case "btn_yz":
               gotoYz();
               break;
            case "btn_jxts":
               gotoJx();
               break;
            case "btn_tstp":
               gotoVote();
               break;
            case "btn_ld":
               gotoLd();
               break;
            case "btn_rmcm":
               gotoRm();
               break;
            case "btn_lyb":
               gotoLy();
               break;
            case "btn_zb":
               gotoZb();
               break;
            case "btn_qyzg":
               gotoRank();
               break;
            case "bnt_shop":
               Unify.openModule("shop",45);
         }
      }
      
      private function gotoYz() : void
      {
         UnionWarManager.getIns().applyLeagueWar(this.onServerYz);
      }
      
      private function gotoJx() : void
      {
         if(UnionManager.getIns().myUnionInfo.leaderId == UserModelManager.getIns().getCurretPlayerInfo().uid)
         {
            UnionWarManager.getIns().campaignLeagueWar(function(param1:*):void
            {
               if(param1.code == 200)
               {
                  CreateComponent.createAutoWarnBar("竞选成功");
               }
            });
         }
         else
         {
            CreateComponent.createAutoWarnBar("你不是盟主");
         }
      }
      
      private function gotoVote() : void
      {
         var self:UnionWarModule = this;
         UnionWarManager.getIns().getCampVoteInfo(function(param1:Object):void
         {
            if(param1.code == 200)
            {
               self.addChild(new UnWarVoteView(self._ass.getAssetByName(self.moduleName),param1));
            }
         });
      }
      
      private function gotoRm() : void
      {
         var self:UnionWarModule = this;
         if(UserModelManager.getIns().getCurretPlayerInfo().uid == unionWarVo.leaderId)
         {
            UnionWarManager.getIns().getCampVoteInfo(function(param1:Object):void
            {
               if(param1.code == 200)
               {
                  self.addChild(new UnWarAppointView(self._ass.getAssetByName(self.moduleName),param1));
               }
            });
         }
         else
         {
            CreateComponent.createAutoWarnBar("你不是统帅");
         }
      }
      
      private function gotoLy() : void
      {
         addChild(new UnWarMessageView(_ass.getAssetByName(this.moduleName)));
      }
      
      private function gotoLd() : void
      {
         var self:UnionWarModule = this;
         UnionWarManager.getIns().getLeagueWarCampInfo(function(param1:Object):void
         {
            var _loc2_:Object = null;
            if(param1.code == 200)
            {
               _loc2_ = UnionWarManager.getIns().campInfo;
               self.addChild(new UnWarMapView(_ass.getAssetByName(self.moduleName),_loc2_));
            }
         });
      }
      
      private function gotoRank() : void
      {
         var self:UnionWarModule = this;
         var c:int = unionWarVo.unionWar;
         UnionWarManager.getIns().getCampRank(c,function(param1:Object):void
         {
            var _loc2_:Object = null;
            if(param1.code == 200)
            {
               _loc2_ = UnionWarManager.getIns().campInfo;
               param1.unionWar = c;
               self.addChild(new UnWarRankView(_ass.getAssetByName(self.moduleName),param1));
            }
         });
      }
      
      private function gotoZb() : void
      {
         var self:UnionWarModule = this;
         UnionWarManager.getIns().getReports(UnionWarManager.getIns().curSession,0,function(param1:*):void
         {
            if(param1.code == 200)
            {
               self.addChild(new UnWarReportView(_ass.getAssetByName(self.moduleName),param1));
            }
         });
      }
      
      private function onServerYz(param1:Object) : void
      {
         if(param1.code == 200)
         {
            CreateComponent.createAutoWarnBar("应战成功");
            UnionManager.getIns().myUnionInfo.unionMemberSelfVo.leagueWarApply = 1;
            unionWarVo.leagueWarApplyNum = param1.leagueWarApplyNum;
            updateYzManNum();
         }
      }
      
      private function updateYzManNum() : void
      {
         var _loc3_:String = Unify.tip(1182,[unionWarVo.leagueWarApplyNum],["num"]);
         txtMan.text = _loc3_;
         var _loc4_:int = unionWarVo.leagueWarApplyNum;
         var _loc2_:int = unionWarVo.helpVo.battleNum;
         maskProgressBar.scaleX = _loc4_ / _loc2_;
         txtPress.text = _loc4_ + "/" + _loc2_;
         var _loc1_:SimpleButton = _state1Displays.getChildByName("btn_yz") as SimpleButton;
         if(unionWarVo.leagueWarApply)
         {
            _loc1_.mouseEnabled = false;
            _loc1_.removeEventListener("click",onBtnClick);
            _loc1_.filters = [Filter.grayFilter];
         }
      }
      
      private function do1Second() : void
      {
         DateModelManager.getIns().requestTime(checkAllButtonOpen);
      }
      
      private function checkAllButtonOpen(param1:Number) : void
      {
         if(this.deleted)
         {
            return;
         }
         checkButtonOpen("btn_jxts",[unionWarVo.date_jingxuan]);
         checkButtonOpen("btn_tstp",[unionWarVo.date_vote]);
         checkButtonOpen("btn_rmcm",[unionWarVo.date_build,unionWarVo.date_war,unionWarVo.date_delReport]);
         checkButtonOpen("btn_ld",[unionWarVo.date_build,unionWarVo.date_explore,unionWarVo.date_war,unionWarVo.date_delReport]);
         _testFirstTime = false;
      }
      
      private function checkButtonOpen(param1:String, param2:Array) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:WButtonHasHit = _state2Displays.getChildByName(param1) as WButtonHasHit;
         var _loc5_:Number = GameData.serverTime;
         if(this._testFirstTime)
         {
            _loc7_ = 0;
            while(_loc7_ < param2.length)
            {
               if(param2[_loc7_])
               {
                  SimpleTextLog.getIns().log(param1,"现在=" + DateModelManager.getIns().getFullDateTimeHz(_loc5_),"开始=" + DateModelManager.getIns().getFullDateTimeHz(param2[_loc7_][0]),"结束=" + DateModelManager.getIns().getFullDateTimeHz(param2[_loc7_][1]));
               }
               _loc7_++;
            }
         }
         var _loc4_:Boolean = false;
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            if(param2[_loc6_])
            {
               if(_loc5_ >= param2[_loc6_][0] && _loc5_ <= param2[_loc6_][1])
               {
                  _loc4_ = true;
                  break;
               }
            }
            _loc6_++;
         }
         if(!_loc4_)
         {
            _loc3_.filters = [Filter.grayFilter];
            _loc3_.enabled = false;
            _loc3_.hit.removeEventListener("click",onBtnClick);
         }
         else
         {
            _loc3_.filters = null;
            _loc3_.enabled = true;
            if(!_loc3_.hit.hasEventListener("click"))
            {
               _loc3_.hit.addEventListener("click",onBtnClick);
            }
         }
      }
      
      protected function get unionWarVo() : UnionWarVo
      {
         return UnionManager.getIns().unionWarVo;
      }
      
      private function cleanAsset(param1:Sprite) : void
      {
         var _loc2_:DisplayObject = null;
         if(!param1)
         {
            return;
         }
         while(param1.numChildren > 0)
         {
            _loc2_ = param1.getChildAt(0);
            if(_loc2_ is Bitmap)
            {
               if(Bitmap(_loc2_).bitmapData)
               {
                  Bitmap(_loc2_).bitmapData.dispose();
               }
            }
            else if(_loc2_ is WButton)
            {
               WButton(_loc2_).destroy();
            }
            else if(_loc2_ is SimpleButton)
            {
               _loc2_.removeEventListener("click",onBtnClick);
            }
            else if(_loc2_ is UnWarViewBase)
            {
               UnWarViewBase(_loc2_).destroy();
            }
            else if(_loc2_ is Sprite)
            {
               cleanAsset(_loc2_ as Sprite);
            }
            if(param1.contains(_loc2_))
            {
               param1.removeChild(_loc2_);
            }
         }
      }
      
      override public function dispose() : void
      {
         var _loc1_:SimpleButton = _state1Displays.getChildByName("btn_wh") as SimpleButton;
         if(_loc1_)
         {
            _loc1_.removeEventListener("mouseOver",this.onHelpOver);
         }
         var _loc2_:SimpleButton = _state1Displays.getChildByName("btn_wh2") as SimpleButton;
         if(_loc2_)
         {
            _loc2_.removeEventListener("mouseOver",this.onHelpOver2);
         }
         EventManager.off("evt_closeUnionWar",this.evt_closeUnionWar);
         cleanAsset(this);
         clearInterval(timerInter);
         this.deleted = true;
         super.dispose();
      }
      
      private function testBuild() : void
      {
         var _loc2_:Object = UnionWarManager.getIns().getUnionWarFortPosById(0);
         var _loc3_:Array = [];
         var _loc5_:int = 0;
         var _loc4_:Object = _loc2_;
         for each(var _loc1_:Object in _loc4_)
         {
            if(!_loc1_.iconArr)
            {
               _loc1_.iconArr = _loc1_.icon1.split(";");
            }
            if(!_loc1_.posArr)
            {
               _loc1_.posArr = _loc1_.pos.split(",");
               _loc1_.posArr[0] = int(_loc1_.posArr[0]);
               _loc1_.posArr[1] = int(_loc1_.posArr[1]);
            }
            addChild(new UnWarBuildView(_ass.getAssetByName(this.moduleName),{
               "score":0,
               "log":[],
               "bossIds":[2101011],
               "lv":0,
               "attr":2
            },_loc1_));
         }
      }
   }
}

