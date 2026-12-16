package controllers.createModule
{
   import com.bit101.components.Accordion;
   import com.bit101.components.ComboBox;
   import com.bit101.components.Component;
   import com.bit101.components.HBox;
   import com.bit101.components.HSlider;
   import com.bit101.components.InputText;
   import com.bit101.components.Label;
   import com.bit101.components.List;
   import com.bit101.components.PasswordPanel;
   import com.bit101.components.PushButton;
   import com.bit101.components.ScrollPane;
   import com.bit101.components.Text;
   import com.bit101.components.TextArea;
   import com.bit101.components.Window;
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.PetHorseManager;
   import controllers.ClickRoleHead;
   import controllers.ModuleCommand;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import models.AssetName;
   import models.GameData;
   import models.managers.CommandModelManager;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.ObjectTypeVo;
   import models.vo.pet.PetItemVo;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.abc.AttrManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropList;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.INotification;
   import platforms.PlatformModelManager;
   
   public class CreateGmCmd extends ModuleCommand
   {
      
      public static var showMVC:Boolean = false;
      
      private var node:Component;
      
      private var window:Window;
      
      private var accrdion:Accordion;
      
      private var combox:ComboBox;
      
      private var battleId:InputText;
      
      private var txtId:InputText;
      
      private var txtNum:InputText;
      
      private var txtName:InputText;
      
      private var txtGm:Text;
      
      private var array:Array;
      
      private var objTypeVo:ObjectTypeVo;
      
      private var hSlider:HSlider;
      
      private var hBox:HBox;
      
      private var scrollPane:ScrollPane;
      
      private var list:List;
      
      private var container:DisplayObjectContainer;
      
      private var outWindow:Window;
      
      private var scrollPane2:ScrollPane;
      
      private var txtGmIndex:int;
      
      private var txtParam5:InputText;
      
      private var listIndex5:int;
      
      private var combox5:ComboBox;
      
      private var txtCDKey5:InputText;
      
      private var txtParam6:InputText;
      
      private var txtCount6:InputText;
      
      private var petEntityId:String;
      
      private var combox6:ComboBox;
      
      private var combox66:ComboBox;
      
      public function CreateGmCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var names:Array;
         var btn:PushButton;
         var i:int;
         var array2:Array;
         var pb:PushButton;
         var pass:PasswordPanel;
         var notification:INotification = param1;
         "CMD_CREATE_GM";
         if(GameData.isRelease || GameData.isDevelopAPI)
         {
            if(GameData.gmLevel != 3)
            {
               return;
            }
         }
         container = getGameLayer() as DisplayObjectContainer;
         outWindow = new Window(null,100,100,"请选择");
         outWindow.hasCloseButton = true;
         outWindow.setSize(400,350);
         scrollPane2 = new ScrollPane(outWindow,0,0);
         scrollPane2.setSize(400,350);
         outWindow.addEventListener("close",onCloseOutWindow);
         window = new Window(container,155,200,"可拖动与缩小");
         window.setSize(100,260);
         window.hasMinimizeButton = true;
         names = ["充值","联盟","黑市","排名","神密商店","中秋","双十一","十殿","宝石分解","灵宠","商店","商店npc","成长之路"];
         names.push("诸星封印","九宫塔","八天登录","邮件","引导","炼丹炉","圣诞节","翅膀","天树王","清明节签到","年兽","元宵节");
         names.push("愚人节","宠物升星NPC","五一劳动节","五一签到","删除数据","月卡","排位比赛","母亲节","六一儿童节","幻兽");
         names.push("龙舟赛","时装合成","藏宝洞NPC","新手任务","云梯","星斗","五天登录","七夕跳一跳","开学礼包","教师节","仓库");
         names.push("国庆节","重阳节（登高）","每日日常任务","万圣节","双112018","许愿池","星斗NPC","迷宫","宠物爬塔","老玩家","回放");
         names.push("助威GM","采集","妖王卡","二周年庆","刑天","妖王NPC","通天河","镇妖塔","假期福利","动作","七夕签到","中元节","防沉迷");
         names.push("师徒系统","斗神NPC","感恩节","世界BOSS","都天阵法","衣柜间","pvp2","情人节戒指","情人节活动","首充","3人组队");
         names.push("造五3周年庆","挑战GM","中秋拼图","宠物擂台","回归有礼","邀请有礼","充值特惠","光环","十绝阵","福牛红包","十周年庆");
         names.push("十周年充值","十周年充值2","技能秘技","游戏45度","我要变强-装备","幻兽试炼","中秋做月饼","真灵培养","颜色调整");
         names.push("等级礼包","丹方","签到月","demo","陈营对抗","战记挑战","至尊仓库","调用AIR","挑战MG2","提示","成就","植树节");
         names.push("社交","遗迹宝藏","充值送元宝","周年庆","累充有礼","天龙八部","复制token","斗神按键","15天登陆","开葫芦","抓捕鱼怪","轮回试炼");
         names.push("送元宝2","联盟战役","宠物乱斗","小周年合集","三打白骨精","新角色投票","新成长任务","大周年合集","小充值");
         names.reverse();
         list = new List(window,0,0,names);
         list.setSize(100,240);
         list.addEventListener("select",onSelect);
         if(GameData.isDebug)
         {
         }
         window = new Window(container,0,120,"可以拖动与缩小");
         window.setSize(150,350);
         window.hasMinimizeButton = true;
         accrdion = new Accordion(window,0,0);
         accrdion.setSize(150,600);
         window = accrdion.getWindowAt(0);
         window.title = "*增加GM命令*";
         window.setSize(150,200);
         combox = new ComboBox(window,40,0,"先选择类型");
         combox.addEventListener("select",selectHandler);
         new Label(window,0,0,"类型：");
         new Label(window,0,30,"id：");
         new Label(window,0,60,"数量：");
         new Label(window,0,85,"名字：");
         new Label(window,20,130,"没有ID可不用输入");
         btn = new PushButton(window,10,110,"提交",submitHandler);
         btn.setSize(80,20);
         btn = new PushButton(window,100,110,"粘贴",pasteHandler);
         btn.setSize(40,20);
         txtId = new InputText(window,40,30);
         txtNum = new InputText(window,40,60);
         txtName = new InputText(window,40,85);
         txtName.setSize(60,20);
         btn = new PushButton(window,105,85,"查ID",checkIdByName);
         btn.setSize(40,20);
         array = ItemVoManager.getIns().getConfigVosByKey("ObjectType");
         Unify.arraySortByParam(array,"order");
         i = 0;
         while(i < array.length)
         {
            objTypeVo = array[i];
            combox.addItem(objTypeVo.describe);
            i = i + 1;
         }
         objTypeVo = null;
         combox.selectedIndex = 0;
         new PushButton(window,20,160,"斗宠擂台后台",onOpenPetWorldCup);
         new Label(window,0,180,DateModelManager.getIns().getFullDateTime(GameData.serverTime) + "刷新才更新");
         window = accrdion.getWindowAt(1);
         window.title = "*增加完整GM命令*";
         txtGm = new Text(window,0,0);
         txtGm.setSize(150,80);
         new Label(window,0,80,"GM框内是输入完整命令");
         new Label(window,0,100,"协议,参数 a.b.c,a=1:b=2");
         new PushButton(window,20,120,"提交",submitHandler2);
         new PushButton(window,20,145,"打开过去活动",onOpenOldActivity);
         new PushButton(window,20,170,"显示token",function():void
         {
            txtGm.text = GameData.token;
         });
         accrdion.addWindow("*得到实体ID*");
         window = accrdion.getWindowAt(2);
         hSlider = new HSlider(window,0,20,onScroll);
         hSlider.setSliderParams(0,1,0);
         hSlider.setSize(150,10);
         hBox = new HBox(window,0,0);
         scrollPane = new ScrollPane(window,0,30);
         scrollPane.setSize(150,120);
         array2 = new Array("装备","时装","法宝","宠物","称号","翅膀","幻售","羽毛","真灵","器灵");
         i = 0;
         while(i < array2.length)
         {
            btn = new PushButton(null,0,0,array2[i],showItem);
            btn.width = 60;
            hBox.addChild(btn);
            i = i + 1;
         }
         btn = new PushButton(window,10,160,"身上装备",showBodyItem);
         btn.width = 100;
         accrdion.addWindow("*通关GM/删除GM*");
         window = accrdion.getWindowAt(3);
         new Label(window,0,5,"关卡ID");
         battleId = new InputText(window,50,5);
         pb = new PushButton(window,10,28,"提交",submitHandler3);
         pb.width = 60;
         pb = new PushButton(window,80,28,"主",submitHandler31);
         pb.width = 20;
         pb = new PushButton(window,100,28,"精",submitHandler41);
         pb.width = 20;
         pb = new PushButton(window,120,28,"噩",submitHandler42);
         pb.width = 20;
         new RemoveItem(window);
         new PushButton(window,5,120,"一键填满道具消耗品背包",submitHandler4).setSize(140,20);
         new PushButton(window,5,144,"清缓存刷新",function():void
         {
            Unify.callJs("location.reload",true);
         }).setSize(140,20);
         this.createWindow5();
         this.createWindow6();
         if(GameData.isRelease)
         {
            pass = new PasswordPanel(container,0,0,600,600);
            pass.password = "woaiwojia";
         }
      }
      
      private function onOpenPetWorldCup(param1:MouseEvent) : void
      {
         new PetWorldCup(container);
      }
      
      private function onOpenOldActivity(param1:MouseEvent) : void
      {
         new OldActivity(container);
      }
      
      private function checkIdByName(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc4_:Object = null;
         if(objTypeVo == null)
         {
            CreateComponent.createAutoWarnBar("请选择类型");
            return;
         }
         var _loc5_:String;
         switch(_loc5_ = objTypeVo.subType)
         {
            case "item":
               _loc5_ = "Prop";
               break;
            case "equipment":
               _loc5_ = "Equipment";
               break;
            case "amulet":
               _loc5_ = "Magicweapon";
               break;
            case "fashion":
               _loc5_ = "Fashion";
               break;
            case "petElf":
               _loc5_ = "PetElf";
               break;
            default:
               CreateComponent.createAutoWarnBar("不支持此类型的查寻");
               return;
         }
         var _loc3_:Object = ItemVoManager.getIns().getConfigData(_loc5_);
         var _loc7_:Array = [];
         for(var _loc6_:String in _loc3_)
         {
            _loc4_ = _loc3_[_loc6_];
            if(txtName.text == _loc4_.name)
            {
               txtId.text = _loc4_.id;
               _loc2_ = true;
               break;
            }
            if(String(_loc4_.name).indexOf(txtName.text) >= 0)
            {
               _loc7_.push(_loc4_);
            }
         }
         if(_loc7_.length > 0)
         {
            openWindow(_loc7_,"null");
            return;
         }
         if(!_loc2_)
         {
            CreateComponent.createAutoWarnBar("没找到相关数据");
         }
      }
      
      private function showBodyItem(param1:MouseEvent) : void
      {
         var _loc8_:int = 0;
         var _loc5_:String = null;
         var _loc7_:InputText = null;
         var _loc6_:UserVO = ClickRoleHead.userVo;
         var _loc2_:Equipment = _loc6_.equipments;
         var _loc3_:String = "";
         if(_loc2_.armor)
         {
            _loc3_ += "防具：" + _loc2_.armor.entityId;
         }
         if(_loc2_.weapon)
         {
            _loc3_ += ",武器：" + _loc2_.weapon.entityId;
         }
         if(_loc2_.helmet)
         {
            _loc3_ += ",头盔：" + _loc2_.helmet.entityId;
         }
         scrollPane.content.removeChildren();
         var _loc4_:Array = _loc3_.split(",");
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc8_];
            _loc7_ = new InputText(scrollPane,0,_loc8_ * 20,_loc5_);
            _loc7_.setSize(150,20);
            _loc8_++;
         }
         scrollPane.draw();
      }
      
      private function showItem(param1:MouseEvent) : void
      {
         var _loc3_:IIterator = null;
         var _loc2_:Object = null;
         var _loc7_:ItemVo = null;
         var _loc6_:String = null;
         var _loc8_:InputText = null;
         var _loc4_:PushButton = param1.currentTarget as PushButton;
         var _loc5_:BagModelManager = BagModelManager.getIns();
         switch(_loc4_.label)
         {
            case "装备":
               _loc5_.type = "equipment";
               _loc3_ = _loc5_.iterator;
               break;
            case "时装":
               _loc5_.type = "fashion";
               _loc3_ = _loc5_.iterator;
               break;
            case "法宝":
               _loc5_.type = "amulet";
               _loc3_ = _loc5_.iterator;
               break;
            case "宠物":
               _loc5_.type = "amulet";
               _loc3_ = PetHorseManager.getIns().iterator;
               break;
            case "称号":
               _loc5_.type = "title";
               _loc3_ = _loc5_.iterator;
               break;
            case "翅膀":
               _loc5_.type = "wing";
               _loc3_ = _loc5_.iterator;
               break;
            case "幻售":
               _loc5_.type = "fairy";
               _loc3_ = _loc5_.iterator;
               break;
            case "羽毛":
               _loc5_.type = "feather";
               _loc3_ = _loc5_.iterator;
               break;
            case "真灵":
               _loc5_.type = "petElf";
               _loc3_ = _loc5_.iterator;
               break;
            case "器灵":
               _loc5_.type = "weaponSpirit";
               _loc3_ = _loc5_.iterator;
         }
         scrollPane.content.removeChildren();
         var _loc9_:int = 0;
         _loc3_.reset();
         while(_loc3_.hasNext())
         {
            _loc2_ = _loc3_.next();
            _loc7_ = _loc2_ as ItemVo;
            if(_loc7_ == null)
            {
               _loc7_ = _loc2_.petItemVo;
            }
            _loc6_ = ItemVoManager.getIns().getPropName(_loc7_.id);
            _loc8_ = new InputText(scrollPane,0,_loc9_++ * 20,_loc6_ + "：" + _loc7_.entityId);
            _loc8_.setSize(150,20);
         }
         scrollPane.draw();
      }
      
      private function onScroll(param1:Event) : void
      {
         node = param1.currentTarget as Component;
         hBox.x = HSlider(node).value * (node.width - hBox.width);
      }
      
      private function selectHandler(param1:Event) : void
      {
         objTypeVo = array[combox.selectedIndex];
      }
      
      private function submitHandler(param1:MouseEvent) : void
      {
         if(objTypeVo == null)
         {
            CreateComponent.createAutoWarnBar("请选择类型");
            return;
         }
         var _loc5_:String = objTypeVo.type;
         var _loc3_:String = objTypeVo.subType;
         if(_loc5_ == _loc3_)
         {
            _loc3_ = txtId.text;
            if(_loc3_ == "")
            {
               CreateComponent.createAutoWarnBar("请输入ID");
               return;
            }
         }
         var _loc2_:Number = Number(txtNum.text);
         var _loc4_:Array = txtNum.text.split(",");
         if(_loc2_ == 0)
         {
            CreateComponent.createAutoWarnBar("请输入数量");
            return;
         }
         if(_loc4_.length == 1)
         {
            this.sendAddProp({
               "type":_loc5_,
               "subType":_loc3_,
               "count":_loc2_
            });
         }
         else
         {
            this.sendRemoveProp({
               "type":_loc5_,
               "subType":_loc3_,
               "count":_loc4_[1]
            });
         }
      }
      
      private function sendAddProp(param1:Object) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.gmHandler.give",param1,backFunction);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function sendRemoveProp(param1:Object) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.gmHandler.drop",param1,removeCb);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function removeCb(param1:Object) : void
      {
         CreateComponent.createAutoWarnBar("删除成功");
      }
      
      private function pasteHandler(param1:MouseEvent) : void
      {
         txtId.text = TipsManager.PROP_ID;
         txtNum.text = "99";
         PropList.dispose();
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc4_:UserVO = null;
         var _loc3_:String = null;
         CreateComponent.createAutoWarnBar("增加成功");
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         if(param1.user)
         {
            _loc2_ = param1.user;
            _loc4_ = UserModelManager.getIns().BuildUserVoByObject(_loc2_,1,_loc2_.uid,"role",1,_loc2_.name);
            _loc3_ = "charId=" + _loc4_.charId + ",";
            _loc3_ += "hpMax=" + Unify.round(_loc4_.allhpMax);
            _loc3_ += ",atk=" + Unify.round(_loc4_.allatk);
            _loc3_ += ",reHP=" + Unify.round(_loc4_.allreHP);
            _loc3_ += ",hit=" + Unify.round(_loc4_.allhit);
            _loc3_ += ",critical=" + Unify.round(_loc4_.allcritical);
            _loc3_ += ",lucky=" + Unify.round(_loc4_.alllucky);
            _loc3_ += ",mpMax=" + Unify.round(_loc4_.allmpMax);
            _loc3_ += ",phyDef=" + Unify.round(_loc4_.allphyDef);
            _loc3_ += ",reMP=" + Unify.round(_loc4_.allreMP);
            _loc3_ += ",dodge=" + Unify.round(_loc4_.alldodge);
            _loc3_ += ",toughness=" + Unify.round(_loc4_.alltoughness);
            _loc3_ += ",guardian=" + Unify.round(_loc4_.allguardian);
            Unify.log(_loc3_);
         }
      }
      
      private function submitHandler2(param1:MouseEvent) : void
      {
         txtGmIndex = 0;
         this.sendGmMessageArray();
      }
      
      private function sendGmMessageArray() : void
      {
         var _loc1_:Array = txtGm.text.split("\r");
         if(txtGmIndex < _loc1_.length)
         {
            this.sendGmMessage(_loc1_[txtGmIndex++]);
            setTimeout(sendGmMessageArray,1000);
         }
      }
      
      private function sendGmMessage(param1:String) : void
      {
         var _loc3_:String = null;
         var _loc7_:Array = null;
         var _loc9_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:RequestVO = null;
         var _loc6_:Array = param1.split(",");
         var _loc5_:Object = {};
         var _loc8_:String = _loc6_[0];
         try
         {
            _loc3_ = "{" + param1.split(",{")[1];
            JSON.parse(_loc3_);
            sendGmMessageByJson(_loc8_,_loc3_);
         }
         catch(e:*)
         {
            _loc7_ = String(_loc6_[1]).split(":");
            _loc9_ = 0;
            while(_loc9_ < _loc7_.length)
            {
               _loc4_ = String(_loc7_[_loc9_]).split("=");
               if(_loc4_[0] == "array")
               {
                  _loc5_[_loc4_[0]] = String(_loc4_[1]).split(";");
               }
               else if(int(_loc4_[1]) > 0)
               {
                  _loc5_[_loc4_[0]] = int(_loc4_[1]);
               }
               else
               {
                  _loc5_[_loc4_[0]] = _loc4_[1];
               }
               _loc9_++;
            }
            _loc2_ = new RequestVO(_loc8_,_loc5_,backFunction);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      private function sendGmMessageByJson(param1:String, param2:String) : void
      {
         var _loc4_:Object = null;
         var _loc3_:RequestVO = null;
         try
         {
            _loc4_ = JSON.parse(param2);
            _loc3_ = new RequestVO(param1,_loc4_,backFunction);
            facade.sendNotification("cmdRequestServer",_loc3_);
         }
         catch(e:*)
         {
            Unify.alert(0,"格式不对");
         }
      }
      
      private function submitHandler3(param1:MouseEvent) : void
      {
         this.passLevelGm(battleId.text);
      }
      
      private function passLevelGm(param1:String) : void
      {
         var mid:String = param1;
         var backFunction:* = function(param1:Object):void
         {
            var _loc3_:Number = param1.rnd ^ myRnd;
            var _loc2_:RequestVO = new RequestVO("scene.copyHandler.finishSingleCopy",{
               "win":1,
               "rnd":_loc3_,
               "star":3
            },backFun);
            facade.sendNotification("cmdRequestServer",_loc2_);
         };
         var backFun:* = function(param1:Object):void
         {
            trace(param1);
            ItemVoManager.getIns().getLevelRecordById(param1.dungeon.id).Pass();
            CreateComponent.createAutoWarnBar("完成关卡");
         };
         var myRnd:Number = Math.floor(Math.random() * 10000);
         var rVo:RequestVO = new RequestVO("scene.copyHandler.createSinglePlayerCopy",{
            "mid":mid,
            "rnd":myRnd
         },backFunction);
         facade.sendNotification("cmdRequestServer",rVo);
      }
      
      private function submitHandler31(param1:MouseEvent) : void
      {
         this.finishlevel(1,1,100);
      }
      
      private function submitHandler41(param1:MouseEvent) : void
      {
         this.finishlevel(30010,10,30990);
      }
      
      private function submitHandler42(param1:MouseEvent) : void
      {
         this.finishlevel(40010,10,40990);
      }
      
      private function finishlevel(param1:int, param2:int, param3:int = 40) : void
      {
         var mid:int = param1;
         var ratio:int = param2;
         var max:int = param3;
         var backFunction:* = function(param1:Object):void
         {
            var _loc3_:Number = param1.rnd ^ myRnd;
            var _loc2_:RequestVO = new RequestVO("scene.copyHandler.finishSingleCopy",{
               "win":1,
               "rnd":_loc3_,
               "star":3
            },backFun);
            facade.sendNotification("cmdRequestServer",_loc2_);
         };
         var backFun:* = function(param1:Object):void
         {
            ItemVoManager.getIns().getLevelRecordById(param1.dungeon.id).Pass();
            var _loc2_:int = mid + 1 * ratio;
            if(!ItemVoManager.getIns().getLevelConfigVo(_loc2_))
            {
               Unify.alert(0,"关卡" + mid + "未配置");
               return;
            }
            if(mid < max)
            {
               self.finishlevel(_loc2_,ratio,max);
               Unify.alert(0,"通关" + mid);
            }
            else
            {
               Unify.alert(0,"完成通关->" + max);
            }
         };
         var self:* = this;
         var myRnd:Number = Math.floor(Math.random() * 10000);
         var rVo:RequestVO = new RequestVO("scene.copyHandler.createSinglePlayerCopy",{
            "mid":mid,
            "rnd":myRnd
         },backFunction);
         facade.sendNotification("cmdRequestServer",rVo);
      }
      
      private function submitHandler4(param1:MouseEvent) : void
      {
         var data:Array;
         var i:int;
         var e:MouseEvent = param1;
         var loopItemUse:* = function():void
         {
            var _loc1_:Object = null;
            if(BagModelManager.getIns().getIsItemUseBgFull() == false)
            {
               _loc1_ = data[i++];
               sendAddProp({
                  "type":"item",
                  "subType":_loc1_.id,
                  "count":1
               });
               setTimeout(loopItemUse,100);
            }
            else
            {
               i = 0;
               loopItem();
            }
         };
         var loopItem:* = function():void
         {
            var _loc1_:Object = null;
            if(BagModelManager.getIns().getIsItemCommonBgFull() == false)
            {
               _loc1_ = data[i++];
               sendAddProp({
                  "type":"item",
                  "subType":_loc1_.id,
                  "count":1
               });
               setTimeout(loopItem,100);
            }
         };
         Unify.showTime(0);
         data = ItemVoManager.getIns().getConfigVosByKey("Prop");
         i = 0;
         loopItemUse();
         Unify.showTime(1,"增满背包");
      }
      
      private function createWindow5() : void
      {
         accrdion.addWindow("*常用GM命令*");
         window = accrdion.getWindowAt(4);
         var _loc1_:Array = ["联盟每日重置","每日重置","修改服务器时间","修复pvp积分","通关副本","宠物竞技场指定","进入指定副本","打开活动","一键变强","取消联盟CD","发送邮件","查看数据","删除任务类型","F12显示MVC","facade"];
         combox5 = new ComboBox(window,0,0,"先选择GM命令");
         combox5.addEventListener("select",selectHandler5);
         combox5.setSize(140,18);
         for each(var _loc2_:String in _loc1_)
         {
            combox5.addItem(_loc2_);
         }
         txtParam5 = new InputText(window,0,25);
         txtParam5.setSize(140,18);
         new PushButton(window,20,50,"提交",submitHandler5);
         new Label(window,0,80,"---查看CDKEY是否使用---");
         new Label(window,0,100,"输入活动id与cdkey逗号隔开");
         txtCDKey5 = new InputText(window,0,120);
         txtCDKey5.setSize(145,18);
         new PushButton(window,20,140,"提交CDKEY",submitHandler55);
         new PushButton(window,20,170,"打开修改配置",openConfig);
      }
      
      private function selectHandler5(param1:Event) : void
      {
         listIndex5 = combox5.selectedIndex;
         txtParam5.text = "";
         switch(listIndex5)
         {
            case 0:
               txtParam5.text = "1";
               break;
            case 1:
               txtParam5.text = "1";
               break;
            case 2:
               txtParam5.text = DateModelManager.getIns().getFullDatetimeOther(GameData.serverTime).replace(/:/g,".");
               break;
            case 3:
               txtParam5.text = "1000";
               break;
            case 4:
               txtParam5.text = "输入副本id以;隔开";
               break;
            case 5:
               txtParam5.text = "输入rid(3389_r3)";
               break;
            case 6:
               txtParam5.text = "输入副本id";
               break;
            case 7:
               txtParam5.text = "输入名称(moLong/shop,3/wing)";
               break;
            case 8:
               txtParam5.text = "一分种后再登陆";
               break;
            case 9:
               txtParam5.text = "点就是了";
               break;
            case 10:
               txtParam5.text = "{\"mailId\":37,\"target\":\"3389;10087\",\"replace\":{\"n\":0}}";
               break;
            case 11:
               txtParam5.text = "player,spirit";
               break;
            case 12:
               txtParam5.text = "88";
               break;
            case 13:
               txtParam5.text = "直接点提交就可以";
               break;
            case 14:
               txtParam5.text = "";
         }
      }
      
      private function submitHandler5(param1:MouseEvent) : void
      {
         var _loc4_:RequestProxy = null;
         var _loc3_:Array = null;
         var _loc5_:Object = null;
         var _loc6_:String = this.txtParam5.text;
         var _loc7_:Array = ["scene.gmHandler.leagueEveryDayReset,day="];
         _loc7_.push("scene.gmHandler.everyDayReset,day=");
         _loc7_.push("scene.gmHandler.fakeRecordNow,day=");
         _loc7_.push("scene.gmHandler.addPVPScore,score=");
         _loc7_.push("此处留空");
         _loc7_.push("留空");
         _loc7_.push("留空");
         _loc7_.push("留空");
         _loc7_.push("scene.gmHandler.oneKeyNewbility");
         _loc7_.push("scene.gmHandler.cancelLeagueCD");
         _loc7_.push("scene.gmHandler.sendSystemMail");
         _loc7_.push("留空");
         _loc7_.push("scene.gmHandler.removeQuest,taskClass=");
         _loc7_.push("留空");
         _loc7_.push("留空");
         var _loc2_:String = _loc7_[listIndex5];
         switch(listIndex5)
         {
            case 0:
            case 1:
            case 2:
            case 3:
               this.sendGmMessage(_loc2_ + _loc6_);
               if(listIndex5 == 2)
               {
                  DateModelManager.getIns().requestTime();
               }
               break;
            case 4:
               this.startPassLevel();
               break;
            case 5:
               this.startArenaPet();
               break;
            case 6:
               CommandModelManager.goToBattle(int(_loc6_),UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
               break;
            case 7:
               _loc4_ = new RequestProxy();
               _loc3_ = _loc6_.split(",");
               if(_loc3_.length == 2)
               {
                  _loc4_.openModule(_loc3_[0],_loc3_[1]);
               }
               else if(AssetName[_loc6_])
               {
                  _loc4_.openModule(_loc6_);
               }
               else
               {
                  _loc4_.openModule("activityAlone",_loc6_);
               }
               break;
            case 8:
               this.sendGmMessage(_loc2_);
               Unify.refreshGame();
               break;
            case 9:
               this.sendGmMessage(_loc2_);
               break;
            case 10:
               this.sendGmMessageByJson(_loc2_,_loc6_);
               break;
            case 11:
               this.showAttrible(_loc6_);
               break;
            case 12:
               this.sendGmMessage(_loc2_ + _loc6_);
               break;
            case 13:
               CreateGmCmd.showMVC = true;
               break;
            case 14:
               _loc5_ = JSON.parse(_loc6_);
               facade.sendNotification(_loc5_.notice,_loc5_.body,_loc5_.type);
         }
      }
      
      private function showAttrible(param1:String) : void
      {
         var _loc3_:Object = null;
         var _loc2_:Object = null;
         var _loc4_:Array = param1.split(",");
         var _loc5_:String = _loc4_[0];
         param1 = _loc4_[1];
         if(_loc5_ == "player")
         {
            _loc3_ = Unify.player.cloneToObject();
            _loc2_ = _loc3_[param1];
            param1 = _loc3_[param1];
            Unify.log(_loc3_,_loc2_);
         }
         else if(_loc5_ == "EveryDaySetting")
         {
            param1 = EveryDaySetting.getIns()[param1];
         }
         Unify.alert(0,param1);
         TipsManager.PROP_ID = param1;
      }
      
      private function startPassLevel() : void
      {
         var send:* = function():void
         {
            if(index < ids.length)
            {
               setTimeout(send,1000);
               passLevelGm(ids[index++]);
            }
            else
            {
               CreateComponent.createAutoWarnBar("通关所有关卡");
            }
         };
         var ids:Array = txtParam5.text.split(";");
         var index:int = 0;
         send();
      }
      
      private function startArenaPet() : void
      {
         var rVo:RequestVO;
         var fightData:Object;
         var backFunction:* = function(param1:Object):void
         {
            fightData = param1.data;
            var _loc2_:RequestVO = new RequestVO(url2,{},backFun);
            facade.sendNotification("cmdRequestServer",_loc2_);
         };
         var backFun:* = function(param1:Object):void
         {
            var _loc2_:int = 50030;
            CommandModelManager.goToBattle(_loc2_,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,fightData);
         };
         var targetId:String = txtParam5.text;
         var url:String = "scene.petArenaHandler.getArenaUserData";
         var url2:String = "scene.petArenaHandler.beginArenaBattle";
         if(targetId.split(";").length == 2)
         {
            url = "scene.arenaHandler.getArenaUserData";
            url2 = "scene.arenaHandler.beginArenaBattle";
         }
         rVo = new RequestVO(url,{"targetId":targetId},backFunction);
         facade.sendNotification("cmdRequestServer",rVo);
      }
      
      private function submitHandler55(param1:Event) : void
      {
         var e:Event = param1;
         var backCdkey:* = function(param1:Object):void
         {
            var _loc2_:String = param1.isUsed ? "使用过了" : "未使用过";
            CreateComponent.createAutoWarnBar("此CDKEY" + _loc2_);
         };
         var arr:Array = txtCDKey5.text.split(",");
         var route:String = "scene.activityHandler.checkCDKeyIsUsed";
         var param:Object = {
            "activeId":arr[0],
            "cdkey":arr[1]
         };
         var rVo:RequestVO = new RequestVO(route,param,backCdkey);
         facade.sendNotification("cmdRequestServer",rVo);
      }
      
      private function createWindow6() : void
      {
         accrdion.addWindow("*宠物加经验命令*");
         window = accrdion.getWindowAt(5);
         new PushButton(window,0,0,"成生宠物数据",createPet);
      }
      
      private function createPet(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         var _loc7_:PetItemVo = null;
         var _loc5_:String = null;
         var _loc4_:Array = [];
         var _loc3_:IIterator = PetHorseManager.getIns().iterator;
         _loc3_.reset();
         while(_loc3_.hasNext())
         {
            _loc2_ = _loc3_.next();
            _loc7_ = _loc2_ as PetItemVo;
            if(_loc7_ == null)
            {
               _loc7_ = _loc2_.petItemVo;
            }
            _loc5_ = _loc7_.petName;
            _loc4_.push(_loc5_ + "_" + _loc7_.entityId);
         }
         combox6 = new ComboBox(window,0,20,"请选择宠物");
         combox6.addEventListener("select",selectHandler6);
         combox6.setSize(140,18);
         for each(var _loc6_:String in _loc4_)
         {
            combox6.addItem(_loc6_);
         }
         combox66 = new ComboBox(window,0,40,"请选择宠物的属性");
         combox66.addEventListener("select",selectHandler66);
         combox66.setSize(140,18);
         _loc3_ = AttrManager.iterator;
         _loc3_.reset();
         while(_loc3_.hasNext())
         {
            combox66.addItem(_loc3_.next());
         }
         new Label(window,0,60,"属性名称：");
         txtParam6 = new InputText(window,60,60,"petEXP");
         new Label(window,0,80,"属性值：");
         txtCount6 = new InputText(window,60,80,"99");
         new PushButton(window,20,100,"提交",submitHandler6);
         new TextArea(window,0,120,"宠物的经验是真实加入，其它属性都是暂时增加的，重新读档后数据将还原。如果想要真实加入需要修改Common表中的recomputePetAttr");
      }
      
      protected function selectHandler6(param1:Event) : void
      {
         var _loc2_:int = combox6.selectedIndex;
         petEntityId = String(combox6.items[_loc2_]).split("_")[1];
      }
      
      protected function selectHandler66(param1:Event) : void
      {
         var _loc2_:int = combox66.selectedIndex;
         txtParam6.text = combox66.items[_loc2_];
      }
      
      protected function submitHandler6(param1:Event) : void
      {
         var _loc4_:String = "scene.gmHandler.give";
         var _loc3_:Object = {
            "type":"petAttr",
            "subType":txtParam6.text,
            "entityId":petEntityId,
            "count":txtCount6.text
         };
         var _loc2_:RequestVO = new RequestVO(_loc4_,_loc3_,callBack6);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      protected function callBack6(param1:Object) : void
      {
         var _loc3_:Object = param1.give[0];
         var _loc2_:PetItemVo = PetHorseManager.getIns().getPetItemVoByEntityId(_loc3_.entityId);
         _loc2_[_loc3_.subType] += _loc3_.count;
      }
      
      private function onSelect(param1:Event) : void
      {
         var _loc3_:Object = null;
         var _loc2_:int = list.items.length - (list.selectedIndex + 1);
         switch(_loc2_)
         {
            case 0:
               facade.sendNotification("CMD_CREATE_MODULE","alone","recharge");
               break;
            case 1:
               facade.sendNotification("CMD_CREATE_MODULE",null,"union");
               break;
            case 2:
               facade.sendNotification("CMD_CREATE_MODULE",{"npcId":2508},"npcTalk");
               break;
            case 3:
               facade.sendNotification("CMD_CREATE_MODULE",null,"jobRank");
               break;
            case 4:
               facade.sendNotification("CMD_CREATE_MODULE",{"type":100},"shop");
               break;
            case 5:
               facade.sendNotification("CMD_CREATE_MODULE",null,"midAutumn");
               break;
            case 6:
               facade.sendNotification("CMD_CREATE_MODULE",null,"double11");
               break;
            case 7:
               facade.sendNotification("CMD_CREATE_MODULE",null,"tenYama");
               break;
            case 8:
               facade.sendNotification("CMD_CREATE_MODULE",{"type":"-1"},"gemResolve");
               break;
            case 9:
               facade.sendNotification("CMD_CREATE_MODULE",null,"petHorse");
               break;
            case 10:
               facade.sendNotification("CMD_CREATE_MODULE",{"type":0},"shop");
               break;
            case 11:
               facade.sendNotification("CMD_CREATE_MODULE",{"npcId":2504},"npcTalk");
               break;
            case 12:
               facade.sendNotification("CMD_CREATE_MODULE",0,"growth");
               break;
            case 13:
               facade.sendNotification("CMD_CREATE_MODULE",null,"starSeal");
               break;
            case 14:
               facade.sendNotification("CMD_CREATE_MODULE",null,"nineTower");
               break;
            case 15:
               facade.sendNotification("CMD_CREATE_MODULE","eight_day","loginReward");
               break;
            case 16:
               facade.sendNotification("CMD_CREATE_MODULE",null,"mail");
               break;
            case 17:
               facade.sendNotification("CMD_CREATE_MODULE",null,"guide");
               break;
            case 18:
               facade.sendNotification("CMD_CREATE_MODULE",null,"stove");
               break;
            case 19:
               facade.sendNotification("CMD_CREATE_MODULE","christmas","activityAlone");
               break;
            case 20:
               facade.sendNotification("CMD_CREATE_MODULE",null,"wing");
               break;
            case 21:
               facade.sendNotification("CMD_CREATE_MODULE",null,"treeKing");
               break;
            case 22:
               facade.sendNotification("CMD_CREATE_MODULE","qingMingDay","signinReward");
               break;
            case 23:
               facade.sendNotification("CMD_CREATE_MODULE","nianShou","activityAlone");
               break;
            case 24:
               facade.sendNotification("CMD_CREATE_MODULE",null,"yuanXiao");
               break;
            case 25:
               facade.sendNotification("CMD_CREATE_MODULE",null,"aprilfool");
               break;
            case 26:
               facade.sendNotification("CMD_CREATE_MODULE",{"npcId":2512},"npcTalk");
               break;
            case 27:
               facade.sendNotification("CMD_CREATE_MODULE",null,"mayDay");
               break;
            case 28:
               facade.sendNotification("CMD_CREATE_MODULE","mayDaySign","signinReward");
               break;
            case 29:
               facade.sendNotification("cmdRemoveData");
               break;
            case 30:
               facade.sendNotification("CMD_CREATE_MODULE",null,"monthCard");
               break;
            case 31:
               facade.sendNotification("CMD_CREATE_MODULE",null,"pvpMatch");
               break;
            case 32:
               facade.sendNotification("CMD_CREATE_MODULE","montherDay","signinReward");
               break;
            case 33:
               facade.sendNotification("CMD_CREATE_MODULE","child_day","loginReward");
               break;
            case 34:
               facade.sendNotification("CMD_CREATE_MODULE",null,"fairy");
               break;
            case 35:
               facade.sendNotification("CMD_CREATE_MODULE",null,"dragonBoat");
               break;
            case 36:
               facade.sendNotification("CMD_CREATE_MODULE",null,"fashion");
               break;
            case 37:
               facade.sendNotification("CMD_CREATE_MODULE",{"npcId":2510},"npcTalk");
               break;
            case 38:
               facade.sendNotification("CMD_CREATE_MODULE",null,"newPlayerTask");
               break;
            case 39:
               facade.sendNotification("CMD_CREATE_MODULE",null,"cloudLadder");
               break;
            case 40:
               facade.sendNotification("CMD_CREATE_MODULE",null,"starMaze");
               break;
            case 41:
               facade.sendNotification("CMD_CREATE_MODULE","login_five","loginReward");
               break;
            case 42:
               facade.sendNotification("CMD_CREATE_MODULE",null,"jumpOneJump");
               break;
            case 43:
               facade.sendNotification("CMD_CREATE_MODULE","SCHOOL_OPEN_OPEN","giftBag");
               break;
            case 44:
               facade.sendNotification("CMD_CREATE_MODULE",null,"teacherDay");
               break;
            case 45:
               facade.sendNotification("CMD_CREATE_MODULE",null,"warehouse");
               break;
            case 46:
               facade.sendNotification("CMD_CREATE_MODULE",null,"nationalDay");
               break;
            case 47:
               facade.sendNotification("CMD_CREATE_MODULE",null,"gameHighJump");
               break;
            case 48:
               facade.sendNotification("CMD_CREATE_MODULE",null,"dailyTask");
               break;
            case 49:
               facade.sendNotification("CMD_CREATE_MODULE",null,"hallowmas");
               break;
            case 50:
               facade.sendNotification("CMD_CREATE_MODULE",1,"double11Dog");
               break;
            case 51:
               facade.sendNotification("CMD_CREATE_MODULE",null,"wishPool");
               break;
            case 52:
               facade.sendNotification("CMD_CREATE_MODULE",{"npcId":2514},"npcTalk");
               break;
            case 53:
               facade.sendNotification("CMD_CREATE_MODULE",null,"freeMaze");
               break;
            case 54:
               facade.sendNotification("CMD_CREATE_MODULE",null,"petTower");
               break;
            case 55:
               facade.sendNotification("CMD_CREATE_MODULE",null,"oldPlayerReturn");
               break;
            case 56:
               facade.sendNotification("CMD_CREATE_MODULE",{"npcId":2513},"npcTalk");
               break;
            case 57:
               facade.sendNotification("CMD_CREATE_MODULE",null,"cheerGm");
               break;
            case 58:
               facade.sendNotification("CMD_CREATE_MODULE",null,"collect");
               break;
            case 59:
               facade.sendNotification("CMD_CREATE_MODULE",null,"monsterCard");
               break;
            case 60:
               facade.sendNotification("CMD_CREATE_MODULE","min_year","loginReward");
               break;
            case 61:
               facade.sendNotification("CMD_CREATE_MODULE","xingTian","activityAlone");
               break;
            case 62:
               facade.sendNotification("CMD_CREATE_MODULE",{"npcId":2518},"npcTalk");
               break;
            case 63:
               facade.sendNotification("CMD_CREATE_MODULE",null,"tongtianRiver");
               break;
            case 64:
               facade.sendNotification("CMD_CREATE_MODULE",null,"demonTower");
               break;
            case 65:
               facade.sendNotification("CMD_CREATE_MODULE",null,"holidayWelfare");
               break;
            case 66:
               facade.sendNotification("CMD_SAVE_BITMAP",null,"mySelf");
               break;
            case 67:
               facade.sendNotification("CMD_CREATE_MODULE","qixiDay","signinReward");
               break;
            case 68:
               facade.sendNotification("CMD_CREATE_MODULE","zhongYuanJie","activityAlone");
               break;
            case 69:
               facade.sendNotification("CMD_CREATE_MODULE",null,"antiAddiction");
               break;
            case 70:
               facade.sendNotification("CMD_CREATE_MODULE",null,"teacherStudent");
               break;
            case 71:
               facade.sendNotification("CMD_CREATE_MODULE",{"npcId":2513},"npcTalk");
               break;
            case 72:
               facade.sendNotification("CMD_CREATE_MODULE","thank_day","loginReward");
               break;
            case 73:
               facade.sendNotification("CMD_CREATE_MODULE",null,"worldBoss");
               break;
            case 74:
               facade.sendNotification("CMD_CREATE_MODULE",null,"formations");
               break;
            case 75:
               facade.sendNotification("CMD_CREATE_MODULE",null,"wardRobe");
               break;
            case 76:
               facade.sendNotification("CMD_CREATE_MODULE",null,"pvp2Match");
               break;
            case 77:
               facade.sendNotification("CMD_CREATE_MODULE","loverDayReward","signinReward");
               break;
            case 78:
               facade.sendNotification("CMD_CREATE_MODULE",null,"loverDay");
               break;
            case 79:
               facade.sendNotification("CMD_CREATE_MODULE","first","recharge");
               break;
            case 80:
               facade.sendNotification("CMD_CREATE_MODULE",null,"teamThree");
               break;
            case 81:
               facade.sendNotification("CMD_CREATE_MODULE","zm5Year3","giftBag");
               break;
            case 82:
               facade.sendNotification("CMD_CREATE_MODULE","fightGm","activityAlone");
               break;
            case 83:
               facade.sendNotification("CMD_CREATE_MODULE",null,"midAutumnPt");
               break;
            case 84:
               facade.sendNotification("CMD_CREATE_MODULE",null,"petWorldCup");
               break;
            case 85:
               facade.sendNotification("CMD_CREATE_MODULE","oldRecord","oldRecordReturn");
               break;
            case 86:
               facade.sendNotification("CMD_CREATE_MODULE","newRecord","oldRecordReturn");
               break;
            case 87:
               facade.sendNotification("CMD_CREATE_MODULE","rechargeTehui","recharge");
               break;
            case 88:
               facade.sendNotification("CMD_CREATE_MODULE",null,"halo");
               break;
            case 89:
               facade.sendNotification("CMD_CREATE_MODULE",null,"tenFight");
               break;
            case 90:
               facade.sendNotification("CMD_CREATE_MODULE",null,"redPacket");
               break;
            case 91:
               facade.sendNotification("CMD_CREATE_MODULE","zmYear10","giftBag");
               break;
            case 92:
               facade.sendNotification("CMD_CREATE_MODULE",null,"rechargeThank");
               break;
            case 93:
               facade.sendNotification("CMD_CREATE_MODULE",null,"rechargeThank2");
               break;
            case 94:
               facade.sendNotification("CMD_CREATE_MODULE",1101010,"secretSkill");
               break;
            case 95:
               facade.sendNotification("CMD_CREATE_MODULE",null,"game45");
               break;
            case 96:
               facade.sendNotification("CMD_CREATE_MODULE","fabao","changeStrong");
               break;
            case 97:
               facade.sendNotification("CMD_CREATE_MODULE",null,"fairySend");
               break;
            case 98:
               facade.sendNotification("CMD_CREATE_MODULE",null,"midAutumnMc");
               break;
            case 99:
               facade.sendNotification("CMD_CREATE_MODULE",null,"petElf");
               break;
            case 100:
               new ColorControl(container.stage);
               break;
            case 101:
               facade.sendNotification("CMD_CREATE_MODULE",null,"levelBag");
               break;
            case 102:
               facade.sendNotification("CMD_CREATE_MODULE",null,"danFang");
               break;
            case 103:
               facade.sendNotification("CMD_CREATE_MODULE",null,"signinMonth");
               break;
            case 104:
               facade.sendNotification("CMD_CREATE_MODULE",null,"footBall");
               break;
            case 105:
               facade.sendNotification("CMD_CREATE_MODULE",null,"campAgainst");
               break;
            case 106:
               facade.sendNotification("CMD_CREATE_MODULE",null,"chapterRole");
               break;
            case 107:
               facade.sendNotification("CMD_CREATE_MODULE",null,"superWarehouse");
               break;
            case 108:
               if(PlatformModelManager.air)
               {
                  _loc3_ = {
                     "index":5,
                     "username":"测试",
                     "role":"测试"
                  };
                  PlatformModelManager.openPay(JSON.stringify(_loc3_));
               }
            case 109:
               facade.sendNotification("CMD_CREATE_MODULE","fightGm2","activityAlone");
               break;
            case 110:
               Unify.alert(0,String(Math.random()));
               break;
            case 111:
               facade.sendNotification("CMD_CREATE_MODULE",null,"achieve");
               break;
            case 112:
               facade.sendNotification("CMD_CREATE_MODULE",null,"treeWater");
               break;
            case 113:
               facade.sendNotification("CMD_CREATE_MODULE",null,"social");
               break;
            case 114:
               facade.sendNotification("CMD_CREATE_MODULE",null,"relicTreasure");
               break;
            case 115:
               facade.sendNotification("CMD_CREATE_MODULE","rechargeYuanbao","recharge");
               break;
            case 116:
               facade.sendNotification("CMD_CREATE_MODULE",null,"greetCard");
               break;
            case 117:
               facade.sendNotification("CMD_CREATE_MODULE",null,"rechargeThank3");
               break;
            case 118:
               facade.sendNotification("CMD_CREATE_MODULE",null,"whiteDragonTask");
               break;
            case 119:
               Unify.copyString(GameData.token);
               break;
            case 120:
               facade.sendNotification("CMD_CREATE_MODULE","ds_keyboard","keyboardSet");
               break;
            case 121:
               facade.sendNotification("CMD_CREATE_MODULE",null,"landingReward15");
               break;
            case 122:
               facade.sendNotification("CMD_CREATE_MODULE",1,"redPacket");
               break;
            case 123:
               facade.sendNotification("CMD_CREATE_MODULE",null,"catchFishMonster");
               break;
            case 124:
               facade.sendNotification("CMD_CREATE_MODULE",null,"cyclicTrial");
               break;
            case 125:
               facade.sendNotification("CMD_CREATE_MODULE","rechargeYuanbao2","recharge");
               break;
            case 126:
               facade.sendNotification("CMD_CREATE_MODULE",null,"unionWar");
               break;
            case 127:
               facade.sendNotification("CMD_CREATE_MODULE",null,"petWar");
               break;
            case 128:
               facade.sendNotification("CMD_CREATE_MODULE",null,"minYearTogether");
               break;
            case 129:
               facade.sendNotification("CMD_CREATE_MODULE",null,"threeHit");
               break;
            case 130:
               facade.sendNotification("CMD_CREATE_MODULE",null,"newRoleVote");
               break;
            case 131:
               facade.sendNotification("CMD_CREATE_MODULE",null,"growthChallenge");
               break;
            case 132:
               facade.sendNotification("CMD_CREATE_MODULE",null,"maxYearTogether");
               break;
            case 133:
               facade.sendNotification("CMD_CREATE_MODULE",null,"rechargeSmall");
         }
      }
      
      private function openConfig(param1:MouseEvent) : void
      {
         var input:InputText;
         var text:Text;
         var tipBtn:PushButton;
         var vos:Array;
         var configName:String;
         var id:int;
         var e:MouseEvent = param1;
         var setConfig:* = function(param1:MouseEvent):void
         {
            var _loc4_:int = 0;
            var _loc3_:Object = null;
            var _loc2_:Array = input.text.split(",");
            configName = _loc2_[0];
            id = _loc2_[1];
            if(ItemVoManager.getIns().hasConfig(configName))
            {
               text.text = "";
               if(id == 0)
               {
                  vos = Unify.vos(configName);
               }
               else
               {
                  vos = [Unify.vo(id,configName)];
               }
               _loc4_ = 0;
               while(_loc4_ < vos.length)
               {
                  _loc3_ = vos[_loc4_];
                  text.text += JSON.stringify(_loc3_);
                  if(_loc4_ < vos.length - 1)
                  {
                     text.text += "\n\n";
                  }
                  _loc4_++;
               }
            }
            else
            {
               text.text = "不支持" + configName + "表的查询";
            }
         };
         var saveConfig:* = function(param1:MouseEvent):void
         {
            var _loc3_:Array = null;
            var _loc5_:int = 0;
            var _loc4_:Object = null;
            var _loc2_:Object = null;
            if(vos)
            {
               _loc3_ = text.text.split("\n\n");
               if(_loc3_.length == 1)
               {
                  _loc3_ = text.text.split("\r\r");
               }
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _loc4_ = vos[_loc5_];
                  _loc2_ = JSON.parse(_loc3_[_loc5_]);
                  _loc4_.updateFromObject(_loc2_);
                  ItemVoManager.getIns().setConfigData(configName,id,_loc2_);
                  _loc5_++;
               }
               input.text = "保存成功";
            }
            else
            {
               input.text = "无数据";
            }
         };
         var container:DisplayObjectContainer = getGameLayer() as DisplayObjectContainer;
         var window:Window = new Window(container.stage,0,0,"修改配置");
         window.setSize(GameData.STAGE_WIDTH,GameData.STAGE_HEIGHT);
         window.hasCloseButton = true;
         window.addEventListener("close",function(param1:Event):void
         {
            container.stage.removeChild(window);
         });
         input = new InputText(window,0,0);
         text = new Text(window,100,0);
         text.setSize(GameData.STAGE_WIDTH - 100,GameData.STAGE_HEIGHT);
         text.text = "使用说明：输入表名，如JumpItem，会把所有内容加载出来，如果输入是JumpItem,3 则只加载id为3的数据，修改好后点保存配置就可以。右上角是关闭按钮";
         new PushButton(window,0,30,"打开配置",setConfig);
         new PushButton(window,0,60,"保存配置",saveConfig);
         tipBtn = new PushButton(window,0,90,"tip显示",saveConfig);
         tipBtn.addEventListener("mouseOver",function(param1:*):void
         {
            TipsManager.getIns().showSimple(text.text,tipBtn);
         });
         tipBtn.addEventListener("mouseOut",function(param1:*):void
         {
            TipsManager.getIns().removeTips();
         });
      }
      
      private function openWindow(param1:*, param2:String) : void
      {
         var _loc6_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:PushButton = null;
         outWindow.x = 50;
         outWindow.y = 150;
         container.addChild(outWindow);
         scrollPane2.content.removeChildren();
         var _loc5_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc3_ = param1[_loc6_];
            _loc4_ = new PushButton(scrollPane2,0,0,_loc3_.name,onSelectMan);
            _loc4_.name = param2 + "," + _loc3_.id;
            _loc4_.setSize(80,20);
            _loc5_.push(_loc4_);
            _loc6_++;
         }
         Unify.displayRank(_loc5_,6);
         scrollPane.draw();
      }
      
      private function onSelectMan(param1:MouseEvent) : void
      {
         var _loc2_:Array = param1.target.name.split(",");
         txtId.text = _loc2_[1];
         txtNum.text = "1";
         onCloseOutWindow(null);
      }
      
      private function onCloseOutWindow(param1:Event) : void
      {
         container.removeChild(outWindow);
      }
   }
}

