package org.moon
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import models.vo.module.ItemVoManager;
   import modules.utils.MaterialManager;
   import org.moon.basic.BasicBar;
   import org.moon.basic.BasicButton;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.utils.NameList;
   import org.moon.utils.Scale9Image;
   
   public class WarnBar extends BasicBar
   {
      
      public static const CANCEL:String = "cancel";
      
      public static const SURE:String = "sure";
      
      protected var buttonCancel:BasicButton;
      
      protected var buttonSure:BasicButton;
      
      protected var _barWidth:int = 250;
      
      protected var _barHeight:int = 180;
      
      protected var text:TextField;
      
      protected var tips:TextField;
      
      protected var input:TextField;
      
      protected var mcCheckBox:MovieClip;
      
      public var sureContent:String = "";
      
      public var backFunction:Function;
      
      public var cancelFunction:Function;
      
      public var isShowTips:Boolean;
      
      public var isShowTick:Boolean;
      
      public var isTick:Boolean;
      
      private var txtTime:TextField;
      
      private var timer:Timer;
      
      private var time:int;
      
      public function WarnBar()
      {
         super();
         modelType = "warn";
         addScreenWall();
         initSkin();
      }
      
      private function initSkin() : void
      {
         text = TextManager.createTextField(0,0,140,40,"center",21);
         tips = TextManager.createTextField(0,0,140,40,"center",18,12156519);
         buttonCancel = new BasicButton();
         buttonSure = new BasicButton();
         buttonDic["cancel"] = buttonCancel;
         buttonDic["sure"] = buttonSure;
         buttons.push(buttonSure,buttonCancel);
      }
      
      override public function setSkin(param1:String, param2:Object, param3:Object = null) : void
      {
         super.setSkin(param1,param2,param3);
         if(param1 == "warn-background")
         {
            setBackground(param2,param3);
         }
      }
      
      override protected function render() : void
      {
         var _loc6_:Object = null;
         if(buttonCancel.hasSkinData == false)
         {
            for(var _loc1_:String in NameList.list)
            {
               if(_loc1_ == "model-warn")
               {
                  for(var _loc4_:String in NameList.list[_loc1_])
                  {
                     if(_loc4_.split("-")[1] == "background")
                     {
                        _loc6_ = NameList.list[_loc1_][_loc4_];
                        setBackground(_loc6_,NameList.param[_loc1_][_loc4_]);
                     }
                     else
                     {
                        setSkin(_loc4_,NameList.list[_loc1_][_loc4_],NameList.param[_loc1_][_loc4_]);
                     }
                  }
                  break;
               }
            }
         }
         buttonCancel.name = "cancel";
         buttonSure.name = "sure";
         this.addChild(background);
         this.addChild(text);
         background.width = _barWidth;
         background.height = _barHeight;
         text.x = background.width - text.width >> 1;
         text.y = 40;
         var _loc8_:int = 0;
         var _loc3_:Number = background.width >> 1;
         var _loc7_:Number = this.stage.stageWidth - background.width >> 1;
         var _loc5_:Number = this.stage.stageHeight - background.height >> 1;
         for each(var _loc2_:BasicButton in buttons)
         {
            this.addChild(_loc2_);
            _loc2_.x = (_loc3_ - _loc2_.width) / 2 + _loc3_ * _loc8_++;
            _loc2_.y = _barHeight - _loc2_.height - 40;
            _loc2_.newAddEventListener("event-click",onMouseHandler);
            _loc2_.x += _loc7_;
            _loc2_.y += _loc5_;
         }
         background.x += _loc7_;
         background.y += _loc5_;
         text.x += _loc7_;
         text.y += _loc5_;
         if(isShowTips)
         {
            setTipsPoint();
         }
         if(isShowTick)
         {
            setTick();
         }
         super.render();
      }
      
      public function setSureSkin(param1:MovieClip) : void
      {
         var _loc2_:DisplayObjectContainer = this.buttonSure.buttonmc.parent;
         if(_loc2_)
         {
            param1.x = this.buttonSure.buttonmc.x;
            param1.y = this.buttonSure.buttonmc.y;
            _loc2_.removeChild(this.buttonSure.buttonmc);
            _loc2_.addChild(param1);
            this.buttonSure.buttonmc = param1;
         }
      }
      
      protected function setTipsPoint() : void
      {
         this.addChild(tips);
         tips.text = "适度娱乐，理性消费";
         tips.x = text.x + (text.width - tips.width) / 2;
         tips.y = text.y + text.height;
      }
      
      protected function setTick() : void
      {
         this.addChild(tips);
         tips.text = ItemVoManager.getIns().getTipsContentById(332);
         tips.x = text.x + (text.width - tips.width) / 2;
         tips.y = text.y + text.height;
         mcCheckBox = MaterialManager.getIns().getMovieClip("check_box");
         mcCheckBox.stop();
         mcCheckBox.buttonMode = true;
         mcCheckBox.addEventListener("click",onMoonHandler);
         this.addChild(mcCheckBox);
         mcCheckBox.x = tips.x - 26;
         mcCheckBox.y = tips.y;
      }
      
      public function setTipHandler(param1:String) : void
      {
         this.addChild(tips);
         tips.text = param1;
         tips.x = text.x + (text.width - tips.width) / 2 + 10;
         tips.y = text.y + text.height;
         mcCheckBox = MaterialManager.getIns().getMovieClip("check_box");
         mcCheckBox.stop();
         mcCheckBox.buttonMode = true;
         mcCheckBox.addEventListener("click",onMoonHandler);
         this.addChild(mcCheckBox);
         mcCheckBox.x = tips.x - 26;
         mcCheckBox.y = tips.y;
         if(_barWidth < 320)
         {
            _barWidth = 320;
         }
      }
      
      private function onMoonHandler(param1:MouseEvent) : void
      {
         mcCheckBox.gotoAndStop(3 - mcCheckBox.currentFrame);
         isTick = mcCheckBox.currentFrame == 2;
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:BasicButton = param1.currentTarget as BasicButton;
         if(_loc2_.name == "cancel")
         {
            this.newDispatchEvent("cancel");
            callBackCancel();
         }
         else if(sureContent == "")
         {
            this.newDispatchEvent("sure");
            callBack();
         }
         else
         {
            if(sureContent != input.text)
            {
               return;
            }
            this.newDispatchEvent("sure");
            callBack();
         }
         this.removeFromParent(true);
      }
      
      private function callBack() : void
      {
         if(Boolean(backFunction))
         {
            backFunction();
         }
      }
      
      private function callBackCancel() : void
      {
         if(Boolean(cancelFunction))
         {
            cancelFunction();
         }
      }
      
      public function set label(param1:String) : void
      {
         text.multiline = true;
         text.autoSize = "center";
         text.htmlText = param1;
         if(_barWidth < text.width)
         {
            _barWidth = text.width + 60;
         }
         if(text.height > 80)
         {
            _barHeight = text.height + 120;
         }
         if(_barWidth < 260)
         {
            _barWidth = 280;
         }
      }
      
      override public function setSize(param1:Number = -1, param2:Number = -1) : void
      {
         _barWidth = param1;
         _barHeight = param2;
         background.width = param1;
         background.height = param2;
         background.x = this.stage.stageWidth - background.width >> 1;
         background.y = this.stage.stageHeight - background.height >> 1;
         text.y = background.x - 30;
      }
      
      public function setInput(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc6_:Scale9Image = new Scale9Image(MaterialManager.getIns().getBitmap("input_bg"));
         this.addChild(_loc6_);
         _loc6_.x = param1;
         _loc6_.y = param2;
         _loc6_.width = param3;
         _loc6_.height = param4;
         input = TextManager.createTextField(param1 + 10,param2 + 5,param3,35,"none",20);
         input.selectable = true;
         input.mouseEnabled = true;
         input.type = "input";
         input.maxChars = 4;
         input.addEventListener("change",onChange);
         this.addChild(input);
         buttonSure.buttonIsEnabled(false);
         for each(var _loc5_:BasicButton in buttons)
         {
            _loc5_.y = _loc6_.y + 60;
         }
      }
      
      public function getButtonCancel() : BasicButton
      {
         return buttonCancel;
      }
      
      public function getButtonSure() : BasicButton
      {
         return buttonSure;
      }
      
      public function onlyShowSureBtn() : void
      {
         buttonCancel.visible = false;
         buttonSure.x = (940 - buttonSure.width) / 2;
      }
      
      public function changeLayout(param1:Object) : void
      {
         if(param1.w)
         {
            background.width = param1.w;
            background.x = this.stage.stageWidth - background.width >> 1;
         }
         if(param1.h)
         {
            background.height = param1.h;
            background.y = this.stage.stageHeight - background.height >> 1;
         }
         if(param1.sy)
         {
            buttonSure.y += param1.sy;
         }
      }
      
      private function onChange(param1:Event) : void
      {
         if(input.text == sureContent)
         {
            buttonSure.buttonIsEnabled(true);
         }
         else
         {
            buttonSure.buttonIsEnabled(false);
         }
      }
      
      private function addScreenWall() : void
      {
         var _loc1_:Sprite = BasicUI.getRect(940,590);
         _loc1_.alpha = 0;
         this.addChild(_loc1_);
      }
      
      public function setDownTime(param1:int) : void
      {
         this.time = param1;
         txtTime = TextManager.createTextField(0,0,100,20,"left");
         txtTime.text = "(" + param1 + "" + ")";
         timer = new Timer(1000,param1);
         timer.addEventListener("timer",onTimer);
         timer.start();
         if(buttonCancel)
         {
            txtTime.x = buttonCancel.x + buttonCancel.width - txtTime.width - 4;
            txtTime.y = buttonCancel.y + 7;
            this.addChild(txtTime);
         }
      }
      
      protected function onTimer(param1:TimerEvent) : void
      {
         time = time - 1;
         txtTime.text = "(" + time + "" + ")";
         if(time == 0)
         {
            timer.removeEventListener("timer",onTimer);
            this.newDispatchEvent("cancel");
            callBackCancel();
            this.removeFromParent(true);
         }
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         if(buttons)
         {
            _loc1_ = 0;
            while(_loc1_ < buttons.length)
            {
               buttons[_loc1_].newRemoveEventListener("event-click",onMouseHandler);
               buttons[_loc1_].dispose();
               buttons[_loc1_] = null;
               _loc1_++;
            }
            buttons.length = 0;
            buttons = null;
         }
         if(input)
         {
            input.removeEventListener("change",onChange);
            input = null;
         }
         if(timer)
         {
            timer.removeEventListener("timer",onTimer);
            timer = null;
            if(this.contains(txtTime))
            {
               this.removeChild(txtTime);
            }
            txtTime = null;
         }
         super.dispose();
         text = null;
         background = null;
      }
   }
}

