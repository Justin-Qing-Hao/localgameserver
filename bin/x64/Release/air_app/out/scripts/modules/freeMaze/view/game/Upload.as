package modules.freeMaze.view.game
{
   import com.adobe.crypto.MD5;
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.FreeMazeCommon;
   import modules.freeMaze.model.FMProxy;
   import modules.freeMaze.model.MazeDataManager;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.view.edit.BasicEdit;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class Upload extends BasicEdit
   {
      
      private var testUpload1:Boolean;
      
      private var testUpload2:Boolean;
      
      private var mcbtn1:McButton;
      
      private var mcbtn2:McButton;
      
      private var btnSubmit:SimpleButton;
      
      private var btnTicket:SimpleButton;
      
      private var txtTip:TextField;
      
      private var remain:int;
      
      private var token:String;
      
      private var data:String;
      
      public function Upload()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.mainPanel = this.addMovieClip("uploadPanel");
         this.addBtnEventByName("btn_close");
         this.btnSubmit = this.addBtnEventByName("btn_submit");
         this.btnTicket = this.addBtnEventByName("btn_tikcet");
         this.btnTicket.x = this.btnSubmit.x;
         this.btnTicket.y = this.btnSubmit.y;
         txtTip = this.createTextField(353,403,243,28,"center",20,0);
         mcbtn1 = this.createMcButton("btn_1");
         mcbtn2 = this.createMcButton("btn_2");
         this.initData();
      }
      
      public function initData() : void
      {
         testUpload1 = false;
         testUpload2 = false;
         FMProxy.initTest1();
         this.updateBtn();
         remain = FreeMazeCommon.freeUploadCount - EveryDaySetting.getIns().userMazeSaveCnt;
         txtTip.text = Unify.tip(569,remain);
         var _loc1_:Boolean = remain != 0;
         btnSubmit.visible = _loc1_;
         btnTicket.visible = !_loc1_;
      }
      
      public function setData(param1:String) : void
      {
         this.data = param1;
      }
      
      public function update(param1:Object) : void
      {
         if(param1 == 11)
         {
            testUpload1 = FMProxy.dataTest1.value;
         }
         else if(param1 == 12)
         {
            testUpload2 = true;
         }
         this.updateBtn();
      }
      
      private function updateBtn() : void
      {
         if(testUpload1)
         {
            this.removeMcBtnEvent(mcbtn1);
            mcbtn1.buttonmc.gotoAndStop(4);
         }
         else
         {
            this.addMcBtnEvent(mcbtn1);
            mcbtn1.buttonmc.gotoAndStop(1);
         }
         if(testUpload2)
         {
            this.removeMcBtnEvent(mcbtn2);
            mcbtn2.buttonmc.gotoAndStop(4);
         }
         else
         {
            this.addMcBtnEvent(mcbtn2);
            mcbtn2.buttonmc.gotoAndStop(1);
         }
         var _loc1_:Boolean = testUpload1 && testUpload2;
         this.buttonIsGray(btnSubmit,!_loc1_);
         this.buttonIsGray(btnTicket,!_loc1_);
         if(_loc1_)
         {
            this.token = MD5.hash(this.data + "ywxszj");
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(param1.currentTarget == mcbtn1)
         {
            FMConst.currState = 11;
         }
         else
         {
            FMConst.currState = 12;
         }
         if(MazeDataManager.getIns().hasExitDoor)
         {
            this.newDispatchEvent("event-click");
         }
         else
         {
            this.alert(0,"请先设置一个出口");
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var tips:String;
         var e:MouseEvent = param1;
         switch(e.currentTarget.name)
         {
            case "btn_close":
               this.againSure(0,"关闭后需要重新测试才可上传").backFunction = (function():*
               {
                  var close:Function;
                  return close = function():void
                  {
                     removeFromParent();
                  };
               })();
               return;
            case "btn_submit":
               FMConst.currState = 13;
               this.newDispatchEvent("event-click",this.token);
               break;
            case "btn_tikcet":
               tips = Unify.tip(570,FreeMazeCommon.ticketUpload);
               againSure(0,tips).backFunction = (function():*
               {
                  var click:Function;
                  return click = function():void
                  {
                     FMConst.currState = 13;
                     newDispatchEvent("event-click",token);
                  };
               })();
         }
      }
      
      override public function dispose() : void
      {
         if(mcbtn1)
         {
            this.removeBtnEventByName("btn_close");
            this.removeBtnEventByName("btn_submit");
            mcbtn1.dispose();
            mcbtn1 = null;
            mcbtn2.dispose();
            mcbtn2 = null;
         }
         super.dispose();
      }
   }
}