import com.bit101.components.ComboBox;
import com.bit101.components.CuttingLine;
import com.bit101.components.HSlider;
import com.bit101.components.InputText;
import com.bit101.components.Label;
import com.bit101.components.PasswordPanel;
import com.bit101.components.PushButton;
import com.bit101.components.Slider;
import com.bit101.components.TextArea;
import com.bit101.components.Window;
import com.wdcgame.engine.animation.DragonBoneAnimator;
import com.wdcgame.frame.ApplicationFacade;
import dragonBones.Bone;
import flash.display.Bitmap;
import flash.display.DisplayObjectContainer;
import flash.events.Event;
import flash.events.MouseEvent;
import flash.geom.ColorTransform;
import flash.net.SharedObject;
import flash.text.TextFormat;
import flash.utils.setTimeout;
import models.GameData;
import models.managers.PetLeiTaiManager;
import models.managers.UserModelManager;
import models.proxys.RequestProxy;
import models.vo.RequestVO;
import models.vo.UserVO;
import models.vo.module.ToolTopIconVo;
import models.vo.pet.PetWorldCupGroupVo;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.Unify;
import viewers.component.ManDisplay;

class BasicItem extends BasicView
{
   
   public function BasicItem()
   {
      super();
   }
   
   public function get facade() : ApplicationFacade
   {
      return ApplicationFacade.getInstance();
   }
}

