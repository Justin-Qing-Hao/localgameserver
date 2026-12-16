package modules.signinMonth
{
   import com.ywxgame.models.manager.SigninMonthManager;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.text.TextField;
   import localsignin.MonthBridge;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.vo.module.SigninMonthVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.ResigninView;
   import modules.utils.Unify;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McTabBar;
   
   public class SigninMonthModule extends BasicModule
   {
      
      private var items:Array = [];
      
      private var tabbar:McTabBar;
      
      private var progress:McProgressBar;
      
      private var txtDay:TextField;
      
      private var txtWeek:TextField;
      
      private var txtTotal:TextField;
      
      private var txtTip:TextField;
      
      private var year:String;
      
      private var month:String;
      
      private var activeExalt:MovieClip;
      
      private var lock:MovieClip;
      
      private var btnExalt:SimpleButton;
      
      private var currItem:SigninItem;
      
      private var resign:ResigninView;
      
      private var reds:Array = [];
      
      private var getIcons:Array = [];
      
      private var lingqu:MovieClip;
      
      public function SigninMonthModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         SigninMonthManager.getIns().initDate();
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         activeExalt = mainPanel["activeExalt"];
         btnExalt = mainPanel["btnExalt"];
         lock = mainPanel["lock"];
         lingqu = this.getMc("lingqu");
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1028);
         this.initOther();
         this.createTabbar();
         this.setCurrentDay(SigninMonthManager.getIns().currentDayId);
         this.addChild(lock);
      }
      
      private function createTabbar() : void
      {
         var _loc6_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc5_:TextField = null;
         var _loc2_:Array = SigninMonthManager.getIns().signinNames;
         var _loc7_:Array = [];
         var _loc3_:int = int(_loc2_.length);
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc1_ = this.addMovieClip("tabbarBtn");
            _loc5_ = this.createTextField(22,11,76,28,"center",20);
            _loc1_.addChild(_loc5_);
            _loc5_.text = _loc2_[_loc6_];
            _loc7_.push(_loc1_);
            _loc6_++;
         }
         Unify.displayRank(_loc7_,_loc3_,0,0,108,90);
         tabbar = this.getMcTabBar(_loc7_);
         tabbar.tabbarIndex = SigninMonthManager.getIns().tabbarIndex;
         var _loc4_:Array = SigninMonthManager.getIns().helpIds;
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            if(!MonthBridge.openMonth(_loc4_[_loc6_]))
            {
               if(_loc6_ == 0)
               {
                  tabbar.buttonmcs[0].visible = false;
               }
            }
            _loc6_++;
         }
         if(!tabbar.buttonmcs[0].visible)
         {
            tabbar.buttonmcs[1].x = tabbar.buttonmcs[0].x;
            tabbar.tabbarIndex = 1;
         }
      }
      
      private function createItem(param1:int = 0) : void
      {
         var _loc7_:int = 0;
         var _loc5_:SigninItem = null;
         _loc7_ = 0;
         while(_loc7_ < items.length)
         {
            _loc5_ = items[_loc7_];
            _loc5_.newRemoveEventListener("event-click",onClickItem);
            _loc5_.removeFromParent(true);
            _loc7_++;
         }
         items.length = 0;
         var _loc3_:Array = [35,42];
         var _loc6_:Array = [49,45];
         var _loc4_:int = int(_loc6_[param1]);
         var _loc2_:int = int(_loc3_[param1]);
         _loc7_ = 0;
         while(_loc7_ < _loc2_)
         {
            _loc5_ = new SigninItem(this.moduleName);
            _loc5_.newAddEventListener("event-click",onClickItem);
            _loc5_.getMainPanel().height = _loc4_;
            this.addChild(_loc5_);
            items.push(_loc5_);
            _loc7_++;
         }
         if(param1 == 0)
         {
            Unify.displayRank(items,7,5,5,115,173);
         }
         else
         {
            Unify.displayRank(items,7,5,1,115,170);
         }
      }
      
      private function onClickItem(param1:MoonEvent) : void
      {
         var _loc3_:SigninItem = param1.currentTarget as SigninItem;
         currItem = _loc3_;
         this.setCurrentDay(_loc3_.day);
         var _loc2_:Date = new Date(Number(_loc3_.day.substr(0,4)),Number(_loc3_.day.substr(4,2)) - 1,Number(_loc3_.day.substr(6,2)));
         this.updateWeek(_loc2_.getTime());
      }
      
      private function updateWeek(param1:Number) : void
      {
         var _loc2_:Array = DateModelManager.getIns().getTimeFormt({
            "time":param1,
            "dateNum":-2,
            "weekType":2
         });
         txtDay.text = _loc2_[0];
         txtWeek.text = _loc2_[2];
      }
      
      private function setCurrentDay(param1:String) : void
      {
         var _loc7_:int = 0;
         var _loc5_:Boolean = false;
         var _loc4_:String = null;
         this.removePropBodyAll(propMessage);
         var _loc8_:SigninMonthVo = Unify.vo(param1,"SigninMonth");
         var _loc3_:Array = ["btnSignin","btnResignin","lingqu"];
         if(!_loc8_)
         {
            this.hides(_loc3_);
            return;
         }
         var _loc2_:Array = [_loc8_.subType,_loc8_.subType_zhizun];
         var _loc6_:Array = [_loc8_.count,_loc8_.count_zhizun];
         _loc7_ = 0;
         while(_loc7_ < 2)
         {
            propMessage.propBodys[_loc7_].addPropByItemVo(new ItemVo(_loc2_[_loc7_],_loc6_[_loc7_]));
            _loc7_++;
         }
         this.addPropBodyEvent(propMessage);
         if(SigninMonthManager.getIns().getSigninId().toString() == param1.substr(0,6))
         {
            _loc5_ = SigninMonthManager.getIns().isSigninByDay(param1);
            this.hides(_loc3_);
            if(_loc5_)
            {
               this.show("lingqu");
               if(SigninMonthManager.getIns().isExalt)
               {
                  lingqu.x = 697;
                  lingqu.y = 345;
               }
               else
               {
                  lingqu.x = 650;
                  lingqu.y = 326;
               }
            }
            else
            {
               _loc4_ = SigninMonthManager.getIns().currentDayId;
               if(Number(param1) < Number(_loc4_))
               {
                  this.show("btnResignin");
               }
               else if(param1 == _loc4_)
               {
                  this.show("btnSignin");
                  this.buttonIsGray(this.getBtn("btnSignin"),false);
               }
               else
               {
                  this.show("btnSignin");
                  this.buttonIsGray(this.getBtn("btnSignin"),true);
               }
            }
         }
         _loc7_ = 0;
         while(_loc7_ < items.length)
         {
            items[_loc7_].select.visible = false;
            _loc7_++;
         }
         if(currItem)
         {
            currItem.select.visible = true;
         }
      }
      
      private function initOther() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Object = null;
         var _loc2_:Bitmap = null;
         progress = this.getMcProgress(mainPanel["progress"]);
         progress.value = 0;
         txtTip = this.createTitleText(241,544,458,"",1,"center",18,16777215,true);
         this.propMessage = this.createPropBodyMessage(658,257,2,2,34,34);
         txtDay = this.createTextField(650,124,173,34,"center",25,16761928,true,5777664);
         txtWeek = this.createTextField(650,169,173,34,"center",25,16761928,true,5777664);
         txtTotal = this.createTextField(120,496,91,63,"center",50,8807238,true,5777664);
         this.updateWeek(GameData.serverTime);
         year = DateModelManager.getIns().getFullDateTime(GameData.serverTime).split("年")[0];
         resign = new ResigninView();
         resign.shopType = 4;
         resign.newAddEventListener("event-click",onResign);
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc1_ = mainPanel["btnReward" + _loc3_];
            _loc2_ = this.getBitmap("getIcon");
            _loc2_.x = _loc1_.x - 4;
            _loc2_.y = _loc1_.y + 14;
            getIcons.push(_loc2_);
            this.addChild(_loc2_);
            _loc3_++;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = tabbar.tabbarIndex;
         trace("index",_loc2_);
         SigninMonthManager.getIns().setSigninId(_loc2_);
         var _loc4_:Number = MonthBridge.year(SigninMonthManager.getIns().getSigninId());
         var _loc3_:Number = MonthBridge.month(SigninMonthManager.getIns().getSigninId());
         month = DateModelManager.getIns().numberFormat(_loc3_);
         this.setSigninData(_loc4_,_loc3_);
         txtTip.text = SigninMonthManager.getIns().helpVo.tips1;
         progress.progressmc.txtEnd.text = SigninMonthManager.getIns().helpVo.totalDayNum.split(";")[3];
      }
      
      protected function setSigninData(param1:Number, param2:Number) : void
      {
         var _loc11_:int = 0;
         var _loc7_:SigninItem = null;
         var _loc9_:Number = param2 - 1;
         var _loc12_:Number = (new Date(param1,_loc9_).getDay() + 6) % 7 + 1;
         var _loc5_:Number = new Date(param1,param2,0).getDate();
         trace(param1,param2,_loc12_,_loc5_);
         var _loc3_:Number = _loc5_ - (7 - _loc12_ + 1);
         var _loc8_:Number = Math.floor(_loc3_ / 7);
         var _loc6_:Number = _loc3_ % 7;
         var _loc10_:int = 0;
         if(_loc8_ == 4 && _loc6_ > 0)
         {
            _loc10_ = 1;
         }
         this.createItem(_loc10_);
         Unify.show(this.items);
         _loc11_ = 0;
         while(_loc11_ < _loc12_ - 1)
         {
            this.items[_loc11_].visible = false;
            _loc11_++;
         }
         _loc11_ = _loc12_ + _loc5_ - 1;
         while(_loc11_ < this.items.length)
         {
            this.items[_loc11_].visible = false;
            _loc11_++;
         }
         var _loc4_:int = 1;
         _loc11_ = 0;
         while(_loc11_ < this.items.length)
         {
            _loc7_ = this.items[_loc11_];
            if(_loc7_.visible)
            {
               _loc7_.initNum(_loc4_);
               if(new Date(param1,_loc9_,_loc4_).getDay() == 0)
               {
                  _loc7_.setSunday();
               }
               if(_loc7_.day == SigninMonthManager.getIns().currentDayId)
               {
                  currItem = _loc7_;
               }
               _loc4_++;
            }
            _loc11_++;
         }
         this.update();
      }
      
      public function showResign() : void
      {
         this.addChild(resign);
         resign.setData(currItem.currVo);
      }
      
      protected function onResign(param1:Object) : void
      {
         resign.removeFromParent();
         var _loc2_:Object = {
            "id":currItem.currVo.id,
            "type":param1.data
         };
         this.newDispatchEvent("event-click",_loc2_);
      }
      
      public function update() : void
      {
         var _loc8_:int = 0;
         var _loc5_:SimpleButton = null;
         var _loc7_:Number = NaN;
         var _loc1_:String = null;
         var _loc4_:Sprite = null;
         var _loc3_:Number = SigninMonthManager.getIns().signinTotal;
         this.txtTotal.text = String(_loc3_);
         progress.progressmc.gotoAndStop(_loc3_ + 1);
         if(currItem)
         {
            currItem.update();
            this.setCurrentDay(currItem.day);
         }
         _loc8_ = 0;
         while(_loc8_ < reds.length)
         {
            this.removeChild(reds[_loc8_]);
            _loc8_++;
         }
         reds.length = 0;
         var _loc2_:Array = SigninMonthManager.getIns().helpVo.totalDayNum.split(";");
         Unify.hide(getIcons);
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc5_ = this.getBtn("btnReward" + _loc8_);
            _loc7_ = Number(_loc2_[_loc8_]);
            _loc1_ = SigninMonthManager.getIns().getSigninId() + "_" + _loc7_;
            if(SigninMonthManager.getIns().isCanReward(_loc1_,_loc7_))
            {
               _loc4_ = BasicUI.getCircle(5,16711680,5,5);
               this.addChild(_loc4_);
               _loc4_.x = _loc5_.x;
               _loc4_.y = _loc5_.y;
               reds.push(_loc4_);
            }
            if(SigninMonthManager.getIns().isGetReward(_loc1_))
            {
               getIcons[_loc8_].visible = true;
            }
            _loc8_++;
         }
         var _loc6_:Boolean = SigninMonthManager.getIns().isExalt;
         activeExalt.visible = _loc6_;
         lock.visible = !_loc6_;
         btnExalt.visible = !_loc6_;
         this.btnExalt.visible = false;
      }
      
      public function get selectDay() : String
      {
         return currItem.day;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.SigninMonthManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.SigninMonthVo;
import modules.basic.BasicView;
import modules.utils.Unify;

class SigninItem extends BasicView
{
   
   private var bg:MovieClip;
   
   private var yiqian:MovieClip;
   
   private var buqian:MovieClip;
   
   private var sunday:MovieClip;
   
   public var select:MovieClip;
   
   private var btn:SimpleButton;
   
   private var txt:TextField;
   
   private var array:Array = [];
   
   private var value:Boolean;
   
   private var _day:String;
   
   private var vo:SigninMonthVo;
   
   public function SigninItem(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("signinItem");
      this.bg = this.getMc("bg");
      this.yiqian = this.getMc("yiqian");
      this.buqian = this.getMc("buqian");
      this.sunday = this.getMc("sunday");
      this.select = this.getMc("select");
      this.btn = this.getBtn("btn");
      this.txt = mainPanel["txt"];
      this.addBtnEventByName("btn");
      array.push(bg,yiqian,buqian,btn,txt,sunday,select);
   }
   
   public function initNum(param1:int) : void
   {
      txt.text = String(param1);
      Unify.hide(array);
      Unify.show(txt,btn);
      _day = SigninMonthManager.getIns().getSigninId() + "" + DateModelManager.getIns().numberFormat(param1);
      var _loc2_:String = SigninMonthManager.getIns().currentDayId;
      if(Number(_day) <= Number(_loc2_))
      {
         bg.visible = true;
         bg.gotoAndStop(1);
         if(_day == _loc2_)
         {
            bg.gotoAndStop(2);
            onBtnClick(null);
         }
      }
      vo = Unify.vo(_day,"SigninMonth");
      this.showResignin();
   }
   
   public function get count() : int
   {
      return Number(txt.text);
   }
   
   public function get day() : String
   {
      return _day;
   }
   
   public function setSunday() : void
   {
      sunday.visible = true;
   }
   
   public function showResignin() : void
   {
      var _loc1_:String = SigninMonthManager.getIns().currentDayId;
      var _loc2_:Boolean = SigninMonthManager.getIns().isSigninByDay(day);
      yiqian.visible = _loc2_;
      if(Number(day) < Number(_loc1_))
      {
         buqian.visible = !_loc2_;
      }
   }
   
   public function update() : void
   {
      showResignin();
   }
   
   public function get currVo() : SigninMonthVo
   {
      return vo;
   }
   
   override public function set visible(param1:Boolean) : void
   {
      this.value = param1;
      param1 ? Unify.show(array) : Unify.hide(array);
   }
   
   override public function get visible() : Boolean
   {
      return value;
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",count);
   }
   
   override public function removeFromParent(param1:Boolean = false) : void
   {
      this.removeBtnEventByName("btn");
      super.removeFromParent(param1);
   }
}
