package modules.sweep
{
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.TaskManager;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.VipModelManager;
   import models.vo.module.DungeonTreasureShareVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SweepVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.createTeam.model.CreateTeamProxy;
   import modules.sweep.view.SweepListView;
   import modules.sweep.view.SweepNextPrevView;
   import modules.sweep.view.SweepShowView;
   import modules.utils.Unify;
   import modules.utils.prop.PropItem;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McProgressBar;
   
   public class SweepModule extends BasicModule
   {
      
      public var sweepVo:SweepVo;
      
      public var consumeMoney:int = 0;
      
      private var btnStart:McMoreButton;
      
      private var showView:SweepShowView;
      
      private var progress:McProgressBar;
      
      private var txtExp:TextField;
      
      private var txtMoney:TextField;
      
      private var txtExplain:TextField;
      
      private var txtTitle:TextField;
      
      private var txtName:TextField;
      
      private var propPanel:PropItem;
      
      private var listView:SweepListView;
      
      private var nextPrevView:SweepNextPrevView;
      
      private var ownPassCom:Boolean;
      
      public function SweepModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         btnStart = this.createMcMoreButton("btn_start");
         progress = this.getMcProgress(mainPanel["progress"]);
         propMessage = this.createPropBodyMessage(170,211,10,5,4,4);
         showView = new SweepShowView(this.moduleName);
         showView.x = 503;
         showView.y = 153;
         this.addChild(showView);
         propPanel = new PropItem(421,1037);
         propPanel.newAddEventListener("event-click",onClick);
         this.createText();
         listView = new SweepListView(this.moduleName);
         listView.newAddEventListener("change",onListHandler);
         this.addChild(listView);
         nextPrevView = new SweepNextPrevView(this.moduleName);
         nextPrevView.newAddEventListener("change",onListHandler);
         this.addChild(nextPrevView);
      }
      
      protected function onListHandler(param1:MoonEvent) : void
      {
         sweepVo = param1.data as SweepVo;
         this.updateData();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",{"mid":sweepVo.id});
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function createText() : void
      {
         this.txtExp = this.createTextField(314,106,56,20,"center",14);
         this.txtName = this.createTextField(248,146,160,27,"center",20,0);
         this.txtMoney = this.createTextField(237,503,180,25,"center",16,15553536);
         this.txtExplain = TextManager.createTextMultiline(165,351,330,97,16);
         this.txtTitle = TextManager.createTextMultiline(491,81,271,48,18);
         this.addChild(txtExplain);
         this.addChild(txtTitle);
      }
      
      override public function setInitData(param1:Object) : void
      {
         initData = param1;
         var _loc2_:int = int(initData.localData.id);
         sweepVo = ItemVoManager.getIns().getConfigVoById(_loc2_,"Sweep") as SweepVo;
         nextPrevView.setData(sweepVo);
         this.checkList();
         this.updateData();
      }
      
      private function updateData() : void
      {
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Boolean = false;
         this.updateText();
         this.updateProp();
         var _loc6_:Boolean = false;
         var _loc4_:LevelRecordVO = ItemVoManager.getIns().getLevelRecordById(sweepVo.id);
         var _loc1_:Boolean = _loc4_.star >= sweepVo.star;
         if(_loc1_)
         {
            _loc2_ = FightPowerManager.getIns().p1CurrentFight;
            _loc5_ = FightPowerManager.getIns().p2CurrentFight;
            _loc2_ = _loc2_ > _loc5_ ? _loc2_ : _loc5_;
            _loc3_ = _loc2_ >= sweepVo.powerMin;
            if(_loc3_)
            {
               _loc6_ = true;
            }
         }
         if(_loc6_)
         {
            _loc6_ = this.ownPassCom;
         }
         btnStart.buttonIsEnabled(_loc6_);
      }
      
      private function checkList() : void
      {
         var _loc1_:Boolean = sweepVo.type == 1 || sweepVo.deductDungeonId != -1;
         this.listView.visible = _loc1_;
         this.txtName.visible = !_loc1_;
         if(_loc1_)
         {
            this.listView.setData(initData.localData.type);
            this.listView.checkIndex(initData.localData);
         }
      }
      
      private function updateProp() : void
      {
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc1_:Array = sweepVo.showItem.split(";");
         Unify.hide(propMessage.array);
         removePropBodyAll(propMessage);
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = new ItemVo(_loc1_[_loc3_],0);
            propMessage.propBodys[_loc3_].addPropByItemVo(_loc2_);
            propMessage.propBodys[_loc3_].visible = true;
            _loc3_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      private function updateText() : void
      {
         var _loc19_:String = null;
         var _loc3_:String = null;
         var _loc11_:String = null;
         var _loc5_:LevelRecordVO = null;
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         var _loc15_:int = 0;
         var _loc14_:DungeonTreasureShareVo = null;
         txtTitle.text = ItemVoManager.getIns().getTipReplace(418,VipModelManager.getIns().vipVo.sweepEnergyMax);
         var _loc1_:int = Unify.sweepEnergy;
         var _loc16_:int = VipModelManager.getIns().vipVo.sweepEnergyMax;
         progress.value = _loc1_ / _loc16_;
         this.txtExp.text = _loc1_ + "/" + _loc16_;
         var _loc9_:LevelRecordVO = ItemVoManager.getIns().getLevelRecordById(sweepVo.id);
         var _loc4_:int = _loc9_.dailyCountMax - _loc9_.dailyCount;
         var _loc21_:int = int(ItemVoManager.getIns().getConfigVoById(sweepVo.consumeId,"ConsumeConfig").consume_count);
         var _loc2_:int = FightPowerManager.getIns().p1CurrentFight;
         var _loc13_:int = FightPowerManager.getIns().p2CurrentFight;
         _loc2_ = _loc2_ > _loc13_ ? _loc2_ : _loc13_;
         var _loc22_:int = sweepVo.powerMin;
         var _loc8_:int = _loc9_.star;
         var _loc17_:int = sweepVo.star;
         var _loc12_:Boolean = _loc9_.passNum > 0;
         var _loc18_:String = "#ED5400";
         var _loc6_:String = "今日剩余次数：" + _loc4_;
         var _loc20_:String = "消耗扫荡能量：" + _loc21_;
         if(BuffSceneManager.getIns().hasMonthCardBuff())
         {
            _loc20_ += "（扫荡不消耗能量）";
         }
         if(_loc2_ >= _loc22_)
         {
            _loc3_ = "需要战力：" + _loc22_;
         }
         else
         {
            _loc3_ = "需要战力：" + _loc22_ + TipsManager.selectColor("（当前战力" + _loc2_ + "）",_loc18_);
         }
         if(_loc8_ >= _loc17_)
         {
            _loc11_ = "需要评星：" + _loc17_;
         }
         else
         {
            _loc11_ = "需要评星：" + _loc17_ + TipsManager.selectColor("（当前星数" + _loc8_ + "）",_loc18_);
         }
         if(_loc17_ == 0)
         {
            if(sweepVo.taskId > 0)
            {
               _loc12_ = TaskManager.getIns().taskIsCompleteById(sweepVo.taskId);
               _loc19_ = ItemVoManager.getIns().getConfigVoById(sweepVo.taskId,"TaskType").name;
               _loc11_ = "完成任务：" + (_loc12_ ? _loc19_ : _loc19_ + TipsManager.selectColor("（当前未完成）",_loc18_));
            }
            else if(sweepVo.magicweaponId > 0)
            {
               _loc12_ = BagModelManager.getIns().getMagicweaponById(sweepVo.magicweaponId) != null;
               _loc19_ = ItemVoManager.getIns().getConfigVoById(sweepVo.magicweaponId,"Magicweapon").name;
               _loc11_ = "拥有法宝：" + (_loc12_ ? _loc19_ : _loc19_ + TipsManager.selectColor("（当前未拥有）",_loc18_));
            }
            else
            {
               _loc11_ = "需要通关：" + (_loc12_ ? sweepVo.name : sweepVo.name + TipsManager.selectColor("（当前未通关）",_loc18_));
            }
         }
         if(sweepVo.deductDungeonId != -1)
         {
            _loc5_ = ItemVoManager.getIns().getLevelRecordById(sweepVo.deductDungeonId);
            _loc4_ = _loc5_.dailyCountMax - _loc5_.dailyCount;
            _loc4_ = _loc4_ > 0 ? _loc4_ : 0;
            _loc6_ = "今日剩余次数：" + _loc4_;
         }
         else if(sweepVo.type == 1 || sweepVo.type == 2)
         {
            _loc10_ = int(ItemVoManager.getIns().getConfigVoById(sweepVo.id,"DungeonHelper").type);
            _loc4_ = ItemVoManager.getIns().getDungeonHelperNumRemain(_loc10_);
            _loc6_ = "今日剩余次数：" + _loc4_;
         }
         else if(sweepVo.type == 3)
         {
            _loc12_ = true;
            _loc20_ = _loc3_ = _loc11_ = "";
            _loc6_ = Unify.tip(1147);
         }
         else if(sweepVo.type == 4)
         {
            _loc4_ = sweepVo.id == 300113 ? Math.max(0,2 - _loc9_.dailyCount) : CreateTeamProxy.nightmareCount;
            _loc6_ = "今日剩余次数：" + _loc4_;
         }
         this.ownPassCom = _loc12_;
         txtExplain.htmlText = _loc6_ + "\n" + _loc20_ + "\n" + _loc3_ + "\n" + _loc11_;
         txtName.text = _loc9_.levelConfig.name;
         txtMoney.text = "";
         consumeMoney = 0;
         this.btnStart.currentPage = 0;
         if(_loc4_ == 0 || _loc1_ < _loc21_)
         {
            this.btnStart.currentPage = 1;
            _loc7_ = int(_loc9_.levelConfig.consume_count);
            if(_loc1_ < _loc21_)
            {
               consumeMoney += CommonConfig.sweepEnergyTicket * (_loc21_ - _loc1_);
               _loc15_ = 423;
            }
            if(_loc4_ == 0)
            {
               if(_loc7_ > 0)
               {
                  consumeMoney += _loc7_;
               }
               _loc15_ = 424;
            }
            if(_loc4_ == 0 && _loc4_ == _loc1_)
            {
               _loc15_ = 425;
            }
            if(sweepVo.type == 3)
            {
               _loc15_ = 1146;
               this.btnStart.currentPage = 0;
            }
            if(sweepVo.type == 4 && sweepVo.id != 300113)
            {
               _loc14_ = Unify.vo(1400200,"DungeonTreasureShare");
               if(_loc4_ == 0)
               {
                  consumeMoney += _loc14_.purchaseTicket;
               }
            }
            txtMoney.text = ItemVoManager.getIns().getTipReplace(_loc15_,consumeMoney);
         }
      }
      
      public function get isAgain() : Boolean
      {
         return this.btnStart.currentPage == 1;
      }
      
      public function addPropPanel() : void
      {
         this.addChild(propPanel);
         propPanel.update();
      }
      
      public function updatePropPanel() : void
      {
         this.updateText();
         propPanel.update();
      }
      
      public function update(param1:Object) : void
      {
         this.updateText();
         showView.update(param1);
      }
      
      public function get againTips() : String
      {
         return txtMoney.text;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