class RemoveItem extends BasicItem
{
   
   private var txt:InputText;
   
   private var combox:ComboBox;
   
   private var array:Array;
   
   private var type:String;
   
   public function RemoveItem(param1:Window)
   {
      var _loc2_:int = 0;
      super();
      new Label(param1,0,60,"删除物品");
      txt = new InputText(param1,50,60);
      new PushButton(param1,0,85,"提交",submitHandler);
      combox = new ComboBox(param1,90,85,"类型");
      combox.addEventListener("select",selectHandler);
      combox.setSize(60,20);
      array = ["equipment","amulet","fashion","wing","title","pet","fairy","feather","item","petElf","weaponSpirit"];
      _loc2_ = 0;
      while(_loc2_ < array.length)
      {
         combox.addItem(array[_loc2_]);
         _loc2_++;
      }
   }
   
   protected function selectHandler(param1:Event) : void
   {
      type = array[combox.selectedIndex];
   }
   
   private function submitHandler(param1:MouseEvent) : void
   {
      var rVo:RequestVO;
      var e:MouseEvent = param1;
      var backFunction:* = function(param1:Object):void
      {
         CreateComponent.createAutoWarnBar("删除成功,请重新读档");
      };
      var param:Object = {
         "entityId":txt.text,
         "type":type
      };
      if(type == "item")
      {
         param["subType"] = txt.text;
         param["count"] = 9999;
      }
      rVo = new RequestVO("scene.gmHandler.drop",param,null,backFunction);
      facade.sendNotification("cmdRequestServer",rVo);
   }
}

