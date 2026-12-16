package edit
{
   import com.bit101.components.HBox;
   import com.bit101.components.Label;
   import com.bit101.components.PushButton;
   import com.bit101.components.ScrollPane;
   import com.bit101.components.Style;
   import com.bit101.components.VBox;
   import com.bit101.components.Window;
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.entitys.AIControl;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.BehaviorManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.Vector2D;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.system.System;
   import models.GameData;
   
   public class SkillEdit extends Window
   {
      
      public var man:CharEntity;
      
      private var self:SkillEdit;
      
      private var h:HBox;
      
      private var _currSkillPane:ScrollPane;
      
      private var currSkc:SkillConfigVO;
      
      private var _currAc:String;
      
      private var currSkillBtn:SButton;
      
      private var btns:Array = [];
      
      public function SkillEdit()
      {
         Style.fontName = "宋体";
         Style.embedFonts = false;
         Style.fontSize = 12;
         Style.setStyle("dark");
         var _loc3_:DisplayObjectContainer = GameData.stage;
         var _loc2_:Number = 0;
         var _loc4_:Number = 0;
         var _loc1_:String = "技能编辑-点击 测试 后剪切板自动复制数据";
         super(_loc3_,_loc2_,_loc4_,_loc1_);
         if(_loc3_)
         {
            _loc3_.addEventListener("openSkillParam",this.openSkillParam);
            _loc3_.addEventListener("openNextSkillParam",this.openNextSkillParam);
            _loc3_.addEventListener("openSkillAsset",this.openSkillAsset);
            _loc3_.addEventListener("onTest",this.onTest);
         }
         else
         {
            this.addEventListener("addedToStage",this.addtostage);
         }
      }
      
      protected function addtostage(param1:Event) : void
      {
         var v:VBox;
         var anam:Array;
         var ar:Array;
         var i:int;
         var n:String;
         var b:SButton;
         var event:Event = param1;
         this.stage.addEventListener("openSkillParam",this.openSkillParam);
         this.stage.addEventListener("openNextSkillParam",this.openNextSkillParam);
         this.stage.addEventListener("openSkillAsset",this.openSkillAsset);
         v = new VBox(h);
         anam = ActionState.ATTACK_NAMES;
         ar = anam.concat();
         ar.sort();
         i = 0;
         while(i < ar.length)
         {
            n = ar[i];
            b = new SButton(v,0,0,ar[i],function(param1:*):*
            {
               if(self.currSkillBtn)
               {
                  self.currSkillBtn.selected = false;
               }
               self.showSkill(param1.target.data);
               self.currSkillBtn = param1.target;
            });
            b.toggle = true;
            b.data = n;
            btns.push(b);
            i = i + 1;
         }
      }
      
      protected function ondirClick(param1:MouseEvent) : void
      {
         var _loc2_:Vector2D = this.man.GetDirection();
         _loc2_.x *= -1;
         this.man.SetDirection(_loc2_);
      }
      
      override protected function init() : void
      {
         super.init();
         setSize(500,590);
         this.hasCloseButton = true;
         self = this;
         h = new HBox(this);
      }
      
      private function openSkillParam(param1:*) : void
      {
         var _loc2_:SkillParamWindow = new SkillParamWindow(this.currSkc,this.stage);
         _loc2_.setSize(500,stage.stageHeight);
      }
      
      private function openNextSkillParam(param1:*) : void
      {
         var skc:SkillConfigVO;
         var sw:SkillParamWindow;
         var pp:PushButton;
         var e:* = param1;
         if(e.data.nextSkillId > 0)
         {
            skc = SkillModelManager.getIns().getSkillConfigVOByID(e.data.nextSkillId);
            sw = new SkillParamWindow(skc,this.stage);
            sw.setSize(500,stage.stageHeight);
         }
         else
         {
            pp = new PushButton(stage,stage.mouseX,stage.mouseY,"表先建",function(param1:*):void
            {
               pp.parent.removeChild(pp);
            });
         }
      }
      
      private function openSkillAsset(param1:*) : void
      {
         var _loc2_:SkillAssetWindow = new SkillAssetWindow(this.man,this.stage,0,0,"素材");
         _loc2_.setData(param1.data);
         _loc2_.setSize(400,600);
      }
      
      private function showSkill(param1:String) : void
      {
         var _loc4_:ScrollPane = null;
         var _loc3_:VBox = null;
         var _loc5_:Array = null;
         var _loc8_:int = 0;
         var _loc2_:Object = null;
         var _loc10_:int = 0;
         var _loc6_:int = ActionState.getStateByName(param1);
         trace(param1,_loc6_);
         var _loc7_:SkillConfigVO = this.toPlay(param1);
         if(_currSkillPane && _currSkillPane.parent)
         {
            _currSkillPane.parent.removeChild(_currSkillPane);
         }
         if(_loc7_)
         {
            _loc4_ = new ScrollPane(h);
            _loc4_.autoHideScrollBar = true;
            this._currSkillPane = _loc4_;
            _loc3_ = new VBox(_loc4_);
            _loc3_.width = 200;
            _loc5_ = [];
            for(var _loc9_ in _loc7_)
            {
            }
            _loc5_.push({
               "key":"id",
               "value":_loc7_.id
            });
            _loc5_.push({
               "key":"name",
               "value":_loc7_.name
            });
            _loc5_.push({
               "key":"param",
               "value":_loc7_.data
            });
            _loc5_.sortOn("key");
            _loc8_ = 0;
            while(_loc8_ < _loc5_.length)
            {
               if(_loc5_[_loc8_].key == "param")
               {
                  _loc2_ = _loc5_.splice(_loc8_,1)[0];
                  _loc5_.unshift(_loc2_);
                  break;
               }
               _loc8_++;
            }
            _loc10_ = 0;
            while(_loc10_ < _loc5_.length)
            {
               new SField(_loc5_[_loc10_].key,_loc5_[_loc10_].key,_loc5_[_loc10_].value,null,_loc7_,_loc3_);
               _loc10_++;
            }
            _loc3_.draw();
            _loc4_.height = Math.min(590,_loc3_.height + 20);
            _loc4_.width = Math.min(220,_loc3_.width + 20);
         }
      }
      
      private function onTest(param1:*) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Object = this.currSkc.data;
         if(!_loc2_)
         {
            _loc2_ = {"s":[]};
         }
         if(!_loc2_.s)
         {
            _loc2_.s = [];
         }
         _loc5_ = 0;
         while(_loc5_ < _loc2_.s.length)
         {
            _loc3_ = _loc2_.s[_loc5_];
            clearO(_loc3_);
            _loc5_++;
         }
         var _loc6_:String = JSON.stringify(_loc2_);
         System.setClipboard(_loc6_);
         var _loc4_:SkillConfigVO = this.toPlay(this._currAc);
      }
      
      private function clearO(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:Object = null;
         delete param1["__id"];
         for(var _loc4_:String in param1)
         {
            if(String(param1[_loc4_]) == "NaN")
            {
               delkey(param1,_loc4_);
            }
            else if(String(param1[_loc4_]) == "")
            {
               delkey(param1,_loc4_);
            }
            else if(param1[_loc4_] == null)
            {
               delkey(param1,_loc4_);
            }
            _loc3_ = typeof param1[_loc4_] == "boolean";
            if(_loc4_ == "targetMoveUseSpeed" && param1[_loc4_] == false)
            {
               delkey(param1,_loc4_);
            }
            _loc2_ = STypeConst.getField(_loc4_);
            if(_loc2_ && param1[_loc4_] == _loc2_.v)
            {
               delkey(param1,_loc4_);
            }
         }
         if(param1.hasOwnProperty("next") && typeof param1[_loc4_] == "object")
         {
            clearO(param1.next);
         }
         if(param1.hasOwnProperty("attackedNext"))
         {
            clearO(param1.attackedNext);
         }
      }
      
      private function delkey(param1:Object, param2:String) : void
      {
         if(param2 == "linkParentState")
         {
         }
         trace(param2);
         delete param1[param2];
      }
      
      private function toPlay(param1:String) : SkillConfigVO
      {
         var _loc2_:String = param1;
         trace("toPlay",param1,_loc2_);
         if(this.man)
         {
            if(_loc2_ == "idle")
            {
               this.man.ToIdle();
               return null;
            }
            this.man.ToAttack(_loc2_);
            currSkc = this.man.getSkillConfigVoByAnimationName(_loc2_);
         }
         else if(!currSkc)
         {
            currSkc = getTestSkc();
         }
         this._currAc = param1;
         return currSkc;
      }
      
      private function getTestSkc() : SkillConfigVO
      {
         var _loc1_:SkillConfigVO = null;
         _loc1_ = new SkillConfigVO();
         _loc1_.xml = <RECORD>
				<id>2181307</id>
				<name>九天玄女技能5-太极八卦</name>
				<type>1</type>
				<heartType />
				<sort>0</sort>
				<skillToward>0</skillToward>
				<skillScope>-1200,1200,-600,600</skillScope>
				<hitRangeType>0</hitRangeType>
				<hitStartFrame>0</hitStartFrame>
				<rangeFront>999</rangeFront>
				<rangeBehind>-999</rangeBehind>
				<subSkillID />
				<mpHurt>0</mpHurt>
				<skillDefault>1</skillDefault>
				<skillAdd>0</skillAdd>
				<horseSkillAdd>0</horseSkillAdd>
				<skillCountAdd>0</skillCountAdd>
				<alone>0</alone>
				<isAttOneMan>0</isAttOneMan>
				<attMax>1</attMax>
				<attInterval>0</attInterval>
				<circleSize />
				<circleTime />
				<moveFrame />
				<moveSpeed>0</moveSpeed>
				<moveTime>0</moveTime>
				<arrow>0</arrow>
				<assetLink />
				<shootFrame>-1</shootFrame>
				<shootSpeedX>0</shootSpeedX>
				<shootSpeedY>0</shootSpeedY>
				<gravity>0</gravity>
				<shootTime>-1</shootTime>
				<shootDisDelay>0</shootDisDelay>
				<shootThrough>1</shootThrough>
				<x>0</x>
				<y>0</y>
				<summonMonster />
				<summonCoord />
				<summonNumMax>-1</summonNumMax>
				<summonMonsterInherit>0</summonMonsterInherit>
				<buffId />
				<myBuff>46000301</myBuff>
				<summonBuff />
				<buffLevInterval />
				<myBuffLevInterval>1000</myBuffLevInterval>
				<summonBuffLevInterval />
				<attackedMoveDir>0</attackedMoveDir>
				<slowFrame />
				<shakeFrame />
				<mustShakeFrame />
				<hurtDelay>0</hurtDelay>
				<stiff>334</stiff>
				<targetMove>32,42</targetMove>
				<protectPoint>3334</protectPoint>
				<addXP>0</addXP>
				<consumeMP>0</consumeMP>
				<consumeXP>0</consumeXP>
				<cd>0</cd>
				<priority>0</priority>
				<resourceId />
				<hitSound />
				<monsterTalkId>-1</monsterTalkId>
				<talkProbability>1</talkProbability>
				<awakeningId />
				<description />
				<param></param>
				</RECORD>

				;
         _loc1_.param = "[{\"type\":\"teleport\",\"offsetX\":-50,\"offsetY\":0,\"shootFrame\":2},{\"type\":\"addBuff\",\"shootFrame\":0,\"buffIds\":[46000301,1003001]}]";
         return _loc1_;
      }
      
      override protected function onClose(param1:MouseEvent) : void
      {
         super.onClose(param1);
         this.destroy();
      }
      
      public function setMan(param1:CharEntity) : void
      {
         var v1:VBox;
         var lab:Label;
         var db:SButton;
         var v:VBox;
         var anam:Array;
         var ar:Array;
         var i:int;
         var n:String;
         var b:SButton;
         var _firstMonster:CharEntity = param1;
         if(!_firstMonster)
         {
            return;
         }
         this.man = _firstMonster;
         BehaviorManager.getIns().removeAIByEntity(this.man.gameObject.Id);
         _firstMonster.CanAI = false;
         if(_firstMonster.gameObject.getComponent(AIControl))
         {
            _firstMonster.gameObject.getComponent(AIControl).Destroy();
         }
         v1 = new VBox(h);
         lab = new Label(v1);
         lab.text = _firstMonster.manConfig.name;
         db = new SButton(v1,0,0,"朝向");
         db.addEventListener("click",this.ondirClick);
         v = new VBox(h);
         anam = ["attack1","attack2","attack3","attack4","attack5","skill1","skill2","skill3","skill4","skill5","skill6","protect"];
         ar = anam.concat();
         ar.sort();
         btns.length = 0;
         i = 0;
         while(i < ar.length)
         {
            n = ar[i];
            if(man.manConfig && man.manConfig.hasOwnProperty(n) && man.manConfig[n] || man.manConfig && man.manConfig.skills[n])
            {
               b = new SButton(v,0,0,ar[i],function(param1:*):*
               {
                  if(self.currSkillBtn)
                  {
                     self.currSkillBtn.selected = false;
                  }
                  self.showSkill(param1.target.data);
                  self.currSkillBtn = param1.target;
                  self.stage.focus = null;
               });
               b.toggle = true;
               b.data = n;
               btns.push(b);
            }
            i = i + 1;
         }
         n = "idle";
         b = new SButton(v,0,0,"idle",function(param1:*):*
         {
            if(self.currSkillBtn)
            {
               self.currSkillBtn.selected = false;
            }
            self.showSkill(param1.target.data);
            self.currSkillBtn = param1.target;
            self.stage.focus = null;
         });
         b.toggle = true;
         b.data = n;
         btns.push(b);
      }
      
      public function destroy() : void
      {
         if(this.parent)
         {
            this.parent.removeEventListener("openSkillParam",this.openSkillParam);
         }
         if(this.parent)
         {
            this.parent.removeEventListener("openSkillAsset",this.openSkillAsset);
         }
         if(this.parent)
         {
            this.parent.removeEventListener("onTest",this.onTest);
         }
         this.removeChildren();
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
   }
}

