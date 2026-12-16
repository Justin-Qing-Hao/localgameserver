package modules.teacherStudent.view.myBasic
{
   import com.ywxgame.models.manager.PersonalShowManager;
   import com.ywxgame.models.manager.TSManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import modules.utils.MenuManager;
   import modules.utils.RoleDisplay;
   import modules.utils.Unify;
   import org.moon.InputText;
   import org.moon.TipsManager;
   
   public class TeacherView extends BasicView
   {
      
      protected var txtName:TextField;
      
      protected var txtLevel:TextField;
      
      protected var txtPower:TextField;
      
      protected var txtStudent:TextField;
      
      protected var txtLiking:TextField;
      
      protected var txtLogin:TextField;
      
      protected var txtNotice:InputText;
      
      protected var txtFontNum:TextField;
      
      protected var container:MovieClip;
      
      protected var roleDisplay:RoleDisplay;
      
      protected var teacherUserVo:UserVO;
      
      protected var iconLiking:MovieClip;
      
      protected var btn0s:Array = [];
      
      protected var btn1s:Array = [];
      
      public function TeacherView(param1:int)
      {
         super(param1);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("teacherPanel");
         super.render();
         this.createText();
         container = mainPanel.container;
         iconLiking = mainPanel.iconLiking;
         btn0s = push("btnLevelReward","btnLearn","btnBoss","btnShop");
         btn1s = push("btnTeach","btnBoss","btnShop");
         this.setData();
         if(type == 0)
         {
            this.getBtn("btnChange").visible = false;
            txtFontNum.visible = false;
            txtNotice.setNoInput();
            txtNotice.value = TSManager.getIns().myTeacherNotice;
            iconLiking.gotoAndStop(1);
         }
         else
         {
            this.getBtn("btnDo").visible = false;
            this.getMc("iconTeacher").visible = false;
            txtNotice.value = TSManager.getIns().myStudentNotice;
            iconLiking.gotoAndStop(2);
         }
         this.getBtn("btn_report").visible = !this.getBtn("btnChange").visible;
         this.getBtn("btn_report").y = this.getBtn("btnChange").y;
         this.updateActivyBtn();
         this.addBtnEvent();
         this.updateLiking();
         this.updateEffect();
      }
      
      protected function push(... rest) : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < rest.length)
         {
            _loc2_.push(this.getBtn(rest[_loc3_]));
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function updateEffect() : void
      {
         var _loc1_:Boolean = TSManager.getIns().hasLevelReward;
         var _loc3_:Boolean = TSManager.getIns().myTeacherGiveLesson && TSManager.getIns().helpVo.remainLearnFreeNum > 0;
         var _loc2_:Boolean = TSManager.getIns().myStudentGiveLesson == false;
         this.updateButtonEffect("btnLevelReward",_loc1_);
         this.updateButtonEffect("btnLearn",_loc3_);
         this.updateButtonEffect("btnTeach",_loc2_);
      }
      
      private function updateButtonEffect(param1:String, param2:Boolean) : void
      {
         var _loc3_:SimpleButton = this.getBtn(param1);
         var _loc5_:String = _loc3_.name + "Effect";
         var _loc4_:MovieClip = this.getChildByName(_loc5_) as MovieClip;
         if(_loc4_)
         {
            this.removeChild(_loc4_);
         }
         if(param2)
         {
            if(_loc3_.visible)
            {
               _loc4_ = this.addMovieClip("star_effect");
               this.setNoMouseEvent(_loc4_);
               _loc4_.name = _loc5_;
               _loc4_.x = _loc3_.x - 25;
               _loc4_.y = _loc3_.y;
            }
         }
      }
      
      private function updateActivyBtn() : void
      {
         var _loc1_:Array = null;
         Unify.hide(btn0s);
         Unify.hide(btn1s);
         if(type == 0)
         {
            _loc1_ = btn0s;
         }
         else
         {
            _loc1_ = btn1s;
         }
         Unify.show(_loc1_);
         Unify.displayRank(_loc1_,_loc1_.length,21,0,363,400);
      }
      
      public function updateLiking() : void
      {
         if(type == 0)
         {
            txtLiking.text = "" + TSManager.getIns().myTeacherLiking;
         }
         else
         {
            txtLiking.text = "" + TSManager.getIns().myStudentLiking;
         }
      }
      
      private function removeBtnEvent() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < btn0s.length)
         {
            this.removeBtnEventByName(btn0s[_loc1_].name);
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < btn1s.length)
         {
            this.removeBtnEventByName(btn1s[_loc1_].name);
            _loc1_++;
         }
         this.removeBtnEventByName("btnChange");
         this.removeBtnEventByName("btnDo");
         this.removeBtnEventByName("btn_report");
         this.mainPanel.iconLiking.removeEventListener("mouseOver",onTips);
      }
      
      private function addBtnEvent() : void
      {
         var _loc1_:int = 0;
         this.removeBtnEvent();
         _loc1_ = 0;
         while(_loc1_ < btn0s.length)
         {
            this.addBtnEventByName(btn0s[_loc1_].name);
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < btn1s.length)
         {
            this.addBtnEventByName(btn1s[_loc1_].name);
            _loc1_++;
         }
         this.addBtnEventByName("btnChange");
         this.addBtnEventByName("btnDo");
         this.addBtnEventByName("btn_report");
         this.mainPanel.iconLiking.addEventListener("mouseOver",onTips);
      }
      
      private function onTips(param1:MouseEvent) : void
      {
         var _loc2_:int = this.type == 0 ? 701 : 702;
         var _loc3_:String = Unify.tip(_loc2_,txtLiking.text);
         TipsManager.getIns().showSimple(_loc3_,param1.currentTarget as DisplayObject);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         var _loc4_:Object = null;
         switch(param1.currentTarget.name)
         {
            case "btnLevelReward":
               Unify.sendNotification("OPEN_LEVEL_REWARD",null);
               break;
            case "btnTeach":
               Unify.sendNotification("OPEN_TEACH",null);
               break;
            case "btnLearn":
               Unify.sendNotification("OPEN_LEARN",null);
               break;
            case "btnBoss":
               Unify.sendNotification("OPEN_BOSS",this.type);
               break;
            case "btnShop":
               _loc3_ = 1 - this.type;
               proxy.openModule("shop",{
                  "type":30,
                  "index":_loc3_
               });
               break;
            case "btnChange":
               proxy.notice({"notice":txtNotice.value});
               break;
            case "btnDo":
               this.createMenu();
               break;
            case "btn_report":
               if(teacherUserVo)
               {
                  _loc2_ = teacherUserVo.userId + "\n" + "师徒门规" + "\n" + teacherUserVo.name + "\n" + txtNotice.value;
                  _loc4_ = {"message":_loc2_};
                  proxy.openModule("reportMessage",{
                     "type":2,
                     "data":_loc4_
                  });
               }
         }
      }
      
      protected function createMenu() : void
      {
         var names:Array;
         TipsManager.getIns().removeTips();
         names = ["个人资料","个人展览","解除师徒"];
         MenuManager.getIns().lookPersonMenu(txtName,names);
         MenuManager.getIns().backFunction = (function():*
         {
            var callBack:Function;
            return callBack = function(param1:Object):void
            {
               var _loc2_:Number = teacherUserVo.userId;
               if(param1 == 0)
               {
                  Unify.sendNotification("CMD_PERSON_SHOW",{"uid":_loc2_},"person");
               }
               else if(param1 == 1)
               {
                  Unify.sendNotification("CMD_PERSON_SHOW",{"uid":_loc2_},"personalShow");
               }
               else if(param1 == 2)
               {
                  proxy.deleteTS({
                     "targetId":_loc2_,
                     "name":teacherUserVo.name
                  });
               }
            };
         })();
      }
      
      private function createText() : void
      {
         txtName = this.createTextField(120,169,97,25,"center",18);
         txtLevel = this.createTextField(141,194,50,25,"center",18,16776960,true,8404992);
         txtPower = this.createTextField(97,393,139,25,"center",18,16737792,true,0);
         txtStudent = this.createTextField(78,422,181,25,"center",18);
         txtLogin = this.createTextField(121,449,87,25,"center",16,0);
         txtLiking = this.createTextField(236,338,43,23,"center",16,15959937,true,0);
         txtFontNum = this.createTitleText(730,307,70,"限100字",0,"center",18,12282421);
         txtNotice = new InputText(330,200,560,105,"none",18);
         txtNotice.setOrigin("师傅很懒什么门规都没写");
         txtNotice.maxChars = TSManager.getIns().helpVo.noticeNum;
         txtNotice.wordWrap = true;
         this.addChild(txtNotice);
      }
      
      protected function createRole() : void
      {
         roleDisplay = new RoleDisplay();
         roleDisplay.createRole(teacherUserVo);
         this.container.addChild(roleDisplay);
         this.updateText();
      }
      
      private function updateText() : void
      {
         var _loc1_:String = null;
         txtName.text = Unify.getSimpleString(teacherUserVo.name);
         txtLevel.text = Unify.getLevelFormat(teacherUserVo.level);
         txtPower.text = "战斗力：" + teacherUserVo.fightPower;
         if(type == 0)
         {
            _loc1_ = TSManager.getIns().brotherVos.length + "/" + TSManager.getIns().maxBrothers;
         }
         else
         {
            _loc1_ = TSManager.getIns().studentVos.length + "/" + TSManager.getIns().maxStudents;
         }
         txtStudent.text = "徒弟个数：" + _loc1_;
         txtLogin.text = DateModelManager.getIns().loginShow(teacherUserVo.loginTime);
      }
      
      public function setData() : void
      {
         if(type == 1)
         {
            teacherUserVo = userVo;
            this.createRole();
         }
         else
         {
            PersonalShowManager.getIns().requestData(TSManager.getIns().teacherUid,setTeacher);
         }
      }
      
      public function setTeacher(param1:Object) : void
      {
         var _loc2_:Object = param1.user;
         if(_loc2_)
         {
            PersonalShowManager.getIns().push(param1);
            teacherUserVo = UserModelManager.getIns().BuildUserVoByObject(_loc2_,1,_loc2_.uid,"role",1,_loc2_.name);
            this.createRole();
         }
      }
      
      override public function dispose() : void
      {
         this.removeBtnEvent();
         if(this.roleDisplay)
         {
            this.roleDisplay.dispose();
            this.roleDisplay = null;
         }
         super.dispose();
      }
   }
}