class PetWorldCup extends BasicItem
{
   
   private var txt:InputText;
   
   private var window:Window;
   
   private var names:Array;
   
   private var area:int = 0;
   
   private var group:int = 0;
   
   private var proxy:RequestProxy;
   
   private var vos:Array;
   
   private var count:int = 0;
   
   private var txtGroup:InputText;
   
   private var txtArea:InputText;
   
   private var txtCode:InputText;
   
   private var gmData:Object = {
      "isFinal":0,
      "group":0
   };
   
   private var areaData:Object;
   
   private var areaFinalData:Object;
   
   private var groupId:String = "";
   
   private var rnd:String = "";
   
   public function PetWorldCup(param1:DisplayObjectContainer)
   {
      var i:int;
      var parent:DisplayObjectContainer = param1;
      super();
      window = new Window(parent,155,200,"斗宠擂台的后台");
      window.setSize(300,300);
      window.hasCloseButton = true;
      window.hasMinimizeButton = true;
      window.addEventListener("close",function(param1:Event):void
      {
         parent.removeChild(window);
      });
      proxy = new RequestProxy();
      group = 0;
      i = 0;
      names = ["生成分赛数据","生成决赛数据"];
      i = 0;
      while(i < names.length)
      {
         new PushButton(window,10 + 110 * i,8,names[i],onCreateData);
         i = i + 1;
      }
      new CuttingLine(window,0,32,300);
      new Label(window,20,40,"第几区");
      txtArea = new InputText(window,70,36,"0",onInputArea);
      new Label(window,20,60,"第几组");
      txtGroup = new InputText(window,70,60,String(group),onInputGroup);
      new Label(window,20,80,"点分赛开始会从第1赛区一直打到第16赛区");
      new PushButton(window,20,100,"分赛开始测试",onStartArea);
      new PushButton(window,150,100,"决赛开始测试",onStartFinal);
      new CuttingLine(window,0,125,300);
      new Label(window,5,130,"groupId,rnd");
      txtCode = new InputText(window,80,130,"",onCodeInput);
      new PushButton(window,190,130,"查看战报",onCodeFight);
      new CuttingLine(window,0,152,300);
      new Label(window,20,160,"是否决赛");
      new InputText(window,80,156,"0",onInputGmFinal);
      new Label(window,20,190,"修 改 组");
      new InputText(window,80,186,String(group),onInputGmGroup);
      new PushButton(window,190,175,"提交修改GM",onStartGm);
      new CuttingLine(window,0,210,300);
      new PushButton(window,0,220,"打开界面",onOpenUI);
      new PushButton(window,100,220,"获取分赛数据",onAreaGetData);
      new PushButton(window,200,220,"分赛开始战斗",onAreaStartPK);
      new PushButton(window,100,240,"获取决赛数据",onFinalGetData);
      new PushButton(window,200,240,"决赛开始战斗",onFinalStartPK);
      new PushButton(window,0,240,"操作说明 ",onOpen);
      new PasswordPanel(window,0,0,300,300);
   }
   
