package modules.petHorse
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ResourceVO;
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.manager.PwcManager;
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.configs.CommonConfig;
   import models.managers.VipModelManager;
   import models.vo.ExpConfigVO;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PetBadgeVo;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetItemVo;
   import models.vo.pet.PetSwitchVo;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicHelp;
   import modules.petHorse.model.PetHorseProxy;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.NumberCom;
   import modules.utils.PetDisplay;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.ListBar;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McTabBar;
   
   public class PetHorseModule extends BasicModule implements IUpdate
   {
      
      private var fightPower:NumberCom;
      
      private var landSeaAir:MovieClip;
      
      private var sex:MovieClip;
      
      private var grow:MovieClip;
      
      private var star:MovieClip;
      
      private var goFight:MovieClip;
      
      private var fightHorseTabBar:McTabBar;
      
      private var tabbar:McTabBar;
      
      private var progress:McProgressBar;
      
      private var txtExp:TextField;
      
      private var txtLevel:TextField;
      
      private var btnEvolution:McMoreButton;
      
      private var btnGoFight:McMoreButton;
      
      private var btnFree:SimpleButton;
      
      private var btnRename:SimpleButton;
      
      private var btnChange:SimpleButton;
      
      private var iconPet:MovieClip;
      
      private var iconHorse:MovieClip;
      
      private var btnPet:MovieClip;
      
      private var btnHorse:MovieClip;
      
      private var listBar:ListBar;
      
      private var switchIcon:MovieClip;
      
      private var hetiIcon:MovieClip;
      
      private var container:MovieClip;
      
      private var petDisplay:PetDisplay;
      
      private var petIndex:int = 0;
      
      private var petInfoVo:PetInfoVo;
      
      private var tm:TextAttrManager;
      
      private var petItemVo:PetItemVo;
      
      private var petBadge:MovieClip;
      
      private var petElf:PropBody;
      
      private var btnHeti:SimpleButton;
      
      private var iconHeti:MovieClip;
      
      private var txtLisNum:TextField;
      
      public function PetHorseModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var hasHeTiCount:int;
         var petFight:PetInfoVo;
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         landSeaAir = mainPanel["landSeaAir"];
         sex = mainPanel["sex"];
         grow = mainPanel["grow"];
         goFight = mainPanel["goFight"];
         star = mainPanel["star"];
         btnChange = mainPanel["btnXh"];
         iconPet = mainPanel["pet"];
         iconHorse = mainPanel["horse"];
         btnPet = mainPanel["btnPet"];
         btnHorse = mainPanel["btnHorse"];
         container = mainPanel["container"];
         switchIcon = mainPanel["switchIcon"];
         hetiIcon = mainPanel["hetiIcon"];
         petBadge = mainPanel["petBadge"];
         btnGoFight = createMcMoreButton("btnGoFight");
         btnEvolution = createMcMoreButton("btnEvolution",null,null,true);
         btnHeti = mainPanel["btnHeti"];
         iconHeti = mainPanel["heti"];
         iconPet.gotoAndStop(2);
         iconHorse.gotoAndStop(1);
         iconHeti.gotoAndStop(1);
         hide();
         petDisplay = new PetDisplay();
         container.addChild(petDisplay);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(775);
         help.tip.addDisplayEvent("sex",773);
         help.tip.addClickEvent("sex",openSex);
         help.tip.addRectEvent("power",new Rectangle(160,525,210,32),796);
         help.tip.addDisplayEvent("btnF",Unify.hasP2 ? 1164 : 1163);
         progress = getMcProgress(mainPanel["progress"]);
         fightPower = CreateComponent.getFightNumber(242,528,this);
         createText();
         tabbar = getMcTabBar(["btn1","btn2","btn3","btn4"]);
         tabbar.tabbarIndex = 0;
         fightHorseTabBar = getMcTabBar(["btnPet","btnHorse"]);
         fightHorseTabBar.tabbarIndex = 0;
         this.propMessage = this.createPropBodyMessage(377,163);
         this.petElf = this.propMessage.propBodys[0];
         this.petElf.addEquipName("真灵");
         mainPanel.addChild(propMessage);
         createListBar();
         btnChange.addEventListener("mouseOver",onShowTips);
         btnHeti.addEventListener("mouseOver",onShowTips);
         petBadge.buttonMode = true;
         petBadge.addEventListener("click",onOpenPetBadge);
         petBadge.container.scaleX = petBadge.container.scaleY = 0.35;
         petBadge.addEventListener("mouseOver",onShowBadgeTips);
         this.updatePetBadge();
         mainPanel.addChild(container);
         this.setNoMouseEvent(container);
         hasHeTiCount = 0;
         petFight = PetHorseManager.getIns().getPetFight(0);
         if(petFight)
         {
            if(GameFrame.battleModelManager.getIsHeTiInBattle(petFight.petItemVo.entityId))
            {
               hasHeTiCount = hasHeTiCount + 1;
            }
         }
         petFight = PetHorseManager.getIns().getPetFight(1);
         if(petFight)
         {
            if(GameFrame.battleModelManager.getIsHeTiInBattle(petFight.petItemVo.entityId))
            {
               hasHeTiCount = hasHeTiCount + 1;
            }
         }
         if(hasHeTiCount > 0)
         {
            setTimeout(function():void
            {
               addMovieClip("markOut");
            },200);
         }
      }
      
      private function updateEquip() : void
      {
         if(!propMessage)
         {
            return;
         }
         removePropBodyAll(propMessage);
         var _loc2_:Equipment = petInfoVo.equipment;
         var _loc1_:ItemVo = _loc2_.petElf;
         if(_loc1_)
         {
            if(_loc1_.type == "petElf")
            {
               petElf.addPropByItemVo(_loc1_);
               petElf.icon.visible = false;
            }
            addPropBodyEvent(propMessage);
         }
      }
      
      override protected function onClickPropHandler(param1:PropBody) : void
      {
         this.newDispatchEvent("remove",{
            "petEntityId":petItemVo.entityId,
            "itemVo":param1.prop.itemVo
         });
      }
      
      private function onShowBadgeTips(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = PwcManager.getIns().getPetBadgeTips();
         TipsManager.getIns().showSimpleCustom(_loc2_,petBadge);
      }
      
      public function updatePetBadge() : void
      {
         var _loc3_:ResourceVO = null;
         var _loc1_:IconLoad = null;
         var _loc4_:PetBadgeVo = Unify.vo(PwcManager.getIns().curBadge,"PetBadge");
         var _loc2_:MovieClip = petBadge.container;
         _loc2_.removeChildren();
         if(_loc4_)
         {
            _loc3_ = ItemVoManager.getIns().getResourceVo(_loc4_.resourceId);
            _loc1_ = new IconLoad();
            _loc1_.load(_loc1_.getIconUrlByType("petBadge",_loc3_.icon1));
            _loc2_.addChild(_loc1_);
         }
      }
      
      private function onOpenPetBadge(param1:MouseEvent) : void
      {
         Unify.openModule("petBadge");
      }
      
      private function openSex() : void
      {
         this.newDispatchEvent("OPEN_SEX");
      }
      
      override public function setInitData(param1:Object) : void
      {
         initData = param1;
         if(tabbar)
         {
            tabbar.tabbarIndex = int(initData.localData);
         }
      }
      
      protected function onShowTips(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PetSwitchVo = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         _loc3_ = null;
         _loc2_ = null;
         _loc4_ = null;
         _loc5_ = null;
         if(param1.currentTarget == btnChange)
         {
            _loc3_ = ItemVoManager.getIns().getTipsContentById(175);
            _loc2_ = ItemVoManager.getIns().getConfigVoById(petInfoVo.configVo.id,"PetSwitch") as PetSwitchVo;
            _loc4_ = ItemVoManager.getIns().getPropName(int(_loc2_.consume_subType));
            _loc5_ = _loc3_.split("num")[0] + _loc2_.consume_count + "个" + _loc4_ + _loc3_.split("itemId")[1];
            TipsManager.getIns().showSimple(_loc5_,btnChange);
         }
         else if(param1.currentTarget == btnHeti)
         {
            _loc3_ = ItemVoManager.getIns().getTipsContentById(1000);
            _loc2_ = ItemVoManager.getIns().getConfigVoById(petInfoVo.configVo.id,"PetSwitch") as PetSwitchVo;
            _loc4_ = ItemVoManager.getIns().getPropName(int(_loc2_.consume_subType));
            _loc5_ = _loc3_.split("num")[0] + _loc2_.consume_count + "个" + _loc4_ + _loc3_.split("itemId")[1];
            TipsManager.getIns().showSimple(_loc5_,btnHeti);
         }
      }
      
      private function hide() : void
      {
         Unify.hide(goFight);
      }
      
      private function createText() : void
      {
         tm = new TextAttrManager(this);
         tm.isAddEvent = true;
         tm.petHorse();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(param1.currentTarget == tabbar)
         {
            this.newDispatchEvent("event-click",tabbar.tabbarIndex);
         }
         else if(petInfoVo)
         {
            if(petInfoVo.isPet && petInfoVo.configVo.hetiId > 0)
            {
               previewFusion();
               return;
            }
            if(!petInfoVo.isSwitch) fightHorseTabBar.setTabbarIndexNoEvent(0);
            this.newDispatchEvent("PET_HORSE_SWITCH");
         }
      }
      
      private function previewFusion() : void
      {
         var form:PetUserVO = petInfoVo.horseUserVo;
         if(!petInfoVo.isSwitch || !form || form.isInHeti || (petInfoVo.petUserVo && petInfoVo.petUserVo.isInHeti))
         {
            checkPetHorse();
            return;
         }
         var showFusion:Boolean = fightHorseTabBar.tabbarIndex == 1;
         if(showFusion)
         {
            // Keep the battle and inventory objects on the original pet.
            var preview:PetInfoVo = new PetInfoVo();
            preview.petItemVo = new PetItemVo();
            preview.petItemVo.id = petInfoVo.configVo.hetiId;
            preview.petItemVo.sex = petItemVo.sex;
            preview.petItemVo.facadeId = petItemVo.facadeId;
            preview.petItemVo.showFace = petItemVo.showFace;
            preview.setHorseUservo(form);
            preview.setPetUservo(petInfoVo.petUserVo);
            petDisplay.create(preview);
         }
         else
         {
            createRole();
         }
         iconPet.gotoAndStop(showFusion ? 1 : 2);
         iconHeti.gotoAndStop(showFusion ? 2 : 1);
      }

      private function createListBar() : void
      {
         petIndex = 0;
         var _loc2_:Array = PetHorseManager.getIns().getPetNames();
         listBar = CreateComponent.createListBar(listBar,_loc2_,onListBar,mainPanel["btn_gh"],210,60);
         if(listBar)
         {
            this.addChild(listBar);
            changePet();
         }
         if(!txtLisNum)
         {
            txtLisNum = this.createTextField(400,62,100,20,"left",13);
         }
         var _loc1_:int = CommonConfig.petMaxNum + VipModelManager.getIns().vipVo.petPackageNum;
         txtLisNum.text = "[灵宠：" + _loc2_.length + "/" + _loc1_ + "]";
      }
      
      private function onListBar(param1:MoonEvent) : void
      {
         petIndex = int(param1.data);
         changePet();
      }
      
      private function changePet() : void
      {
         petInfoVo = PetHorseManager.getIns().getPetInfoVoByIndex(petIndex);
         this.newDispatchEvent("change",petInfoVo);
         updatePet();
         checkPetHorse();
      }
      
      private function updateBtnEvolution() : void
      {
         var _loc3_:int = petInfoVo.configVo.grow == 1 ? 0 : 1;
         btnEvolution.currentPage = _loc3_;
         btnEvolution.buttonmc.visible = petInfoVo.configVo.grow != 3;
         var _loc2_:String = btnEvolution.buttonmc.name;
         help.tip.removeEvent(_loc2_);
         if(btnEvolution.buttonmc.visible && btnEvolution.currentPage == 1)
         {
            help.tip.addDisplayEvent(_loc2_,629);
         }
         if(petInfoVo.configVo.originalFacadeId > 0)
         {
            if(btnEvolution.buttonmc.totalFrames > 7)
            {
               btnEvolution.buttonmc.visible = true;
               btnEvolution.currentPage = 2;
            }
         }
         var _loc1_:MovieClip = mainPanel;
         var _loc4_:Array = [_loc1_["btnEvolution"],_loc1_["btnGoFight"],_loc1_["btnFree"],_loc1_["btnRename"]];
         if(btnEvolution.buttonmc.visible)
         {
            Unify.displayRank(_loc4_,4,7,0,121,324);
         }
         else
         {
            Unify.displayRank(_loc4_.slice(1),3,7,0,167,324);
         }
      }
      
      private function checkPetHorse() : void
      {
         if(petInfoVo.isSwitch)
         {
            if(petInfoVo.isPet)
            {
               fightHorseTabBar.setTabbarIndexNoEvent(0);
            }
            else
            {
               fightHorseTabBar.setTabbarIndexNoEvent(1);
            }
         }
         else
         {
            fightHorseTabBar.setTabbarIndexNoEvent(0);
         }
      }
      
      private function createRole() : void
      {
         petDisplay.create(petInfoVo);
      }
      
      public function updatePet() : void
      {
         petItemVo = petInfoVo.petItemVo;
         sex.gotoAndStop(petItemVo.sex);
         landSeaAir.gotoAndStop(petInfoVo.configVo.roost);
         grow.gotoAndStop(petInfoVo.configVo.grow + 1);
         star.gotoAndStop(petItemVo.quality);
         updateFightStatus();
         createRole();
         requestFight();
         tm.level.text = Unify.getLevelFormat(petInfoVo.petUserVo.level);
         updateExp();
         updateSwitch();
         updateEquip();
         var _loc1_:PetUserVO = petInfoVo.uservo;
         tm.hpMax.text = "" + Unify.round(_loc1_.allhpMax);
         tm.atk.text = "" + Unify.round(_loc1_.allatk);
         tm.hit.text = "" + Unify.round(_loc1_.allhit);
         tm.critical.text = "" + Unify.round(_loc1_.allcritical);
         tm.lucky.text = "" + Unify.round(_loc1_.alllucky);
         tm.reHP.text = "" + Unify.round(_loc1_.allreHP);
         tm.phyDef.text = "" + Unify.round(_loc1_.allphyDef);
         tm.dodge.text = "" + Unify.round(_loc1_.alldodge);
         tm.toughness.text = "" + Unify.round(_loc1_.alltoughness);
         tm.guardian.text = "" + Unify.round(_loc1_.allguardian);
         this.updateBtnEvolution();
      }
      
      protected function requestFight() : void
      {
         var time:ITime = TimeFactory.getIns().createTime("PetHorseModule");
         time.setTimeStart(1);
         time.setBackFunction(function(param1:Object):void
         {
            if(param1.value == 0)
            {
               trace("请求战力");
               FightPowerManager.getIns().getPetFightPower(updateFight,{"entityId":petInfoVo.petItemVo.entityId});
            }
         });
      }
      
      protected function updateFight(param1:Object = null) : void
      {
         if(this.parent)
         {
            fightPower.number = param1.fightPower;
            petInfoVo.petItemVo.fightPower = param1.fightPower;
         }
      }
      
      public function updateFightStatus() : void
      {
         Unify.hide(goFight);
         btnGoFight.currentPage = 0;
         var _loc1_:int = petItemVo.fightStatus;
         if(_loc1_ >= 0)
         {
            btnGoFight.currentPage = 1;
            Unify.show(goFight);
            if(hasP2)
            {
               goFight.gotoAndStop(_loc1_ + 2);
            }
            else
            {
               goFight.gotoAndStop(1);
            }
         }
      }
      
      private function updateExp() : void
      {
         PetHorseProxy.currPetInfoVo = petInfoVo;
         var _loc2_:PetUserVO = petInfoVo.petUserVo;
         var _loc1_:ExpConfigVO = ItemVoManager.getIns().getExpConfigVO(_loc2_.level);
         tm.exp.text = _loc2_.exp + "/" + _loc1_.upgradeEXP;
         progress.value = _loc2_.exp / _loc1_.upgradeEXP;
         if(_loc2_.level == CommonConfig.levelMax)
         {
            tm.exp.text = "当前版本已满级";
            progress.value = 1;
         }
      }
      
      private function updateSwitch() : void
      {
         var _loc1_:PetSwitchVo = null;
         // Activation can switch forms without another click on the tab bar.
         fightHorseTabBar.setTabbarIndexNoEvent(petInfoVo.isPet ? 0 : 1);
         Unify.hide(iconPet,iconHorse,btnPet,btnHorse,btnChange,switchIcon,btnHeti,iconHeti,hetiIcon);
         if(petInfoVo.isSwitch == false)
         {
            if(ItemVoManager.getIns().hasConfigVoById(petItemVo.id,"PetSwitch"))
            {
               _loc1_ = ItemVoManager.getIns().getConfigVoById(petItemVo.id,"PetSwitch") as PetSwitchVo;
               if(petItemVo.level >= _loc1_.level)
               {
                  Unify.show(btnChange);
                  if(PetConfigVO(petItemVo.configVo).switchId > 0 && PetConfigVO(petItemVo.configVo).hetiId <= 0)
                  {
                     Unify.show(iconPet,iconHorse,btnPet,btnHorse,switchIcon);
                     iconPet.gotoAndStop(2);
                     iconHorse.gotoAndStop(1);
                  }
                  if(PetConfigVO(petItemVo.configVo).hetiId > 0)
                  {
                     Unify.hide(btnChange);
                     Unify.show(btnHeti,hetiIcon);
                  }
               }
            }
         }
         else
         {
            Unify.show(iconPet,iconHorse,btnPet,btnHorse,switchIcon);
            iconPet.gotoAndStop(1);
            iconHorse.gotoAndStop(1);
            iconHeti.gotoAndStop(1);
            if(petInfoVo.isPet)
            {
               iconPet.gotoAndStop(2);
            }
            else
            {
               iconHorse.gotoAndStop(2);
               iconHeti.gotoAndStop(2);
            }
            if(PetConfigVO(petItemVo.configVo).hetiId > 0)
            {
               Unify.hide(iconHorse,switchIcon);
               Unify.show(iconHeti,hetiIcon);
            }
         }
      }
      
      public function updateItem() : void
      {
         updatePet();
         updateExp();
         listBar.updateOpenText(petInfoVo.petItemVo.petName,petIndex);
      }
      
      public function updateFree() : void
      {
         createListBar();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.currentTarget == btnGoFight)
         {
            _loc2_ = {
               "itemVo":petInfoVo.petItemVo,
               "index":ClickRoleHead.index
            };
            if(hasP2 && goFight.visible)
            {
               _loc2_.index = goFight.currentFrame - 2;
            }
            this.newDispatchEvent("PET_FIGHT_REST",{
               "type":btnGoFight.currentPage,
               "pet":_loc2_
            });
         }
         else
         {
            this.newDispatchEvent("OPEN_JH",{"type":btnEvolution.currentPage});
         }
      }
      
      public function get data() : Object
      {
         return {
            "entityId":petInfoVo.petItemVo.entityId,
            "petId":petInfoVo.petItemVo.id,
            "petLevel":petInfoVo.petUserVo.level
         };
      }
      
      public function get hasEquip() : Boolean
      {
         return petInfoVo.equipment.petEquip.length > 0;
      }
      
      public function get isPet() : Boolean
      {
         return petInfoVo.isPet;
      }
      
      override public function dispose() : void
      {
         if(tm)
         {
            tm.dispose();
            tm = null;
            petDisplay.dispose();
            petDisplay = null;
         }
         btnChange.removeEventListener("mouseOver",onShowTips);
         petBadge.removeEventListener("click",onOpenPetBadge);
         petBadge.removeEventListener("mouseOver",onShowBadgeTips);
         super.dispose();
      }
   }
}

