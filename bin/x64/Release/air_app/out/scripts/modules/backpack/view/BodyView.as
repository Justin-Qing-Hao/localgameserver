package modules.backpack.view
{
   import com.ywxgame.face.IChangeRole;
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.vo.RecordUserVo;
   import controllers.ClickRoleHead;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.ExpConfigVO;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RoleIconVo;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.abc.ResistView;
   import modules.abc.TextAttrManager;
   import modules.abc.TextName;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.title.model.TitleProxy;
   import modules.utils.CreateComponent;
   import modules.utils.DisplayObjectTips;
   import modules.utils.MaterialManager;
   import modules.utils.NumberCom;
   import modules.utils.RoleLoad;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.weaponSpirit.model.WSpiritProxy;
   import org.moon.TipsManager;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McProgressBar;
   import viewers.component.ManDisplay;
   
   public class BodyView extends BasicView implements IUpdate, IChangeRole
   {
      
      protected var roleName:MovieClip;
      
      protected var btnSz:McMoreButton;
      
      protected var tm:TextAttrManager;
      
      protected var txtName:TextName;
      
      protected var progress:McProgressBar;
      
      protected var fightPower:NumberCom;

      protected var roleLevel:NumberCom;
      
      protected var onePageNum:int = 11;
      
      protected var clickPropBody:PropBody;
      
      protected var roleDisplay:ManDisplay;
      
      protected var resist:ResistView;
      
      protected var fightData:Object;
      
      protected var icon:RoleLoad;
      
      protected var displayTips:DisplayObjectTips;
      
      protected var titleEffect:MovieClip;
      
      protected var itemUid:ItemUid;
      
      protected var btns:Vector.<McButton> = new Vector.<McButton>();
      
      protected var qlBtns:Array = [];
      
      protected var qlRedPoint:Sprite;

      private var spiritLevels:Array = [];
      private var showSpirit:Boolean = false;
      private var currentBag:int = 0;
      
      public function BodyView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc1_:MovieClip = null;
         mainPanel = addMovieClip("bodyPanel");
         super.render();
         qlRedPoint = Unify.redSprite;
         help = new BasicHelp(mainPanel);
         icon = new RoleLoad();
         roleName = mainPanel.roleName;
         roleName.addChild(icon);
         btnSz = createMcMoreButton("btn_sz",mainPanel);
         btnSz.currentPage = userVo.showFashion;
         progress = getMcProgress(mainPanel["progress"]);
         var modern:Boolean = mainPanel.getChildByName("btnChangeEquip") != null;
         txtName = modern ? new TextName(189,70,133,25,18) : new TextName(185,69,140,25,18);
         this.addChild(txtName);
         txtName.name = "__localNicknameOpen";
         txtName.mouseChildren = false;
         txtName.buttonMode = true;
         txtName.addEventListener("click",onOver,false,0,true);
         tm = new TextAttrManager(mainPanel);
         tm.isAddEvent = true;
         tm.role();
         if(modern)
         {
            roleLevel = new NumberCom();
            roleLevel.x = 164;
            roleLevel.y = 315;
            mainPanel.addChild(roleLevel);
            roleLevel.setTextures(MaterialManager.getIns().getClass("level_number"));
            roleLevel.intervel = -4;
            roleLevel.name = "roleLevel";
            roleLevel.isCenter = true;
         }
         fightPower = CreateComponent.getFightNumber(251,522,this.mainPanel);
         fightPower.name = "fightPower";
         createProp();
         if(modern)
         {
            var toggle:MovieClip = mainPanel["btnChangeEquip"];
            toggle.gotoAndStop(1);
            toggle.buttonMode = Unify.isPassLevel(CommonConfig.refineStoneDayMaxNum);
            toggle.mouseChildren = false;
            if(toggle.buttonMode) toggle.addEventListener("click",switchEquip,false,0,true);
            for each(var pos:int in [1,2,4,5])
            {
               var slot:PropBody = propMessage.propBodys[pos];
               var label:TextField = createTextField(slot.x + 55,slot.y + 4,1,1,"right",15,16777215,true,5905925);
               label.mouseEnabled = false;
               spiritLevels.push(label);
               propMessage.addChild(label);
            }
         }
         updateText();
         updateProp();
         resist = new ResistView(null);
         mainPanel["resistMc"].addEventListener("mouseOver",onOver);
         createSelfView();
         if(mainPanel.getChildByName("uid"))
         {
            _loc1_ = mainPanel["uid"];
            this.addChild(_loc1_);
            itemUid = new ItemUid(_loc1_);
         }
         completeRender();
         setOpenPersonShow();
         createRole();
      }
      
      protected function createSelfView() : void
      {
         checkTitle();
         createQiLing();
      }
      
      protected function createQiLing() : void
      {
         var createBtn:* = function(param1:int):void
         {
            var charId:int = param1;
            var vo:RoleIconVo = Unify.vo(Unify.getRoleIdChange(charId),"RoleIcon");
            var urls:Array = vo.weaponSpiritType.split(";");
            var i:int = 0;
            while(i < urls.length)
            {
               urls[i] = "role/" + urls[i];
               i = i + 1;
            }
            CreateComponent.createImageButton(urls,function(param1:BasicButton):void
            {
               var btn:BasicButton = param1;
               var createPropBtn:* = function(param1:BasicButton, param2:int):void
               {
                  var btn:BasicButton = param1;
                  var id:int = param2;
                  var propBody:PropBody = new PropBody(MaterialManager.getIns().getMovieClip("wsBg"));
                  propBody.addPropByItemVo(new ItemVo(id));
                  propBody.x = 2;
                  propBody.y = 5;
                  btn.removeChildAll();
                  btn.clearSkill();
                  btn.addChild(propBody);
                  propBody.addEventListener("mouseOver",function(param1:MouseEvent):void
                  {
                     TipsManager.getIns().ShowPropTips(propBody.prop,propBody);
                  });
               };
               if(!self.parent)
               {
                  return;
               }
               btn.x = 355;
               btn.y = 95;
               qlRedPoint.x = btn.x + 10;
               qlRedPoint.y = btn.y + 10;
               self.addChildAt(btn,2);
               self.addChild(qlRedPoint);
               updateRedPoint();
               btn.btnData = {"charId":charId};
               btn.newAddEventListener("event-click",function(param1:MoonEvent):void
               {
                  var _loc2_:int = int(param1.currentTarget.btnData.charId);
                  newDispatchEvent("weaponSpirit",{"charId":_loc2_});
               });
               qlBtns.push(btn);
               if(qlBtns.length == 2)
               {
                  Unify.hide(qlBtns);
                  qlBtns[ClickRoleHead.index].visible = true;
               }
               else if(Unify.hasP2)
               {
                  createBtn(Unify.u2.charId);
               }
               if(qlBtns.length == 1)
               {
                  if(Unify.u1.equipments.weaponSpirit)
                  {
                     createPropBtn(btn,Unify.u1.equipments.weaponSpirit.id);
                  }
               }
               if(qlBtns.length == 2)
               {
                  if(Unify.u2.equipments.weaponSpirit)
                  {
                     createPropBtn(btn,Unify.u2.equipments.weaponSpirit.id);
                  }
               }
            });
         };
         var self:Sprite = this;
         createBtn(Unify.u1.charId);
      }
      
      public function updateRedPoint() : void
      {
         if(qlRedPoint)
         {
            qlRedPoint.visible = WSpiritProxy.hasRedPoint;
         }
      }
      
      protected function setOpenPersonShow() : void
      {
         help.tip.addDisplayEvent("roleName",615);
         help.tip.addClickEvent("roleName",(function():*
         {
            var back:Function;
            return back = function():void
            {
               if(GameData.playerPos == "battle")
               {
                  alert(0,"副本中不可以查看个人展览");
               }
               else
               {
                  Unify.sendNotification("CMD_CREATE_MODULE",{"uid":GameData.uid},"personalShow");
               }
            };
         })());
      }
      
      protected function completeRender() : void
      {
      }
      
      protected function checkTitle() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         displayTips = new DisplayObjectTips();
         displayTips.addEvent(mainPanel["btn_title"],236);
         titleEffect = mainPanel.titleEffect;
         titleEffect.visible = false;
         setNoMouseEvent(titleEffect);
         var _loc1_:TitleProxy = new TitleProxy();
         var _loc4_:Array = _loc1_.data;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_];
            if(_loc2_.isUpdate)
            {
               titleEffect.visible = true;
               break;
            }
            _loc3_++;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         btnSz.currentPage = 1 - btnSz.currentPage;
         this.newDispatchEvent("change",btnSz.currentPage);
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         var panel:MovieClip = null;
         var field:TextField = null;
         var label:TextField = null;
         var button:MovieClip = null;
         var row:Object = null;
         var current:RecordUserVo = RecordUserManager.getIns().currentRecordVo;
         if(param1.type != "click")
         {
            var resistText:String = resist.setResistTipsByUserVo(userVo);
            TipsManager.getIns().showSimple(resistText,param1.currentTarget as DisplayObject);
            return;
         }
         if(!this.parent)
         {
            return;
         }
         panel = this.parent.getChildByName("__localNicknamePanel") as MovieClip;
         var action:String = String(param1.currentTarget.name);
         if(action == "__localNicknameOpen")
         {
            if(panel)
            {
               if(panel["owner"] === this)
               {
                  panel.visible = true;
               }
               return;
            }
            if(!current || !current._id)
            {
               return;
            }
            panel = new MovieClip();
            panel.name = "__localNicknamePanel";
            panel["owner"] = this;
            panel["recordIndex"] = current.index;
            panel["recordId"] = current._id;
            panel["pending"] = false;
            panel.graphics.beginFill(0,0.45);
            panel.graphics.drawRect(0,0,960,600);
            panel.graphics.endFill();
            panel.graphics.lineStyle(2,12226897,1);
            panel.graphics.beginFill(15849384,1);
            panel.graphics.drawRoundRect(290,180,380,228,12,12);
            panel.graphics.endFill();
            label = new TextField();
            label.defaultTextFormat = new TextFormat("Microsoft YaHei",20,5846033,true,null,null,null,null,"center");
            label.x = 310;
            label.y = 198;
            label.width = 340;
            label.height = 34;
            label.selectable = false;
            label.text = "修改昵称";
            panel.addChild(label);
            label = new TextField();
            label.defaultTextFormat = new TextFormat("Microsoft YaHei",13,6768931,false,null,null,null,null,"center");
            label.x = 310;
            label.y = 232;
            label.width = 340;
            label.height = 24;
            label.selectable = false;
            label.text = "1–12 个字符，仅修改当前存档";
            panel.addChild(label);
            field = new TextField();
            field.name = "__localNicknameInput";
            field.defaultTextFormat = new TextFormat("Microsoft YaHei",18,3679248,false,null,null,null,null,"left");
            field.type = TextFieldType.INPUT;
            field.x = 330;
            field.y = 267;
            field.width = 300;
            field.height = 32;
            field.border = true;
            field.borderColor = 10910265;
            field.background = true;
            field.backgroundColor = 16775400;
            field.maxChars = 128;
            field.multiline = false;
            field.text = Unify.userName;
            panel.addChild(field);
            label = new TextField();
            label.name = "__localNicknameStatus";
            label.defaultTextFormat = new TextFormat("Microsoft YaHei",12,10693922,false,null,null,null,null,"center");
            label.x = 305;
            label.y = 305;
            label.width = 350;
            label.height = 28;
            label.selectable = false;
            panel.addChild(label);
            for each(row in [{
               "name":"__localNicknameSave",
               "text":"保存",
               "x":355
            },{
               "name":"__localNicknameCancel",
               "text":"取消",
               "x":505
            }])
            {
               button = new MovieClip();
               button.name = row.name;
               button.x = row.x;
               button.y = 352;
               button.graphics.beginFill(9134379,1);
               button.graphics.drawRoundRect(0,0,100,34,6,6);
               button.graphics.endFill();
               button.mouseChildren = false;
               button.buttonMode = true;
               label = new TextField();
               label.defaultTextFormat = new TextFormat("Microsoft YaHei",16,16773322,false,null,null,null,null,"center");
               label.y = 4;
               label.width = 100;
               label.height = 30;
               label.selectable = false;
               label.text = row.text;
               button.addChild(label);
               button.addEventListener("click",onOver,false,0,true);
               panel.addChild(button);
            }
            this.parent.addChild(panel);
            if(stage)
            {
               stage.focus = field;
               field.setSelection(0,field.text.length);
            }
            return;
         }
         if(!panel || panel["owner"] !== this)
         {
            return;
         }
         if(action == "__localNicknameCancel")
         {
            if(panel["pending"])
            {
               panel.visible = false;
            }
            else
            {
               panel.parent.removeChild(panel);
            }
            return;
         }
         if(action != "__localNicknameSave" || panel["pending"])
         {
            return;
         }
         label = panel.getChildByName("__localNicknameStatus") as TextField;
         field = panel.getChildByName("__localNicknameInput") as TextField;
         if(!current || current.index != int(panel["recordIndex"]) || current._id != String(panel["recordId"]))
         {
            label.text = "存档已切换，请关闭后重试";
            return;
         }
         if(/\x00|[\x01-\x1F\x7F-\x9F]/.test(field.text))
         {
            label.text = "昵称不能包含控制字符";
            return;
         }
         var nickname:String = field.text.replace(/^\s+|\s+$/g,"");
         if(nickname.length < 1 || nickname.length > 12)
         {
            label.text = "昵称请输入 1–12 个字符";
            return;
         }
         field.text = nickname;
         field.type = TextFieldType.DYNAMIC;
         panel["pending"] = true;
         panel["submitted"] = nickname;
         button = panel.getChildByName("__localNicknameCancel") as MovieClip;
         TextField(button.getChildAt(0)).text = "关闭";
         label.text = "正在保存…";
         var request:RequestVO = new RequestVO("scene.recordHandler.renameLocalRecord",{
            "name":nickname,
            "index":int(panel["recordIndex"]),
            "recordId":String(panel["recordId"])
         },null,updateEquipment);
         request.isErrorBack = false;
         Unify.sendNotification("cmdRequestServer",request);
      }
      
      protected function removeRole() : void
      {
         if(roleDisplay)
         {
            if(roleDisplay.gameObject && this.contains(roleDisplay.gameObject))
            {
               this.removeChild(roleDisplay.gameObject);
            }
            roleDisplay.Destroy();
            roleDisplay = null;
         }
      }
      
      protected function createRole() : void
      {
         removeRole();
         roleDisplay = new ManDisplay(userVo.charId,userVo,270,roleLevel ? 290 : 280);
         setNoMouseEvent(roleDisplay.gameObject);
         this.addChild(roleDisplay.gameObject);
      }
      
      protected function updateProp() : void
      {
         var _loc6_:int = 0;
         var _loc1_:PropBody = null;
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc5_:Boolean = false;
         var _loc2_:Equipment = userVo.equipments;
         bindEquipmentSlots();
         removePropBodyAll(propMessage);
         removeFashionBtn();
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc6_];
            _loc1_.icon.visible = true;
            _loc4_ = 0;
            while(_loc4_ < _loc2_.itemVos.length)
            {
               _loc3_ = _loc2_.itemVos[_loc4_];
               _loc5_ = true;
               if(_loc1_.data == _loc3_.part && _loc5_)
               {
                  _loc1_.addPropByItemVo(_loc3_);
                  _loc1_.icon.visible = false;
                  this.addFashionBtn(_loc1_);
               }
               _loc4_++;
            }
            _loc6_++;
         }
         addPropBodyEvent(propMessage);

      }

      protected function createProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         propMessage = createPropBodyMessage(129,roleLevel ? 155 : 165,onePageNum,3,156,roleLevel ? 16 : 11);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            if(_loc2_ == 2 || _loc2_ == 5)
            {
               _loc1_.x = 280;
            }
            switch(_loc2_)
            {
               case 0:
                  _loc1_.data = "wing";
                  _loc1_.addEquipName("翅膀");
                  break;
               case 1:
                  _loc1_.data = "weapon";
                  _loc1_.addEquipName("武器");
                  break;
               case 2:
                  _loc1_.data = "helmet";
                  _loc1_.addEquipName("头盔");
                  break;
               case 3:
                  _loc1_.data = "amulet";
                  _loc1_.addEquipName("法宝");
                  break;
               case 4:
                  _loc1_.data = "armor";
                  _loc1_.addEquipName("防具");
                  break;
               case 5:
                  _loc1_.data = "ornament";
                  _loc1_.addEquipName("饰品");
                  break;
               case 6:
                  _loc1_.data = "fashionWeapon";
                  _loc1_.addEquipName("幻兵");
                  setPropBodyPos(_loc1_,1);
                  break;
               case 7:
                  _loc1_.data = "fashionHelmet";
                  _loc1_.addEquipName("幻饰");
                  setPropBodyPos(_loc1_,2);
                  break;
               case 8:
                  _loc1_.data = "fashionArmor";
                  _loc1_.addEquipName("幻衣");
                  setPropBodyPos(_loc1_,4);
                  break;
               case 9:
                  _loc1_.data = "fairy";
                  _loc1_.addEquipName("幻兽");
                  setPropBodyPos(_loc1_,5);
                  break;
               case 10:
                  _loc1_.data = "title";
                  _loc1_.isCenter = false;
                  _loc1_.getPropBg().visible = false;
                  _loc1_.addEquipName("");
                  _loc1_.x = 65;
                  _loc1_.y = -45;
            }
            _loc2_++;
         }
      }
      
      protected function setPropBodyPos(param1:PropBody, param2:int) : void
      {
         param1.x = propMessage.propBodys[param2].x;
         param1.y = propMessage.propBodys[param2].y;
      }
      
      public function setUid(param1:Number) : void
      {
         if(itemUid)
         {
            itemUid.setUid(param1);
         }
      }
      
      private function switchEquip(event:MouseEvent) : void
      {
         var gear:Equipment = userVo.equipments;
         gear.showNewEquip = showSpirit ? 0 : 1;
         updateProp();
         var request:RequestVO = new RequestVO("scene.characterHandler.setShowNewEquip",{
            "show":gear.showNewEquip,
            "index":ClickRoleHead.index
         });
         Unify.sendNotification("cmdRequestServer",request);
      }

      // 两页共用原版格子的点击、提示和卸下事件。更换角色时按各自的选择和槽位等级刷新。
      private function bindEquipmentSlots() : void
      {
         if(!roleLevel) return;
         var toggle:MovieClip = mainPanel["btnChangeEquip"];
         toggle.visible = currentBag == 0 && toggle.buttonMode;
         var gear:Equipment = userVo.equipments;
         showSpirit = toggle.buttonMode && gear.showNewEquip == 1;
         toggle.gotoAndStop(showSpirit ? 4 : 1);
         var slots:Array = [1,2,4,5];
         var parts:Array = ["weapon","helmet","armor","ornament"];
         for(var i:int = 0; i < slots.length; ++i)
         {
            var slot:PropBody = propMessage.propBodys[slots[i]];
            var key:String = parts[i] + (showSpirit ? "_1" : "");
            slot.data = key;
            if(i == 3) TextField(slot.icon).text = showSpirit ? "宝饰" : "饰品";
            var level:int = gear.strengthPart[key] ? int(gear.strengthPart[key].lv) : 0;
            var label:TextField = spiritLevels[i];
            label.text = showSpirit && level > 0 ? "+" + level : "";
            label.visible = currentBag != 3;
         }
      }

      public function checkFashion(param1:int) : void
      {
         var _loc3_:PropBody = null;
         var _loc4_:int = 0;
         currentBag = param1;
         if(param1 == 0 || param1 == 3)
         {
            hide("btn_sz");
            hide("btn_yg");
         }
         if(param1 == 0)
         {
            _loc4_ = 1;
            while(_loc4_ < onePageNum)
            {
               _loc3_ = propMessage.propBodys[_loc4_];
               _loc3_.visible = false;
               if(_loc4_ < 6)
               {
                  _loc3_.visible = true;
               }
               _loc4_++;
            }
            show("btn_yg");
         }
         else if(param1 == 3)
         {
            _loc4_ = 1;
            while(_loc4_ < onePageNum)
            {
               _loc3_ = propMessage.propBodys[_loc4_];
               _loc3_.visible = false;
               if(_loc4_ >= 6)
               {
                  _loc3_.visible = true;
               }
               if(_loc4_ == 3)
               {
                  _loc3_.visible = true;
               }
               _loc4_++;
            }
            show("btn_sz");
         }
         bindEquipmentSlots();
         propMessage.propBodys[onePageNum - 1].visible = true;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = propMessage.propBodys[_loc4_];
            for each(var _loc2_:McButton in btns)
            {
               if(_loc2_.data == _loc3_)
               {
                  _loc2_.buttonmc.visible = _loc3_.visible;
                  this.checkMaxLevel(_loc2_,_loc3_);
               }
            }
            _loc4_++;
         }
      }
      
      private function checkMaxLevel(param1:McButton, param2:PropBody) : void
      {
         var _loc3_:Boolean = param2.prop.itemVo.level == CommonConfig.fashionRefineMaxLev;
         if(_loc3_)
         {
            param1.buttonmc.visible = false;
         }
      }
      
      protected function updateText() : void
      {
         var _loc1_:int = 2000 + int(String(userVo.charId).substr(3,1));
         icon.setIdAndName(_loc1_,"name");
         if(roleLevel) roleLevel.number = userVo.level;
         else tm.level.text = Unify.getLevelFormat(userVo.level);
         updateExp();
         requestFight();
         tm.hpMax.text = "" + Unify.round(userVo.allhpMax);
         tm.atk.text = "" + Unify.round(userVo.allatk);
         tm.reHP.text = "" + Unify.round(userVo.allreHP);
         tm.hit.text = "" + Unify.round(userVo.allhit);
         tm.critical.text = "" + Unify.round(userVo.allcritical);
         tm.lucky.text = "" + Unify.round(userVo.alllucky);
         tm.mpMax.text = "" + Unify.round(userVo.allmpMax);
         tm.phyDef.text = "" + Unify.round(userVo.allphyDef);
         tm.reMP.text = "" + Unify.round(userVo.allreMP);
         tm.dodge.text = "" + Unify.round(userVo.alldodge);
         tm.toughness.text = "" + Unify.round(userVo.alltoughness);
         tm.guardian.text = "" + Unify.round(userVo.allguardian);
         setUserName();
      }
      
      protected function setUserName() : void
      {
         txtName.text = Unify.userName;
      }
      
      protected function updateExp() : void
      {
         var _loc1_:ExpConfigVO = ItemVoManager.getIns().getExpConfigVO(userVo.level);
         tm.exp.text = userVo.exp + "/" + _loc1_.upgradeEXP;
         progress.value = userVo.exp / _loc1_.upgradeEXP;
         if(userVo.level == CommonConfig.levelMax)
         {
            tm.exp.text = "当前版本已满级";
            progress.value = 1;
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         clickPropBody = param1.currentTarget as PropBody;
         if(clickPropBody.prop && param1.type == "click")
         {
            if(clickPropBody.data != "title")
            {
               this.newDispatchEvent("event-click",{"itemVo":clickPropBody.prop.itemVo});
            }
         }
      }
      
      public function updateItem() : void
      {
         updateProp();
         updateText();
      }
      
      public function updateRole() : void
      {
         updateItem();
         createRole();
      }
      
      protected function requestFight() : void
      {
         FightPowerManager.getIns().getFightPower(updateFight);
      }
      
      protected function updateFight(param1:Object = null) : void
      {
         var _loc2_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc5_:String = null;
         var _loc4_:String = null;
         var _loc3_:DisplayObject = null;
         if(this.parent)
         {
            if(param1)
            {
               fightData = param1;
            }
            if(fightData && fightPower)
            {
               if(ClickRoleHead.index == 0)
               {
                  fightPower.number = fightData.p1;
                  _loc6_ = Number(fightData.p1);
                  _loc7_ = ClickRoleHead.userVo.configVo.powerCorrection;
                  _loc2_ = _loc6_ - _loc7_;
               }
               else
               {
                  fightPower.number = fightData.p2;
                  _loc6_ = Number(fightData.p2);
                  _loc7_ = ClickRoleHead.userVo.configVo.powerCorrection;
                  _loc2_ = _loc6_ - _loc7_;
               }
            }
            _loc5_ = _loc7_ == 0 ? "0" : (_loc7_ > 0 ? "+" + _loc7_ : "" + _loc7_);
            _loc4_ = Unify.tip(684,[_loc6_,_loc2_,_loc5_]);
            help.tip.addDisplayEvent("fightPower",0,_loc4_);
            help.tip.updateTip("fightPower",_loc4_);
         }
         if(qlBtns.length > 0)
         {
            Unify.hide(qlBtns);
            _loc3_ = qlBtns[ClickRoleHead.index];
            if(_loc3_)
            {
               _loc3_.visible = true;
            }
         }
      }
      
      public function updateEquipment(param1:Object) : void
      {
         if(param1 && param1.hasOwnProperty("code"))
         {
            var panel:MovieClip = this.parent ? this.parent.getChildByName("__localNicknamePanel") as MovieClip : null;
            if(!panel || panel["owner"] !== this || !panel["pending"])
            {
               return;
            }
            var label:TextField = panel.getChildByName("__localNicknameStatus") as TextField;
            var field:TextField = panel.getChildByName("__localNicknameInput") as TextField;
            panel["pending"] = false;
            field.type = TextFieldType.INPUT;
            if(Number(param1.code) != 200)
            {
               label.text = "保存失败，请检查昵称后重试";
               return;
            }
            var current:RecordUserVo = RecordUserManager.getIns().currentRecordVo;
            if(!current || !param1.hasOwnProperty("index") || !param1.hasOwnProperty("recordId") || current.index != int(panel["recordIndex"]) || current._id != String(panel["recordId"]) || Number(param1.index) != Number(panel["recordIndex"]) || String(param1.recordId) != String(panel["recordId"]))
            {
               label.text = "存档已切换，请关闭后重试";
               return;
            }
            if(!(param1.name is String) || String(param1.name) != String(panel["submitted"]))
            {
               label.text = "昵称回包不一致，请关闭后重试";
               return;
            }
            RecordUserManager.getIns().setUseName(String(param1.name));
            if(UserModelManager.getIns().getCurretPlayerInfo())
            {
               UserModelManager.getIns().getCurretPlayerInfo().name = String(param1.name);
            }
            if(current.p1)
            {
               current.p1.name = String(param1.name);
            }
            if(current.p2)
            {
               current.p2.name = String(param1.name);
            }
            setUserName();
            panel.parent.removeChild(panel);
            return;
         }
         roleDisplay.ChangeEquipment(param1);
      }
      
      protected function addFashionBtn(param1:PropBody) : void
      {
         var _loc2_:McButton = null;
         var _loc3_:MovieClip = null;
         var _loc4_:Object = param1.data;
         if(_loc4_ == "fashionWeapon" || _loc4_ == "fashionArmor" || _loc4_ == "fashionHelmet")
         {
            _loc2_ = this.createMcButton(null,null,"btn_upgrade");
            _loc3_ = _loc2_.buttonmc;
            _loc2_.newRemoveEventListener("event-down",onMoonHandler);
            _loc2_.data = param1;
            _loc2_.buttonmc.visible = param1.visible;
            _loc2_.newAddEventListener("event-up",onOpenFathion);
            _loc2_.newAddEventListener("event-over",onOpenFathion);
            this.addChild(_loc3_);
            btns.push(_loc2_);
            _loc3_.x = propMessage.x + param1.x + 36;
            _loc3_.y = propMessage.y + param1.y + 35;
            this.checkMaxLevel(_loc2_,param1);
         }
      }
      
      protected function onOpenFathion(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(param1.type == "event-up")
         {
            this.newDispatchEvent("event-up",_loc2_.data.prop.itemVo);
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "event-over")
         {
            TipsManager.getIns().showSimple(TipsManager.common("点击打开时装合成"),_loc2_.buttonmc);
         }
      }
      
      protected function removeFashionBtn() : void
      {
         for each(var _loc1_:McButton in btns)
         {
            this.removeMcBtnEvent(_loc1_);
            _loc1_.data = null;
            _loc1_.newRemoveEventListener("event-up",onOpenFathion);
            _loc1_.newRemoveEventListener("event-over",onOpenFathion);
            this.removeChild(_loc1_.buttonmc);
            _loc1_.dispose();
            _loc1_ = null;
         }
         btns.length = 0;
      }
      
      override public function dispose() : void
      {
         if(roleLevel && mainPanel) mainPanel["btnChangeEquip"].removeEventListener("click",switchEquip);
         var panel:MovieClip = this.parent ? this.parent.getChildByName("__localNicknamePanel") as MovieClip : null;
         if(panel && panel["owner"] === this)
         {
            panel.parent.removeChild(panel);
         }
         if(tm)
         {
            tm.dispose();
            tm = null;
         }
         if(displayTips)
         {
            displayTips.dispose();
            displayTips = null;
         }
         if(itemUid)
         {
            itemUid.detachUid();
            itemUid.dispose();
            itemUid = null;
         }
         removeRole();
         super.dispose();
      }
   }
}