   private function onCreateData(param1:MouseEvent) : void
   {
      var e:MouseEvent = param1;
      var isPublish:Boolean = !GameData.testIP;
      var tip:String = isPublish ? "看清楚了，你现在是想要生成外网数据吗？" : "是否生成内网数据？";
      if(e.target.label == names[0])
      {
         againSure(0,tip).backFunction = (function():*
         {
            var back:Function;
            return back = function():void
            {
               proxy.sendMessage("scene.petWorldCupHandler.genPetWorldCupAreaData",null);
            };
         })();
      }
      else
      {
         againSure(0,tip).backFunction = (function():*
         {
            var back:Function;
            return back = function():void
            {
               proxy.sendMessage("scene.petWorldCupHandler.genPetWorldCupData",null);
            };
         })();
      }
   }
   
   private function onStartFinal(param1:MouseEvent) : void
   {
      var _loc2_:Array = null;
      var _loc4_:int = 0;
      var _loc3_:PetWorldCupGroupVo = null;
      if(GameData.testIP)
      {
         _loc2_ = Unify.vos("PetWorldCupGroup");
         count = 0;
         vos = [];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.group == group)
            {
               vos.push(_loc3_);
            }
            _loc4_++;
         }
         this.sendStartFinal();
      }
      else
      {
         proxy.alert(0,"只能内网测试");
      }
   }
   
   private function sendStartFinal() : void
   {
      var _loc7_:Object = vos[count];
      var _loc2_:String = _loc7_.id;
      var _loc5_:Array = _loc2_.split("_");
      var _loc6_:int = int(_loc5_[1]);
      var _loc3_:int = int(_loc5_[2]);
      var _loc1_:Array = [{
         "rnd":111,
         "win":_loc6_,
         "fail":_loc3_
      },{
         "rnd":3333,
         "win":_loc6_,
         "fail":_loc3_
      },{
         "rnd":222,
         "win":_loc6_,
         "fail":_loc3_
      }];
      var _loc4_:Object = {
         "area":area,
         "groupId":_loc2_,
         "win":_loc6_,
         "fail":_loc3_,
         "result":_loc1_
      };
      proxy.sendMessage("scene.petWorldCupHandler.endPetWorldCupBattle",null,_loc4_,onBackFinal);
   }
   
   private function onBackFinal(param1:Object) : void
   {
      if(count < vos.length - 1)
      {
         count = Number(count) + 1;
         this.sendStartFinal();
      }
      else
      {
         count = 0;
         proxy.alert(0,"决赛结束");
      }
   }
   
   private function onStartArea(param1:MouseEvent) : void
   {
      var _loc2_:Array = null;
      var _loc4_:int = 0;
      var _loc3_:PetWorldCupGroupVo = null;
      if(GameData.testIP)
      {
         _loc2_ = Unify.vos("PetWorldCupGroup");
         count = 0;
         vos = [];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.group == group)
            {
               vos.push(_loc3_);
            }
            _loc4_++;
         }
         this.sendStartArea();
      }
      else
      {
         proxy.alert(0,"只能内网测试");
      }
   }
   
   private function sendStartArea() : void
   {
      var _loc7_:Object = vos[count];
      var _loc2_:String = _loc7_.id;
      var _loc5_:Array = _loc2_.split("_");
      var _loc6_:int = int(_loc5_[1]);
      var _loc3_:int = int(_loc5_[2]);
      var _loc1_:Array = [{
         "rnd":111,
         "win":_loc6_,
         "fail":_loc3_
      },{
         "rnd":3333,
         "win":_loc6_,
         "fail":_loc3_
      },{
         "rnd":222,
         "win":_loc6_,
         "fail":_loc3_
      }];
      var _loc4_:Object = {
         "area":area,
         "groupId":_loc2_,
         "win":_loc6_,
         "fail":_loc3_,
         "result":_loc1_
      };
      proxy.sendMessage("scene.petWorldCupHandler.endPetWorldCupAreaBattle",null,_loc4_,onBackArea);
   }
   
   private function onBackArea(param1:Object) : void
   {
      if(count < vos.length - 1)
      {
         count = Number(count) + 1;
         this.sendStartArea();
      }
      else
      {
         count = 0;
         if(area < 15)
         {
            area = Number(area) + 1;
            txtArea.text = String(area);
            this.sendStartArea();
         }
         else
         {
            area = 0;
            proxy.alert(0,"分赛区结束");
         }
      }
   }
   
   private function onInputArea(param1:Event) : void
   {
      area = Number(param1.target.text);
   }
   
   private function onInputGroup(param1:Event) : void
   {
      group = Number(param1.target.text);
   }
   
   private function onInputGmFinal(param1:Event) : void
   {
      gmData["isFinal"] = Number(param1.target.text);
   }
   
   private function onInputGmGroup(param1:Event) : void
   {
      gmData["group"] = Number(param1.target.text);
   }
   
   private function onStartGm(param1:MouseEvent) : void
   {
      var _loc2_:String = "scene.gmHandler.changePetWorldCup";
      proxy.sendMessage(_loc2_,null,gmData);
   }
   
   private function onOpenUI(param1:MouseEvent) : void
   {
      facade.sendNotification("CMD_CREATE_MODULE",null,"petWorldCup");
   }
   
   private function onAreaGetData(param1:MouseEvent) : void
   {
      var _loc2_:Object = {"area":area};
      proxy.sendMessage("scene.petWorldCupHandler.getPetWorldCupAreaData",onGetDataBack,_loc2_);
   }
   
   private function onGetDataBack(param1:Object) : void
   {
      proxy.alert(0,"获得分赛" + param1.area + "区数据");
      this.areaData = param1;
   }
   
   private function onAreaStartPK(param1:MouseEvent) : void
   {
      PetLeiTaiManager.getIns().start(true,false);
   }
   
   private function onFinalGetData(param1:MouseEvent) : void
   {
      var _loc2_:Object = {"area":area};
      proxy.sendMessage("scene.petWorldCupHandler.getPetWorldCupData",onGetFinalDataBack,_loc2_);
   }
   
   private function onGetFinalDataBack(param1:Object) : void
   {
      proxy.alert(0,"获得决赛数据");
      this.areaFinalData = param1;
   }
   
   private function onFinalStartPK(param1:MouseEvent) : void
   {
      PetLeiTaiManager.getIns().startFinal();
   }
   
   private function onOpen(param1:MouseEvent) : void
   {
      var txt:TextArea;
      var _format:TextFormat;
      var tip:String;
      var e:MouseEvent = param1;
      var help:Window = new Window(window.parent,0,120,"操作说明");
      help.setSize(600,400);
      help.hasCloseButton = true;
      help.addEventListener("close",function(param1:Event):void
      {
         help.parent.removeChild(help);
      });
      txt = new TextArea(help,0,0,"");
      _format = txt.textField.defaultTextFormat;
      _format.leading = 6;
      txt.textField.defaultTextFormat = _format;
      txt.setSize(600,400);
      tip = Unify.tip(878) + "\n\n";
      txt.text = tip + "内网测试顺序\n" + "首先点击《生成分赛数据》按钮\n" + "第一步：点《分赛开始战斗》按钮，开始16强战斗等待提示结束后，修改组为1然后点《提交修改GM》按钮\n" + "第二步：点《分赛开始战斗》按钮，开始8强战斗等待提示结束后，修改组为2然后点《提交修改GM》按钮\n" + "第三步：点《分赛开始战斗》按钮，开始4强战斗等待提示结束后，修改组为3然后点《提交修改GM》按钮\n" + "第四步：点《分赛开始战斗》按钮，开始冠亚军战斗等待提示结束后，修改组为4然后点《提交修改GM》按钮\n" + "第五步：需要开始决赛时，点击<生成决赛数据>按钮,把是否决赛改为1，修改组为0，再点《提交修改GM》按钮。然后重复第一步到第四步，注意这时候需要点的是<决赛开始战斗>\n" + "注意事项：以上步骤为内网测试，外网正式操作时需要修改配置文件PetWorldCupGroupHelper然后热更新，《分赛开始测试》，《决赛开始测试》为快速测试按钮,不可用于外网测试\n\n" + "查看战报：输入第几区，第几组，是否决赛，还有groupId,rnd(组ID,随机数)。然后点《查看战报》按钮,GM等级为3可直接查看战报。";
   }
   
   private function onCodeInput(param1:Event) : void
   {
      var _loc2_:String = param1.target.text;
      var _loc3_:Array = _loc2_.split(",");
      groupId = _loc3_[0];
      rnd = _loc3_[1];
   }
   
   private function onCodeFight(param1:MouseEvent) : void
   {
      var _loc2_:Object = {
         "group":group,
         "area":area,
         "groupId":groupId,
         "battle":{"rnd":rnd}
      };
      _loc2_["isFinal"] = gmData["isFinal"];
      PetLeiTaiManager.getIns().seefight(_loc2_);
   }
}

