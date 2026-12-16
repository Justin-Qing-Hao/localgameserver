package modules.teacherStudent.view.myBasic
{
   import com.ywxgame.models.manager.TSManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class StudentView extends BasicView
   {
      
      protected var items:Array = [];
      
      public function StudentView(param1:int)
      {
         super(param1);
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("studentPanel");
         super.render();
         _loc2_ = 0;
         while(_loc2_ < 9)
         {
            _loc1_ = new Item(this.moduleName,type,_loc2_);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,5,6,28,151);
         this.update();
      }
      
      override public function update() : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items.length > 0)
         {
            if(type == 0)
            {
               _loc3_ = TSManager.getIns().brotherVos;
            }
            else
            {
               _loc3_ = TSManager.getIns().studentVos;
            }
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.initData();
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.setData(_loc3_[_loc2_]);
               _loc2_++;
            }
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         if(param1.dataType == "remove")
         {
            proxy.deleteTS(param1.data);
         }
         else if(param1.dataType == "complete")
         {
            Unify.sendNotification("OPEN_CHUSHI_REWARD",param1.data);
         }
         else if(param1.dataType == "change")
         {
            proxy.openPos(param1.data);
         }
      }
   }
}

import com.ywxgame.models.manager.TSManager;
import flash.display.DisplayObject;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.TeacherEnlighteningVo;
import modules.basic.BasicListItem;
import modules.teacherStudent.model.UserDataVo;
import modules.utils.MenuManager;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicListItem
{
   
   private var txtLogin:TextField;
   
   private var txtDay:TextField;
   
   private var txtLiking:TextField;
   
   private var noStudent:MovieClip;
   
   private var classMate:MovieClip;
   
   private var ycsIcon:MovieClip;
   
   private var type:int;
   
   private var pos:int;
   
   private var max:int;
   
   private var openVo:TeacherEnlighteningVo;
   
   private var iconLiking:MovieClip;
   
   public var vo:UserDataVo;
   
   public function Item(param1:String, param2:Number, param3:int)
   {
      this.moduleName = param1;
      this.type = param2;
      this.pos = param3 + 1;
      openVo = Unify.vo(this.pos,"TeacherEnlightening") as TeacherEnlighteningVo;
      super(null,0,0,param1);
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClipAt("studentItem");
      classMate = mainPanel.classMate;
      noStudent = mainPanel.noStudent;
      iconLiking = mainPanel.iconLiking;
      iconLiking.gotoAndStop(1);
      txtName = this.createTextField(100,18,120,25,"left",18);
      txtDay = this.createTextField(100,56,120,25,"left",18);
      txtLogin = this.createTextField(100,93,120,25,"left",18);
      txtLiking = this.createTextField(234,91,43,22,"center",16,15959937,true);
      txtLevel = this.createTextField(15,58,21,21,"center",14,16777215);
      this.initData();
   }
   
   private function updateNoStudent() : void
   {
      noStudent.gotoAndStop(1);
      max = type == 0 ? TSManager.getIns().maxBrothers : TSManager.getIns().maxStudents;
      noStudent.removeEventListener("click",openPosClick);
      noStudent.removeEventListener("mouseOver",openPosOver);
      if(pos <= max)
      {
         noStudent.gotoAndStop(2);
      }
      else if(type == 1)
      {
         noStudent.addEventListener("click",openPosClick);
         noStudent.addEventListener("mouseOver",openPosOver);
         noStudent.buttonMode = true;
      }
   }
   
   public function initData() : void
   {
      this.removeBtnEvent();
      this.updateNoStudent();
      ycsIcon = mainPanel.ycsIcon;
      ycsIcon.visible = false;
      ycsIcon.y = this.getBtn("btnCs").y;
      noStudent.visible = true;
      if(this.type == 0)
      {
         this.hide("btnCs");
      }
      txtName.text = "";
      txtLevel.text = "";
      txtDay.text = "";
      txtLogin.text = "";
      txtLiking.text = "";
   }
   
   override public function setData(param1:Object) : void
   {
      noStudent.visible = false;
      vo = param1 as UserDataVo;
      txtName.text = Unify.getSimpleString(vo.name);
      txtLevel.text = "" + vo.currLevel;
      txtDay.text = vo.teacherDay;
      txtLogin.text = DateModelManager.getIns().loginShow(vo.loginTime);
      txtLiking.text = "" + vo.liking;
      this.updateClassmate();
      this.updateChushi();
      this.addBtnEvent();
      this.getRoleHead(mainPanel.head.container,vo.charId);
   }
   
   private function updateChushi() : void
   {
      if(type == 1)
      {
         this.getBtn("btnCs").visible = !vo.chushi;
         ycsIcon.visible = vo.chushi;
      }
   }
   
   private function updateClassmate() : void
   {
      this.classMate.visible = type == 0 ? true : false;
      if(type == 0)
      {
         classMate.gotoAndStop(TSManager.getIns().getClassmate(vo));
      }
   }
   
   protected function openPosClick(param1:MouseEvent) : void
   {
      var _loc2_:int = 0;
      if(openVo)
      {
         _loc2_ = TSManager.getIns().myStudentLiking;
         if(_loc2_ >= openVo.likingAll)
         {
            if(openVo.id == max + 1)
            {
               this.newDispatchEvent("event-click",{"id":openVo.id},"change");
            }
            else
            {
               this.alert(0,"请按顺序解锁");
            }
         }
         else
         {
            this.alert(0,"师徒值不足");
         }
      }
      TipsManager.getIns().removeTips();
   }
   
   protected function openPosOver(param1:MouseEvent) : void
   {
      var _loc2_:String = null;
      if(openVo)
      {
         _loc2_ = "需要师徒值达到" + openVo.likingAll + "才可以解锁";
      }
      else
      {
         _loc2_ = "暂未开放";
      }
      TipsManager.getIns().showSimple(_loc2_,param1.currentTarget as DisplayObject);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      switch(param1.currentTarget.name)
      {
         case "btnCs":
            this.newDispatchEvent("event-click",vo,"complete");
            break;
         case "btnDo":
            this.createMenu();
      }
   }
   
   protected function createMenu() : void
   {
      var names:Array;
      TipsManager.getIns().removeTips();
      names = ["个人资料","个人展览"];
      if(this.type == 1)
      {
         names.push("解除师徒");
      }
      MenuManager.getIns().lookPersonMenu(txtName,names);
      MenuManager.getIns().backFunction = (function():*
      {
         var callBack:Function;
         return callBack = function(param1:Object):void
         {
            var _loc2_:Number = Number(vo.uid);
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
               newDispatchEvent("event-click",{
                  "targetId":_loc2_,
                  "name":vo.name
               },"remove");
            }
         };
      })();
   }
   
   private function removeBtnEvent() : void
   {
      this.removeBtnEventByName("btnCs");
      this.removeBtnEventByName("btnDo");
      this.mainPanel.iconLiking.removeEventListener("mouseOver",onTips);
   }
   
   private function addBtnEvent() : void
   {
      this.removeBtnEvent();
      this.addBtnEventByName("btnCs");
      this.addBtnEventByName("btnDo");
      this.mainPanel.iconLiking.addEventListener("mouseOver",onTips);
   }
   
   private function onTips(param1:MouseEvent) : void
   {
      var _loc2_:String = Unify.tip(701,txtLiking.text);
      TipsManager.getIns().showSimple(_loc2_,param1.currentTarget as DisplayObject);
   }
   
   override public function dispose() : void
   {
      noStudent.removeEventListener("click",openPosClick);
      noStudent.removeEventListener("mouseOver",openPosOver);
      this.removeBtnEvent();
      super.dispose();
   }
}