import com.greensock.TweenLite;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.geom.Point;
import flash.geom.Rectangle;
import flash.text.TextField;
import models.GameData;
import modules.basic.BasicView;
import modules.utils.Unify;

class ItemUid extends BasicView
{
   
   private var txtUid:TextField;
   
   private var uidBg:MovieClip;
   
   private var uidIcon:MovieClip;
   
   private var uidBtn:SimpleButton;
   
   private var poss:Array = [];
   
   public function ItemUid(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.uidBg = param1["uidBg"];
      this.uidIcon = param1["uidIcon"];
      this.uidBtn = uidBg["uidBtn"];
      this.txtUid = createTextField(12,4,110,23);
      this.txtUid.text = "" + GameData.uid;
      this.uidBg.addChild(this.txtUid);
      this.uidBg.visible = false;
      poss.push(this.uidBg.x);
      this.uidBg.x -= 50;
      poss.push(this.uidBg.x);
      this.uidIcon.addEventListener("mouseOver",onMouseOver);
      this.uidBtn.addEventListener("click",onClick);
   }
   
   public function setUid(param1:Number) : void
   {
      this.txtUid.text = "" + param1;
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      Unify.copyString(this.txtUid.text);
   }
   
   private function onMouseOver(param1:MouseEvent) : void
   {
      this.uidBg.visible = true;
      TweenLite.to(this.uidBg,0.5,{
         "x":this.poss[0],
         "alpha":1,
         "onComplete":onComplete
      });
      mainPanel.stage.addEventListener("mouseMove",onMove);
      mainPanel.parent.setChildIndex(mainPanel,mainPanel.parent.numChildren - 1);
   }
   
   private function onMove(param1:MouseEvent) : void
   {
      var _loc2_:Rectangle = new Rectangle(0,0,mainPanel.width,mainPanel.height);
      if(!_loc2_.containsPoint(new Point(mainPanel.mouseX,mainPanel.mouseY)))
      {
         mainPanel.stage.removeEventListener("mouseMove",onMove);
         TweenLite.to(this.uidBg,0.2,{
            "x":this.poss[1],
            "alpha":0,
            "onComplete":onComplete
         });
      }
   }
   
   private function onComplete() : void
   {
      this.uidBg.visible = this.uidBg.alpha == 1;
   }
   
   public function detachUid() : void
   {
      if(isActivity)
      {
         mainPanel.stage.removeEventListener("mouseMove",onMove);
         this.uidIcon.removeEventListener("mouseOver",onMouseOver);
         this.uidBtn.removeEventListener("click",onClick);
         txtUid = null;
         uidBg = null;
         uidIcon = null;
         uidBtn = null;
      }
   }
}