class OldActivity extends BasicItem
{
   
   private var window:Window;
   
   private var data:Object = {};
   
   private var so:SharedObject;
   
   public function OldActivity(param1:DisplayObjectContainer)
   {
      var vos:Array;
      var buttons:Array;
      var i:int;
      var vo:ToolTopIconVo;
      var btn:PushButton;
      var parent:DisplayObjectContainer = param1;
      super();
      so = SharedObject.getLocal("OldActivity");
      window = new Window(parent,100,120,"以前的活动");
      window.setSize(600,440);
      window.hasCloseButton = true;
      window.hasMinimizeButton = true;
      window.addEventListener("close",function(param1:Event):void
      {
         parent.removeChild(window);
      });
      vos = Unify.vos("ToolTopIcon");
      buttons = [];
      i = 0;
      while(i < vos.length)
      {
         vo = vos[i];
         btn = new PushButton(window,0,0,vo.name,onClick);
         data[btn.label] = vo;
         buttons.push(btn);
         i = i + 1;
      }
      Unify.displayRank(buttons,6,0,0,0,20);
      if(so.data.content)
      {
         new PushButton(window,0,0,so.data.name,onClick);
      }
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc2_:PushButton = param1.target as PushButton;
      var _loc3_:ToolTopIconVo = data[_loc2_.label];
      Unify.sendNotification("OPEN_OLD_ACTIVITY",_loc3_.content);
      so.data.name = _loc3_.name;
      so.data.content = _loc3_.content;
      so.flush();
   }
}

