package modules.basic
{
   import com.greensock.TweenMax;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetManager;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import controllers.ClickRoleHead;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.media.Sound;
   import flash.text.TextField;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.NumPageBar;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McCheckBox;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McProgressRectBar;
   import org.moon.sun.McTabBar;
   
   public class BasicView extends BasicSprite
   {
      
      protected var _ass:AssetManager = AssetManager.getIns();
      
      protected var mainPanel:MovieClip;
      
      protected var moduleName:String;
      
      protected var cover:Sprite;
      
      protected var removeCoverTime:int;
      
      protected var propMessage:PropMessage;
      
      protected var tipType:String = "backpack";
      
      protected var help:BasicHelp;
      
      protected var redPoints:Object = {};
      
      private var btns:Vector.<SimpleButton>;
      
      public function BasicView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc1_:DisplayObject = null;
         var _loc3_:DisplayObject = null;
         var _loc2_:DisplayObject = null;
         super.render();
         if(RecordUserManager.getIns().safeLev == 1)
         {
            if(mainPanel)
            {
               _loc1_ = mainPanel["btn_recharge"];
               _loc3_ = mainPanel["mcLight"];
               _loc2_ = mainPanel["btnLight"];
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               if(_loc3_)
               {
                  _loc3_.visible = false;
               }
               if(_loc2_)
               {
                  _loc2_.visible = false;
               }
            }
         }
      }
      
      protected function createMcButton(param1:String, param2:MovieClip = null, param3:String = null) : McButton
      {
         var _loc5_:MovieClip = null;
         if(param1 != null)
         {
            if(param2)
            {
               _loc5_ = param2.getChildByName(param1) as MovieClip;
            }
            else
            {
               _loc5_ = mainPanel[param1];
            }
         }
         else
         {
            _loc5_ = getMovieClip(param3);
            addChild(_loc5_);
         }
         var _loc4_:McButton = new McButton();
         _loc4_.buttonmc = _loc5_;
         addMcBtnEvent(_loc4_);
         return _loc4_;
      }
      
      protected function createMcMoreButton(param1:String, param2:MovieClip = null, param3:String = null, param4:Boolean = false) : McMoreButton
      {
         var _loc6_:MovieClip = null;
         var _loc5_:McMoreButton = null;
         if(param1 != null)
         {
            if(param2)
            {
               _loc6_ = param2[param1];
            }
            else
            {
               _loc6_ = mainPanel[param1];
            }
         }
         else
         {
            _loc6_ = getMovieClip(param3);
         }
         if(_loc6_)
         {
            _loc5_ = new McMoreButton();
            _loc5_.buttonmc = _loc6_;
            if(param4)
            {
               addMcBtnEventMouseUp(_loc5_);
            }
            else
            {
               addMcBtnEvent(_loc5_);
            }
            return _loc5_;
         }
         trace("error 找不到按钮，它的名字是" + param1);
         return null;
      }
      
      protected function removeMcBtnEvent(param1:McButton) : void
      {
         param1.removeEvent();
         param1.isButtonModel = false;
         param1.newRemoveEventListener("event-up",onMoonHandler);
         param1.newRemoveEventListener("event-down",onMoonHandler);
      }
      
      protected function addMcBtnEvent(param1:McButton) : void
      {
         param1.addEvent();
         param1.isButtonModel = true;
         param1.newAddEventListener("event-down",onMoonHandler);
      }
      
      protected function addMcBtnEventMouseUp(param1:McButton) : void
      {
         param1.addEvent();
         param1.isButtonModel = true;
         param1.newAddEventListener("event-up",onMoonHandler);
      }
      
      public function getMc(param1:String) : MovieClip
      {
         var _loc2_:MovieClip = mainPanel[param1];
         _loc2_.gotoAndStop(1);
         return _loc2_;
      }
      
      public function hide(param1:String) : void
      {
         mainPanel[param1] ? (mainPanel[param1].visible = false) : null;
      }
      
      public function show(param1:String) : void
      {
         mainPanel[param1] ? (mainPanel[param1].visible = true) : null;
      }
      
      public function hides(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            hide(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      public function shows(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            show(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      public function hideShows(param1:Array, param2:Boolean) : void
      {
         param2 ? shows(param1) : hides(param1);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainPanel[param1] as SimpleButton;
      }
      
      public function addBtnEventAll() : void
      {
         for each(var _loc1_:SimpleButton in this.simpleteButtons)
         {
            this.addBtnEventByName(_loc1_.name);
         }
      }
      
      public function removeBtnEventAll() : void
      {
         for each(var _loc1_:SimpleButton in this.simpleteButtons)
         {
            this.removeBtnEventByName(_loc1_.name);
         }
      }
      
      public function addBtnEventByName(param1:String, param2:MovieClip = null) : SimpleButton
      {
         var _loc3_:SimpleButton = null;
         param2 = param2 ? param2 : mainPanel;
         if(param2 && param2[param1])
         {
            _loc3_ = param2[param1] as SimpleButton;
            _loc3_.addEventListener("click",onBtnClick);
         }
         return _loc3_;
      }
      
      public function removeBtnEventByName(param1:String, param2:MovieClip = null) : void
      {
         var _loc3_:SimpleButton = null;
         param2 = param2 ? param2 : mainPanel;
         if(param2 && param2[param1])
         {
            _loc3_ = param2[param1] as SimpleButton;
            _loc3_.removeEventListener("click",onBtnClick);
         }
      }
      
      protected function onBtnClick(param1:MouseEvent) : void
      {
      }
      
      public function get simpleteButtons() : Vector.<SimpleButton>
      {
         var _loc2_:int = 0;
         var _loc1_:DisplayObject = null;
         if(btns == null && mainPanel != null)
         {
            btns = new Vector.<SimpleButton>();
            _loc2_ = 0;
            while(_loc2_ < mainPanel.numChildren)
            {
               _loc1_ = mainPanel.getChildAt(_loc2_);
               if(_loc1_ is SimpleButton)
               {
                  btns.push(_loc1_);
               }
               _loc2_++;
            }
         }
         return btns;
      }
      
      public function getMainPanel() : MovieClip
      {
         return mainPanel;
      }
      
      protected function onMoonHandler(param1:MoonEvent) : void
      {
      }
      
      public function getClass(param1:String) : Class
      {
         return _ass.getClass(moduleName,param1);
      }
      
      public function getClassByAssetName(param1:String, param2:String) : Class
      {
         return _ass.getClass(param2,param1);
      }
      
      public function getObject(param1:String) : Object
      {
         var _loc2_:Class = getClass(param1);
         return new _loc2_();
      }
      
      public function getSimpleButton(param1:String) : SimpleButton
      {
         var _loc2_:Class = getClass(param1);
         return new _loc2_();
      }
      
      public function getMovieClip(param1:String) : MovieClip
      {
         var _loc2_:Class = getClass(param1);
         return new _loc2_();
      }
      
      public function getSound(param1:String) : Sound
      {
         var _loc2_:Class = getClass(param1);
         return new _loc2_();
      }
      
      public function getBitmap(param1:String) : Bitmap
      {
         var _loc3_:Class = getClass(param1);
         var _loc2_:BitmapData = new _loc3_();
         return new Bitmap(_loc2_);
      }
      
      public function addMovieClipAt(param1:String, param2:int = 0) : MovieClip
      {
         var _loc3_:MovieClip = addMovieClip(param1);
         this.addChildAt(_loc3_,param2);
         return _loc3_;
      }
      
      public function addMovieClip(param1:String, param2:Number = 0, param3:Number = 0, param4:Sprite = null) : MovieClip
      {
         var _loc5_:MovieClip = getMovieClip(param1);
         _loc5_.x = param2;
         _loc5_.y = param3;
         if(param4)
         {
            param4.addChild(_loc5_);
         }
         else
         {
            this.addChild(_loc5_);
         }
         return _loc5_;
      }
      
      public function getMcTabBar(param1:Array, param2:MovieClip = null) : McTabBar
      {
         var _loc6_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc3_:McButton = null;
         if(param2 == null)
         {
            param2 = mainPanel;
         }
         var _loc5_:McTabBar = new McTabBar();
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param1[_loc6_] is String ? param2[param1[_loc6_]] : param1[_loc6_];
            if(_loc4_)
            {
               _loc3_ = new McButton();
               _loc3_.buttonmc = _loc4_;
               _loc5_.addMcItem(_loc3_);
            }
            else
            {
               trace("找不到" + param1[_loc6_]);
            }
            _loc6_++;
         }
         _loc5_.newAddEventListener("change",onTabbarChange);
         return _loc5_;
      }
      
      protected function onTabbarChange(param1:MoonEvent) : void
      {
      }
      
      public function getArrayMcTabBar(param1:Array) : McTabBar
      {
         var _loc5_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc2_:McButton = null;
         var _loc4_:McTabBar = new McTabBar();
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc3_ = param1[_loc5_];
            _loc2_ = new McButton();
            _loc2_.buttonmc = _loc3_;
            _loc4_.addMcItem(_loc2_);
            _loc5_++;
         }
         _loc4_.newAddEventListener("change",onTabbarChange);
         return _loc4_;
      }
      
      public function getNumMcTabBar(param1:int, param2:int, param3:int = 1) : McTabBar
      {
         var _loc4_:McTabBar = new McTabBar();
         _loc4_.addClassItem(MaterialManager.getIns().getClass("button_num_bg"),MaterialManager.getIns().getClass("button_num_icon"),Math.min(10,Math.max(1,param3)));
         this.addChild(_loc4_);
         _loc4_.setCenterMove(param1,param2);
         _loc4_.newAddEventListener("change",onNumTabBarHandler);
         return _loc4_;
      }
      
      protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
      }
      
      public function getMcProgress(param1:MovieClip) : McProgressBar
      {
         var _loc2_:McProgressBar = new McProgressBar();
         _loc2_.progressmc = param1;
         _loc2_.value = 0.5;
         return _loc2_;
      }
      
      public function getMcProgressRect(param1:MovieClip) : McProgressRectBar
      {
         var _loc2_:McProgressRectBar = new McProgressRectBar();
         _loc2_.progressmc = param1;
         _loc2_.value = 0.5;
         return _loc2_;
      }
      
      public function getNumPageBar(param1:int, param2:int) : NumPageBar
      {
         var _loc3_:Class = null;
         var _loc4_:MovieClip = null;
         var _loc5_:BasicButton = null;
         var _loc8_:int = 0;
         var _loc7_:NumPageBar = new NumPageBar();
         var _loc6_:Array = new Array("page_button_up","page_button_down");
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            _loc3_ = _ass.getClass("material",_loc6_[_loc8_]);
            _loc4_ = new _loc3_();
            _loc5_ = new BasicButton();
            _loc5_.setSkin("button-movieclip",_loc4_);
            _loc7_.addItem(_loc5_,_loc8_ + 1);
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < param1)
         {
            _loc3_ = _ass.getClass("material","page_button_num");
            _loc4_ = new _loc3_();
            _loc5_ = new BasicButton();
            _loc5_.setSkin("button-movieclip",_loc4_);
            _loc7_.addItem(_loc5_,3);
            _loc8_++;
         }
         this.addChild(_loc5_);
         _loc7_.addToContainer(param1,param2);
         return _loc7_;
      }
      
      public function addCover(param1:Number = -1) : void
      {
         removeCover();
         if(this.stage)
         {
            cover = new Sprite();
            cover.graphics.beginFill(0,0);
            cover.graphics.drawRect(0,0,this.stage.stageWidth,this.stage.stageHeight);
            this.addChild(cover);
            if(param1 > 0)
            {
               removeCoverTime = setTimeout(removeCover,param1 * 1000);
            }
         }
      }
      
      public function removeCover() : void
      {
         clearTimeout(removeCoverTime);
         if(cover)
         {
            this.removeChild(cover);
            cover = null;
         }
      }
      
      public function alert(param1:int = 0, param2:String = "") : void
      {
         var _loc3_:String = null;
         if(param1 > 0)
         {
            _loc3_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else
         {
            _loc3_ = param2;
         }
         CreateComponent.createAutoWarnBar(_loc3_);
      }
      
      public function againSure(param1:int = 0, param2:String = "", param3:Boolean = false, param4:Boolean = false, param5:Boolean = false, param6:String = "") : WarnBar
      {
         var _loc7_:String = null;
         if(param1 > 0)
         {
            _loc7_ = ItemVoManager.getIns().getTipsContentById(param1);
         }
         else
         {
            _loc7_ = param2;
         }
         var _loc8_:WarnBar = CreateComponent.createWarnBar(_loc7_,param1,param3,param4,param5);
         param6 && _loc8_.setTipHandler(param6);
         return _loc8_;
      }
      
      protected function createTextAddPanel(param1:TextField) : TextField
      {
         this.mainPanel.addChild(param1);
         return param1;
      }
      
      protected function createTextField(param1:int, param2:int, param3:int = 1, param4:int = 1, param5:String = "center", param6:int = 16, param7:uint = 6233605, param8:Boolean = false, param9:uint = 0, param10:String = "") : TextField
      {
         var _loc11_:TextField = TextManager.createTextField(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         _loc11_.text = param10;
         this.addChild(_loc11_);
         return _loc11_;
      }
      
      protected function createTitleText(param1:Number, param2:Number, param3:int, param4:String, param5:int = 0, param6:String = "center", param7:int = 18, param8:uint = 6233605, param9:Boolean = false, param10:uint = 0) : TextField
      {
         if(param5 > 0)
         {
            param4 = ItemVoManager.getIns().getTipsContentById(param5);
         }
         var _loc11_:TextField = TextManager.createTextField(param1,param2,param3,0,param6,param7,param8,param9,param10);
         _loc11_.htmlText = param4;
         this.addChild(_loc11_);
         return _loc11_;
      }
      
      protected function createInputTextField(param1:int, param2:int, param3:int, param4:int, param5:String = "none", param6:int = 14, param7:uint = 6233605, param8:Boolean = false, param9:uint = 0, param10:Boolean = true) : TextField
      {
         var _loc11_:TextField = TextManager.createInputTextField(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         this.addChild(_loc11_);
         return _loc11_;
      }
      
      protected function createtTitleTextMultiline(param1:int, param2:int, param3:int, param4:int, param5:String, param6:int = 0, param7:int = 14, param8:uint = 6233605, param9:Boolean = false, param10:uint = 0, param11:int = 4) : TextField
      {
         if(param6 > 0)
         {
            param5 = ItemVoManager.getIns().getTipsContentById(param6);
         }
         var _loc12_:TextField = TextManager.createTextMultiline(param1,param2,param3,param4,param7,param8,param9,param10,param11);
         _loc12_.htmlText = param5;
         this.addChild(_loc12_);
         return _loc12_;
      }
      
      protected function createPropBodyMessage(param1:int = 0, param2:int = 0, param3:int = 1, param4:int = 0, param5:Number = 0, param6:Number = 0, param7:int = 0) : PropMessage
      {
         var _loc8_:Array = ["min_body","min_body_circle"];
         var _loc9_:PropMessage = new PropMessage(MaterialManager.getIns().getClass(_loc8_[param7]),param3,param4,param5,param6);
         this.addChild(_loc9_);
         _loc9_.x = param1;
         _loc9_.y = param2;
         return _loc9_;
      }
      
      protected function createCirclePropBody(param1:PropMessage, param2:int, param3:int) : PropBody
      {
         var _loc4_:PropBody = param1.addPropBodyByClass(MaterialManager.getIns().getClass("min_body_circle"));
         _loc4_.setXY(param2,param3);
         return _loc4_;
      }
      
      protected function getMcCheckBox(param1:MovieClip, param2:String) : McCheckBox
      {
         var _loc3_:McCheckBox = new McCheckBox();
         _loc3_.buttonmc = param1;
         var _loc4_:TextField = TextManager.createTextField(30,0,50,25,"left",20);
         _loc4_.text = param2;
         param1.addChild(_loc4_);
         return _loc3_;
      }
      
      protected function hidePropBody(param1:PropMessage) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(param1.propBodys.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            param1.propBodys[_loc3_].visible = false;
            _loc3_++;
         }
      }
      
      protected function addPropBodyEvent(param1:PropMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            this.removePBEvent(_loc2_);
            this.addPBEvent(_loc2_);
            _loc4_++;
         }
      }
      
      protected function addPBEvent(param1:PropBody) : void
      {
         if(param1.prop)
         {
            param1.addEvent();
            param1.newAddEventListener("click",onMousePropHandler);
            param1.newAddEventListener("mouseOver",onMousePropHandler);
         }
      }
      
      protected function removePBEvent(param1:PropBody) : void
      {
         if(param1)
         {
            param1.removeEvent();
            param1.newRemoveEventListener("click",onMousePropHandler);
            param1.newRemoveEventListener("mouseOver",onMousePropHandler);
         }
      }
      
      protected function removePropBodyAll(param1:PropMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            this.removePBEvent(_loc2_);
            if(_loc2_.icon && _loc2_.icon as TextField)
            {
               _loc2_.icon.visible = true;
            }
            _loc4_++;
         }
         param1.removePropAll();
      }
      
      protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop)
         {
            if(param1.type == "mouseOver")
            {
               showTipsManager(_loc2_);
            }
            else if(param1.type == "click")
            {
               onClickPropHandler(_loc2_);
            }
         }
      }
      
      protected function onClickPropHandler(param1:PropBody) : void
      {
      }
      
      protected function showTipsManager(param1:PropBody) : void
      {
         TipsManager.getIns().ShowPropTips(param1.prop,param1,tipType);
      }
      
      public function btnIsMouseEnabled(param1:SimpleButton, param2:Boolean) : void
      {
         if(param1.mouseEnabled != param2)
         {
            imageIsGray(param1,!param2);
            param1.mouseEnabled = param2;
         }
      }
      
      public function setBtnEnabledByTime(param1:*, param2:Number = 1000) : void
      {
         var btn:* = param1;
         var time:Number = param2;
         if(btn is String)
         {
            btn = this.getBtn(btn);
         }
         btn.mouseEnabled = false;
         setTimeout(function():void
         {
            if(btn)
            {
               btn.mouseEnabled = true;
            }
         },time);
      }
      
      public function setModuleName(param1:String) : void
      {
         moduleName = param1;
         initModuleName();
      }
      
      protected function initModuleName() : void
      {
      }
      
      protected function get userVo() : UserVO
      {
         if(ClickRoleHead.userVo == null)
         {
            return UserModelManager.getIns().playerUserVo1;
         }
         return ClickRoleHead.userVo;
      }
      
      protected function get hasP2() : Boolean
      {
         return UserModelManager.getIns().playerUserVo2 != null;
      }
      
      protected function setPosition(param1:Number, param2:Number) : void
      {
         this.x = param1;
         this.y = param2;
      }
      
      public function getItemIsEnoughById(param1:int) : Boolean
      {
         var _loc6_:int = 0;
         var _loc5_:PropBody = null;
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < propMessage.propBodys.length)
         {
            _loc5_ = propMessage.propBodys[_loc6_];
            if(_loc5_.prop.ID == param1)
            {
               _loc3_ = _loc5_.getNumTxtString().split("/");
               _loc2_ = int(_loc3_[0]);
               _loc4_ = int(_loc3_[1]);
               if(_loc2_ < _loc4_)
               {
                  fastBuyItem({
                     "itemId":_loc5_.prop.ID,
                     "totalNum":_loc4_,
                     "backFun":backBuy,
                     "params":[_loc5_.prop.ID,_loc4_]
                  });
                  return false;
               }
            }
            _loc6_++;
         }
         return true;
      }
      
      public function get itemIsEnough() : Boolean
      {
         var _loc5_:int = 0;
         var _loc4_:PropBody = null;
         var _loc2_:Array = null;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < propMessage.propBodys.length)
         {
            _loc4_ = propMessage.propBodys[_loc5_];
            if(_loc4_.visible)
            {
               _loc2_ = _loc4_.getNumTxtString().split("/");
               _loc1_ = int(_loc2_[0]);
               _loc3_ = int(_loc2_[1]);
               if(_loc1_ < _loc3_)
               {
                  fastBuyItem({
                     "itemId":_loc4_.prop.ID,
                     "totalNum":_loc3_,
                     "backFun":backBuy,
                     "params":[_loc4_.prop.ID,_loc3_]
                  });
                  return false;
               }
            }
            _loc5_++;
         }
         return true;
      }
      
      protected function backBuy(param1:int, param2:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:PropBody = null;
         var _loc3_:ConsumeVo = null;
         _loc5_ = 0;
         while(_loc5_ < propMessage.propBodys.length)
         {
            _loc4_ = propMessage.propBodys[_loc5_];
            if(_loc4_.visible && _loc4_.prop)
            {
               if(_loc4_.prop.ID == param1)
               {
                  _loc3_ = ConsumeManager.getIns().getConsumeVoById(param1,param2);
                  _loc4_.addFenShu(_loc3_.numFormat,_loc3_.colorItem);
               }
            }
            _loc5_++;
         }
      }
      
      public function fastBuyItem(param1:Object) : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_FAST_BUY_ITEM",param1);
      }
      
      public function getHasEmptyBag(param1:Array) : Boolean
      {
         var _loc2_:String = BagModelManager.getIns().getHasEmptyByItemIds(param1);
         if(_loc2_ == "")
         {
            return true;
         }
         alert(0,_loc2_);
         return false;
      }
      
      public function setSamePos(param1:DisplayObject, param2:DisplayObject, param3:Number = 0, param4:Number = 0) : void
      {
         param1.x = param2.x + param3;
         param1.y = param2.y + param4;
      }
      
      public function getBagItemNum(param1:int) : int
      {
         return BagModelManager.getIns().getUseItemNumById(param1);
      }
      
      public function getModuleName() : String
      {
         return moduleName;
      }
      
      public function getPropMessage() : PropMessage
      {
         return propMessage;
      }
      
      protected function setInitDataUpdate(param1:Object) : void
      {
      }
      
      public function setInitDataHandler(param1:Object = null) : void
      {
         if(isActivity)
         {
            setInitDataUpdate(param1);
         }
         else
         {
            TweenMax.delayedCall(0.1,setInitDataHandler,[param1]);
         }
      }
      
      public function addItem(param1:DisplayObject) : void
      {
         mainPanel.addChild(param1);
      }
      
      public function addItemAt(param1:DisplayObject, param2:int = 0) : void
      {
         mainPanel.addChildAt(param1,param2);
      }
      
      public function redPointUpdate(param1:DisplayObject, param2:Boolean, param3:int = 0, param4:int = 0, param5:Object = null) : void
      {
         var _loc6_:DisplayObject = redPoints[param1.name];
         if(!_loc6_)
         {
            _loc6_ = Unify.redSprite;
            if(param5)
            {
               if(param5.scale)
               {
                  _loc6_.scaleX = _loc6_.scaleY = param5.scale;
               }
            }
            param1.parent.addChild(_loc6_);
            _loc6_.x = param1.x + param3;
            _loc6_.y = param1.y + param4;
            redPoints[param1.name] = _loc6_;
         }
         _loc6_.visible = param2;
      }
      
      override public function dispose() : void
      {
         clearTimeout(removeCoverTime);
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            propMessage.removeFromParent(true);
            propMessage = null;
         }
         if(help)
         {
            help.dispose();
            help = null;
         }
         if(btns)
         {
            this.removeBtnEventAll();
            btns = null;
         }
         super.dispose();
         mainPanel = null;
      }
   }
}

