package modules.keyboardSet
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.ywxgame.face.IClear;
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.MCardManager;
   import com.ywxgame.models.manager.SeverStoreManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class KeyboardSetModule extends BasicModule implements IUpdate, IClear
   {
      
      private var skillZD:PropMessage;
      
      private var skillBD:PropMessage;
      
      private var skillWS:PropMessage;
      
      private var skillZD_KEY:PropMessage;
      
      private var skillBD_KEY:PropMessage;
      
      private var skillWS_KEY:PropMessage;
      
      private var skillDJ_KEY:PropMessage;
      
      private var bag:BagModelManager = BagModelManager.getIns();
      
      private var itemVos:Vector.<ItemVo> = new Vector.<ItemVo>();
      
      private var currProp:Prop;
      
      private var currPropBody:PropBody;
      
      private var currPropMessage:PropMessage;
      
      private var currVo:Object;
      
      private var bodySkill:Object = {};
      
      private var tipId:int = 0;
      
      private var effect:MovieClip;
      
      public var curClickNum:Number = 0;
      
      private var resetClickNumTimer:Number = 0;
      
      private const SIZE:int = 54;
      
      private var keyboard:MovieClip;
      
      private var tabbar:McTabBar;
      
      private var txtTip:TextField;
      
      protected var type:String;
      
      public function KeyboardSetModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         keyboard = mainPanel["keyboard"];
         keyboard.stop();
         super.render();
         setData();
         initView();
         createEffect();
         tabbar = this.getMcTabBar(["btn1","btn2","btn3"]);
         tabbar.tabbarIndex = 0;
         txtTip = this.createTitleText(93,533,284,"",612,"left");
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc2_:int = 0;
         initData = param1;
         if(tabbar)
         {
            _loc2_ = int(initData.localData || 0);
            tabbar.tabbarIndex = _loc2_;
         }
         this.setType(param1.localData);
         if(isDsType)
         {
            this.setData();
            this.initView();
            this.updateNumPageBar();
            txtTip.text = Unify.tip(1144);
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar.tabbarIndex == 0)
         {
            this.updatePropBag();
         }
         else if(tabbar.tabbarIndex == 1)
         {
            this.updateCardBag();
         }
         else
         {
            this.updateEmojiBag();
         }
         this.updateNumPageBar();
      }
      
      public function updateItem() : void
      {
         setData();
         initView();
         this.tabbar.tabbarIndex = 0;
      }
      
      private function setSkillData() : void
      {
         var _loc1_:Object = userVo.realTakeSkill;
         for each(var _loc2_:TakeSkillParam in _loc1_)
         {
            if(_loc2_)
            {
               if(_loc2_.skid > 0)
               {
                  bodySkill[_loc2_.skid] = _loc2_.acname;
               }
               else if(_loc2_.itemId > 0)
               {
                  bodySkill[_loc2_.itemId] = _loc2_.acname;
               }
            }
         }
         trace(bodySkill);
      }
      
      private function setData() : void
      {
         var _loc2_:Object = null;
         var _loc3_:Boolean = false;
         var _loc1_:String = null;
         var _loc5_:int = 0;
         bodySkill = {};
         if(isDsType)
         {
            _loc2_ = SeverStoreManager.getIns().dsKeyBoard;
            _loc3_ = false;
            for(var _loc4_:String in _loc2_)
            {
               _loc1_ = _loc2_[_loc4_];
               bodySkill[_loc1_] = _loc4_;
               _loc3_ = true;
            }
            if(_loc3_ == false)
            {
               this.setSkillData();
            }
         }
         else
         {
            this.setSkillData();
         }
         skillZD = createPropBodyMessageSkill(127,71,8,4,5,5,"skill_main");
         skillBD = createPropBodyMessageSkill(127,236,2,2,5,5,"skill_passive");
         skillWS = createPropBodyMessageSkill(127,325,2,2,5,5,"skill_peerless");
         skillZD_KEY = createPropBodyMessageSkill(94,442,5,5,0,0,"skill_main");
         skillBD_KEY = createPropBodyMessageSkill(503,442,1,1,0,0,"skill_passive");
         skillWS_KEY = createPropBodyMessageSkill(593,442,1,1,0,0,"skill_peerless");
         skillDJ_KEY = createPropBodyMessageSkill(684,442,2,2,0,0,"skill_prop");
         _loc5_ = 0;
         while(_loc5_ < skillZD_KEY.propBodys.length)
         {
            skillZD_KEY.propBodys[_loc5_].data = "skill" + (int(_loc5_ + 1));
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < skillDJ_KEY.propBodys.length)
         {
            skillDJ_KEY.propBodys[_loc5_].data = "Item" + (int(_loc5_ + 1));
            _loc5_++;
         }
         skillBD_KEY.propBodys[0].data = ActionState.SkillPassive;
         skillWS_KEY.propBodys[0].data = "skillXp";
         onePageNum = 16;
         propMessage = createPropBodyMessage(581,101,onePageNum,4,5,5);
         this.updatePropBody();
      }
      
      private function updatePropBag() : void
      {
         var _loc2_:ItemVo = null;
         var _loc1_:PropVo = null;
         bag.type = "item use";
         bag.iterator.reset();
         itemVos.length = 0;
         while(bag.iterator.hasNext())
         {
            _loc2_ = bag.iterator.next() as ItemVo;
            _loc2_ = _loc2_.clone;
            _loc1_ = ItemVoManager.getIns().getPropVoById(_loc2_.id);
            if(_loc1_.isBattle == 1)
            {
               itemVos.push(_loc2_);
            }
         }
      }
      
      private function updatePropBody() : void
      {
         var _loc6_:int = 0;
         var _loc5_:ItemVo = null;
         var _loc4_:String = null;
         var _loc3_:PropBody = null;
         this.updatePropBag();
         _loc6_ = 0;
         while(_loc6_ < itemVos.length)
         {
            _loc5_ = itemVos[_loc6_];
            if(bodySkill[_loc5_.id] != null)
            {
               _loc4_ = bodySkill[_loc5_.id];
               if(_loc4_.split("Item").length == 2)
               {
                  _loc3_ = skillDJ_KEY.propBodys[int(_loc4_.split("Item")[1]) - 1];
                  addPropByVo(_loc3_,_loc5_);
                  _loc3_.setNumTxtPosByOff(-7,-5);
               }
            }
            _loc6_++;
         }
         var _loc1_:Vector.<ItemVo> = MCardManager.getIns().cardItemVos;
         _loc6_ = 0;
         while(_loc6_ < _loc1_.length)
         {
            _loc5_ = _loc1_[_loc6_];
            _loc5_ = _loc5_.clone;
            if(bodySkill[_loc5_.id] != null)
            {
               _loc4_ = bodySkill[_loc5_.id];
               if(_loc4_.split("Item").length == 2)
               {
                  _loc3_ = skillDJ_KEY.propBodys[int(_loc4_.split("Item")[1]) - 1];
                  addPropByVo(_loc3_,_loc5_);
                  _loc3_.setNumTxtPosByOff(-7,-5);
               }
            }
            _loc6_++;
         }
         var _loc2_:IIterator = BagModelManager.getIns().emojis.iterator;
         _loc2_.reset();
         while(_loc2_.hasNext())
         {
            _loc5_ = _loc2_.next() as ItemVo;
            _loc5_ = _loc5_.clone;
            if(bodySkill[_loc5_.id] != null)
            {
               _loc4_ = bodySkill[_loc5_.id];
               if(_loc4_.split("Item").length == 2)
               {
                  _loc3_ = skillDJ_KEY.propBodys[int(_loc4_.split("Item")[1]) - 1];
                  addPropByVo(_loc3_,_loc5_);
                  _loc3_.setNumTxtPosByOff(-7,-5);
               }
            }
         }
      }
      
      private function updateCardBag() : void
      {
         this.itemVos = MCardManager.getIns().cardItemVos.concat();
      }
      
      private function updateEmojiBag() : void
      {
         var _loc1_:ItemVo = null;
         bag.type = "emoji";
         bag.iterator.reset();
         itemVos.length = 0;
         while(bag.iterator.hasNext())
         {
            _loc1_ = bag.iterator.next() as ItemVo;
            _loc1_ = _loc1_.clone;
            itemVos.push(_loc1_);
         }
      }
      
      private function updateNumPageBar() : void
      {
         createNumPageBar(itemVos.length,700,360);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:ItemVo = null;
         removePropBodyAll(propMessage);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = param1 * onePageNum + _loc4_;
            if(_loc3_ < itemVos.length)
            {
               _loc2_ = itemVos[_loc3_];
               propMessage.propBodys[_loc4_].addPropByItemVo(_loc2_);
            }
            _loc4_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      private function initView() : void
      {
         var _loc3_:PropBody = null;
         var _loc6_:SkillConfigVO = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Vector.<SkillConfigVO> = userVo.getAllSkillConfig();
         for(var _loc1_:String in _loc4_)
         {
            _loc6_ = _loc4_[_loc1_];
            if(_loc6_.skillType == 1)
            {
               _loc5_ = int(_loc6_.order.substr(1));
               if(bodySkill[_loc6_.id])
               {
                  _loc2_ = int(String(bodySkill[_loc6_.id]).split("skill")[1]) - 1;
                  if(_loc2_ < skillZD_KEY.propBodys.length)
                  {
                     _loc3_ = skillZD_KEY.propBodys[_loc2_];
                     addPropByVo(_loc3_,_loc6_);
                  }
               }
               _loc3_ = skillZD.propBodys[_loc5_];
               if(_loc6_.level > 0)
               {
                  addPropByVo(_loc3_,_loc6_);
               }
            }
            else if(_loc6_.skillType == 2)
            {
               _loc5_ = int(_loc6_.order.substr(1));
               _loc3_ = skillBD.propBodys[_loc5_];
               if(bodySkill[_loc6_.id])
               {
                  _loc3_ = skillBD_KEY.propBodys[0];
                  addPropByVo(_loc3_,_loc6_);
               }
               _loc3_ = skillBD.propBodys[_loc5_];
               addPropByVo(_loc3_,_loc6_);
            }
            else if(_loc6_.skillType == 3)
            {
               _loc5_ = int(_loc6_.order.substr(1));
               if(bodySkill[_loc6_.id])
               {
                  _loc3_ = skillWS_KEY.propBodys[0];
                  addPropByVo(_loc3_,_loc6_);
               }
               _loc3_ = skillWS.propBodys[_loc5_];
               addPropByVo(_loc3_,_loc6_);
            }
         }
         addPropBodyEvent(skillZD);
         addPropBodyEvent(skillBD);
         addPropBodyEvent(skillWS);
         addPropBodyEvent(skillZD_KEY);
         addPropBodyEvent(skillBD_KEY);
         addPropBodyEvent(skillWS_KEY);
         if(userVo == UserModelManager.getIns().playerUserVo1)
         {
            keyboard.gotoAndStop(1);
         }
         else
         {
            keyboard.gotoAndStop(2);
         }
      }
      
      private function addPropByVo(param1:PropBody, param2:*) : void
      {
         if(String(param2.id).length == 7)
         {
            param1.addProp(new Prop(param2.id));
            param1.prop.skillVo = param2;
         }
         else
         {
            param1.addPropByItemVo(param2);
         }
         addPropEvent(param1.prop);
      }
      
      override protected function addPropBodyEvent(param1:PropMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            if(_loc2_.prop)
            {
               addPropEvent(_loc2_.prop);
            }
            _loc4_++;
         }
      }
      
      private function addPropEvent(param1:Prop) : void
      {
         param1.buttonMode = true;
         param1.useHandCursor = true;
         param1.addEventListener("mouseDown",onDown);
         param1.addEventListener("mouseOver",onOver);
         if(param1.parent.parent == skillZD_KEY)
         {
            param1.doubleClickEnabled = true;
         }
      }
      
      private function removePropEvent(param1:Prop) : void
      {
         param1.buttonMode = false;
         param1.useHandCursor = false;
         param1.removeEventListener("mouseDown",onDown);
         param1.removeEventListener("mouseOver",onOver);
      }
      
      private function removeProp(param1:PropBody) : void
      {
         TipsManager.getIns().removeTips();
         removePropEvent(param1.prop);
         param1.removeProp();
      }
      
      override protected function removePropBodyAll(param1:PropMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            if(_loc2_.prop)
            {
               _loc2_.prop.buttonMode = false;
               _loc2_.prop.useHandCursor = false;
               _loc2_.prop.removeEventListener("mouseDown",onDown);
               _loc2_.prop.removeEventListener("mouseOver",onOver);
            }
            _loc4_++;
         }
         param1.removePropAll();
      }
      
      private function onDown(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         currProp = e.currentTarget as Prop;
         currPropBody = currProp.parent as PropBody;
         currPropMessage = currPropBody.parent as PropMessage;
         var skillProp:SkillConfigVO = userVo.getSkillConfigByPropID(currProp.ID);
         if(skillProp)
         {
            if(skillProp.curCd > 0)
            {
               alert(211,"冷却结束才能更换");
               return;
            }
         }
         if(curClickNum == 0)
         {
            curClickNum = curClickNum + 1;
            this.resetClickNumTimer = setTimeout(function(param1:KeyboardSetModule):void
            {
               param1.curClickNum = 0;
               onDownHandler(e);
            },200,this);
         }
         else if(curClickNum == 1)
         {
            clearTimeout(this.resetClickNumTimer);
            curClickNum = 0;
            if(currPropMessage == skillZD_KEY)
            {
               onClickBodySkill(e);
            }
            else if(currPropMessage == skillDJ_KEY)
            {
               onClickBodySkill(e);
            }
         }
      }
      
      private function onDownHandler(param1:MouseEvent) : void
      {
         if(currProp.skillVo)
         {
            currVo = currProp.skillVo.clone();
         }
         else
         {
            currVo = currProp.itemVo.clone;
         }
         if(currPropMessage == skillZD_KEY || currPropMessage == skillZD || currPropMessage == skillBD || currPropMessage == skillWS || currPropMessage == propMessage)
         {
            currProp = new Prop(currVo.id);
            this.addChild(currProp);
            this.stage.addEventListener("mouseMove",onMove);
            this.stage.addEventListener("mouseUp",onUp);
            onMove();
         }
         TipsManager.getIns().removeTips();
      }
      
      private function onMove(param1:MouseEvent = null) : void
      {
         currProp.x = this.mouseX - (54 >> 1);
         currProp.y = this.mouseY - (54 >> 1);
         TipsManager.getIns().removeTips();
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         var _loc2_:Prop = param1.currentTarget as Prop;
         TipsManager.getIns().ShowPropTips(_loc2_,_loc2_,tipType);
      }
      
      private function onUp(param1:MouseEvent) : void
      {
         this.stage.removeEventListener("mouseMove",onMove);
         this.stage.removeEventListener("mouseUp",onUp);
         checkHit();
      }
      
      private function onClickBodySkill(param1:MouseEvent) : void
      {
         var _loc4_:Prop = param1.currentTarget as Prop;
         var _loc2_:PropBody = _loc4_.parent as PropBody;
         if(skillBD_KEY.propBodys[0] == _loc2_ || skillWS_KEY.propBodys[0] == _loc2_)
         {
            return;
         }
         removeProp(_loc2_);
         var _loc3_:String = String(_loc2_.data);
         this.setTakeSkill(-1,-1,_loc3_);
         saveSet();
         playEffect(_loc2_);
      }
      
      private function createEffect() : void
      {
         effect = getMovieClip("effect");
         effect.addFrameScript(effect.totalFrames - 1,(function():*
         {
            var delay:Function;
            return delay = function():void
            {
               if(effect.parent)
               {
                  effect.parent.removeChild(effect);
               }
            };
         })());
      }
      
      private function playEffect(param1:PropBody) : void
      {
         effect.gotoAndPlay(1);
         param1.addIcon(effect,38,38);
      }
      
      private function checkHit() : void
      {
         switch(currPropMessage)
         {
            case skillZD:
            case skillZD_KEY:
               tipId = 168;
               checkPropHit(skillZD_KEY);
               break;
            case skillBD:
               tipId = 167;
               checkPropHit(skillBD_KEY);
               break;
            case skillWS:
               tipId = 166;
               checkPropHit(skillWS_KEY);
               break;
            case propMessage:
               tipId = 210;
               checkPropHit(skillDJ_KEY);
         }
      }
      
      private function removeSameItem(param1:PropMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            if(_loc2_.prop)
            {
               if(_loc2_.prop.ID == currVo.id)
               {
                  removePropEvent(_loc2_.prop);
                  _loc2_.removeProp();
                  this.setTakeSkill(-1,-1,String(_loc2_.data));
               }
            }
            _loc4_++;
         }
      }
      
      private function removeMonsterCard(param1:PropMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            if(_loc2_.prop)
            {
               if(_loc2_.prop.monsterCardVo != null)
               {
                  removePropEvent(_loc2_.prop);
                  _loc2_.removeProp();
                  this.setTakeSkill(-1,-1,String(_loc2_.data));
               }
            }
            _loc4_++;
         }
      }
      
      private function setTakeSkill(param1:int, param2:int, param3:String) : void
      {
         if(!isDsType)
         {
            userVo.setTakeSkill(param1,param2,param3);
         }
      }
      
      private function checkPropHit(param1:PropMessage) : void
      {
         var _loc3_:Boolean = false;
         var _loc9_:int = 0;
         var _loc2_:PropBody = null;
         var _loc8_:SkillConfigVO = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:String = null;
         var _loc6_:int = int(param1.propBodys.length);
         if(currProp.monsterCardVo != null)
         {
            if(GameData.playerPos == "battle")
            {
               currProp.removeFromParent(true);
               currProp = null;
               this.alert(611);
               return;
            }
            this.removeMonsterCard(param1);
         }
         if(currProp.propVo && currProp.propVo.isCanChangeInBattle == 0)
         {
            if(GameData.playerPos == "battle")
            {
               currProp.removeFromParent(true);
               currProp = null;
               this.alert(734);
               return;
            }
         }
         _loc9_ = 0;
         while(_loc9_ < _loc6_)
         {
            _loc2_ = param1.propBodys[_loc9_];
            if(_loc2_.hitTestObject(currProp))
            {
               if(_loc2_.prop)
               {
                  _loc8_ = userVo.getSkillConfigByPropID(_loc2_.prop.ID);
                  if(_loc8_ && _loc8_.curCd > 0)
                  {
                     currProp.removeFromParent(true);
                     currProp = null;
                     alert(211,"cd时间未到");
                     return;
                  }
                  removeProp(_loc2_);
               }
               removeSameItem(param1);
               if(currVo is ItemVo)
               {
                  _loc2_.addPropByItemVo(currVo as ItemVo);
                  _loc2_.setNumTxtPosByOff(-7,-5);
               }
               else
               {
                  _loc2_.addProp(new Prop(currVo.id));
                  _loc2_.prop.skillVo = currVo as SkillConfigVO;
               }
               addPropEvent(_loc2_.prop);
               _loc5_ = -1;
               _loc7_ = -1;
               _loc4_ = String(_loc2_.data);
               if(currVo is ItemVo)
               {
                  _loc7_ = int(currVo.id);
               }
               else
               {
                  _loc5_ = int(currVo.id);
               }
               if(currPropMessage == skillZD_KEY)
               {
                  this.setTakeSkill(-1,-1,String(currPropBody.data));
               }
               this.setTakeSkill(_loc5_,_loc7_,_loc4_);
               _loc3_ = true;
               break;
            }
            _loc9_++;
         }
         if(_loc3_)
         {
            saveSet();
         }
         else
         {
            CreateComponent.createAutoWarnBar("",3,tipId);
         }
         currProp.removeFromParent(true);
         currProp = null;
      }
      
      protected function createPropBodyMessageSkill(param1:int = 0, param2:int = 0, param3:int = 1, param4:int = 0, param5:Number = 0, param6:Number = 0, param7:String = null) : PropMessage
      {
         var _loc8_:PropMessage = new PropMessage(MaterialManager.getIns().getClass(param7),param3,param4,param5,param6);
         this.addChild(_loc8_);
         _loc8_.x = param1;
         _loc8_.y = param2;
         return _loc8_;
      }
      
      private function saveSet() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         if(userVo.isTransforming)
         {
            return;
         }
         var _loc2_:Object = {};
         if(skillBD_KEY.propBodys[0].prop)
         {
            _loc2_[skillBD_KEY.propBodys[0].data] = skillBD_KEY.propBodys[0].prop.skillVo.id;
         }
         if(skillWS_KEY.propBodys[0].prop)
         {
            _loc2_[skillWS_KEY.propBodys[0].data] = skillWS_KEY.propBodys[0].prop.skillVo.id;
         }
         _loc3_ = 0;
         while(_loc3_ < skillZD_KEY.propBodys.length)
         {
            _loc1_ = skillZD_KEY.propBodys[_loc3_];
            if(_loc1_.prop)
            {
               _loc2_[_loc1_.data] = _loc1_.prop.skillVo.id;
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < skillDJ_KEY.propBodys.length)
         {
            _loc1_ = skillDJ_KEY.propBodys[_loc3_];
            if(_loc1_.prop)
            {
               if(_loc1_.prop.propVo)
               {
                  _loc2_[_loc1_.data] = _loc1_.prop.propVo.id;
               }
               else if(_loc1_.prop.monsterCardVo)
               {
                  _loc2_[_loc1_.data] = _loc1_.prop.monsterCardVo.id;
               }
               else if(_loc1_.prop.emojiVo)
               {
                  _loc2_[_loc1_.data] = _loc1_.prop.emojiVo.id;
               }
            }
            _loc3_++;
         }
         this.newDispatchEvent("change",_loc2_);
      }
      
      public function setType(param1:String) : void
      {
         type = param1;
         this.getMc("title").gotoAndStop(isDsType ? 2 : 1);
      }
      
      public function get isDsType() : Boolean
      {
         return type == "ds_keyboard";
      }
      
      public function clearData() : void
      {
         removePropBodyAll(skillZD);
         removePropBodyAll(skillBD);
         removePropBodyAll(skillWS);
         removePropBodyAll(skillZD_KEY);
         removePropBodyAll(skillBD_KEY);
         removePropBodyAll(skillWS_KEY);
         removePropBodyAll(skillDJ_KEY);
         removePropBodyAll(propMessage);
         skillZD.removeFromParent(true);
         skillBD.removeFromParent(true);
         skillWS.removeFromParent(true);
         skillZD_KEY.removeFromParent(true);
         skillBD_KEY.removeFromParent(true);
         skillWS_KEY.removeFromParent(true);
         skillDJ_KEY.removeFromParent(true);
         propMessage.removeFromParent(true);
         skillZD = null;
         skillBD = null;
         skillWS = null;
         skillZD_KEY = null;
         skillBD_KEY = null;
         skillWS_KEY = null;
         propMessage = null;
         bodySkill = {};
         if(currProp)
         {
            currProp.removeFromParent(true);
            currProp = null;
         }
      }
      
      override public function dispose() : void
      {
         clearData();
         super.dispose();
      }
   }
}