class ColorControl extends BasicItem
{
   
   private var window:Window;
   
   private var data:Object = {};
   
   private var bitmap:*;
   
   private var matrix:Array = [];
   
   private var showLabels:Array = [];
   
   private var sliders:Array = [];
   
   private var resetBtns:Array = [];
   
   private var resultLabel:InputText;
   
   public function ColorControl(param1:DisplayObjectContainer)
   {
      var labels:Array;
      var i:int;
      var y:Number;
      var slider:Slider;
      var showLabel:Label;
      var parent:DisplayObjectContainer = param1;
      super();
      window = new Window(parent,100,60,"颜色调整");
      window.setSize(600,500);
      window.hasCloseButton = true;
      window.hasMinimizeButton = true;
      window.addEventListener("close",function(param1:Event):void
      {
         parent.removeChild(window);
      });
      this.addRole();
      labels = ["红色调整","绿色调整","蓝色调整","红色偏移","绿色偏移","蓝色偏移"];
      i = 0;
      while(i < labels.length)
      {
         y = 10 + i * 20;
         slider = new HSlider(window,57,y,this.changeColor);
         slider.setSize(200,14);
         sliders.push(slider);
         if(i < 3)
         {
            matrix.push(1);
            slider.setSliderParams(0,1,1);
         }
         else
         {
            matrix.push(0);
            slider.setSliderParams(0,1,0.5);
         }
         new Label(window,5,y,String(labels[i]));
         showLabel = new Label(window,270,y,String(matrix[i]));
         showLabels.push(showLabel);
         resetBtns.push(new PushButton(window,300,y,"重置",this.onReset));
         i = i + 1;
      }
      new PushButton(window,5,y = y + 30,"全部重置",this.onAllReset);
      resultLabel = new InputText(window,5,y = y + 30);
      resultLabel.setSize(200,20);
   }
   
   private function changeColor(param1:Event) : void
   {
      updateRole(sliders.indexOf(param1.target));
   }
   
   private function updateRole(param1:int) : void
   {
      var _loc6_:* = undefined;
      var _loc2_:Slider = sliders[param1];
      var _loc5_:Number = int(_loc2_.value * 1000) / 1000;
      if(param1 >= 3)
      {
         _loc5_ = int((_loc5_ - 0.5) * 2 * 255);
      }
      showLabels[param1].text = _loc5_;
      matrix[param1] = _loc5_;
      var _loc4_:DragonBoneAnimator = bitmap.getComponents(DragonBoneAnimator)[0];
      var _loc3_:Vector.<Bone> = _loc4_.armature.getBones(false);
      param1 = 0;
      while(param1 < _loc3_.length)
      {
         if(_loc3_[param1].name.indexOf("cb") > -1)
         {
            _loc6_ = _loc3_[param1].display;
            if(_loc6_)
            {
               _loc6_.transform.colorTransform = new ColorTransform(matrix[0],matrix[1],matrix[2],1,matrix[3],matrix[4],matrix[5]);
               resultLabel.text = matrix[0] + "," + matrix[1] + "," + matrix[2] + "," + 1 + "," + matrix[3] + "," + matrix[4] + "," + matrix[5];
            }
         }
         param1++;
      }
   }
   
   private function addRole() : void
   {
      var userVo:UserVO = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo;
      var roleDisplay:ManDisplay = new ManDisplay(userVo.charId,userVo,0,0);
      bitmap = roleDisplay.gameObject;
      window.addChild(bitmap);
      setTimeout((function():*
      {
         var delay:Function;
         return delay = function():void
         {
            bitmap.x = 400;
            bitmap.y = 300;
         };
      })(),500);
   }
   
   private function onReset(param1:*) : void
   {
      var _loc3_:int = int(resetBtns.indexOf(param1.target));
      var _loc2_:Slider = sliders[_loc3_];
      if(_loc3_ >= 3)
      {
         _loc2_.value = 0.5;
      }
      else
      {
         _loc2_.value = 1;
      }
      updateRole(_loc3_);
   }
   
   private function onAllReset(param1:*) : void
   {
      var _loc3_:int = 0;
      var _loc2_:Slider = null;
      _loc3_ = 0;
      while(_loc3_ < sliders.length)
      {
         _loc2_ = sliders[_loc3_];
         if(_loc3_ >= 3)
         {
            _loc2_.value = 0.5;
         }
         else
         {
            _loc2_.value = 1;
         }
         updateRole(_loc3_);
         _loc3_++;
      }
   }
   
   private function callBack(param1:Bitmap) : void
   {
      this.bitmap = param1;
      param1.x = 300;
      param1.y = 100;
      window.addChild(param1);
   }
}
