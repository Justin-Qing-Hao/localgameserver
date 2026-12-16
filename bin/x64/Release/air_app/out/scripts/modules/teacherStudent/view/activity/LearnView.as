package modules.teacherStudent.view.activity
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.TSManager;
   import flash.text.TextField;
   import models.vo.module.TeacherLearnVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class LearnView extends BasicView
   {
      
      private var vo:TeacherLearnVo;
      
      private var txtTipFree:TextField;
      
      private var txtTipTicket:TextField;
      
      private var txtMoneyFree:TextField;
      
      private var txtMoneyTicket:TextField;
      
      public function LearnView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("learnPanel");
         super.render();
         this.creatText();
         this.setData();
         this.update();
         help = new BasicHelp(mainPanel);
         help.tip.addDisplayEvent("btn_help_1",1142);
         help.tip.addDisplayEvent("btn_help_2",1143);
      }
      
      private function creatText() : void
      {
         txtTipFree = TextManager.createTextMultiline(151,361,298,120,16);
         txtTipTicket = TextManager.createTextMultiline(490,361,298,120,16);
         this.addChild(txtTipFree);
         this.addChild(txtTipTicket);
         txtMoneyFree = this.createTextField(225,515,136,25,"center",18);
         txtMoneyTicket = this.createTextField(575,515,136,25,"center",18);
      }
      
      private function setData() : void
      {
         vo = TSManager.getIns().teacherLearnVo;
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(txtTipFree)
         {
            _loc3_ = TSManager.getIns().myTeacherLikingAll;
            _loc2_ = TSManager.getIns().helpVo.remainLearnFreeNum;
            _loc1_ = TSManager.getIns().helpVo.learnNum_ticket - EveryDaySetting.getIns().personPayLearnNum;
            txtTipFree.htmlText = Unify.getReplaces(vo.describe_free,[_loc3_,_loc2_]);
            txtTipTicket.htmlText = Unify.getReplaces(vo.describe_ticket,[_loc3_,_loc1_]);
            txtMoneyFree.text = TSManager.getIns().myTeacherGiveLesson ? "" : "师父未授课";
            txtMoneyTicket.text = _loc1_ > 0 ? "消耗点券：" + vo.learn_ticket : "";
            this.buttonIsGray(this.getBtn("btn1"),!TSManager.getIns().myTeacherGiveLesson);
            this.updateStatus();
         }
      }
      
      private function updateStatus() : void
      {
         var _loc2_:int = TSManager.getIns().helpVo.remainLearnFreeNum;
         var _loc1_:int = TSManager.getIns().helpVo.learnNum_ticket - EveryDaySetting.getIns().personPayLearnNum;
         if(_loc2_ > 0)
         {
            this.show("btn1");
            this.hide("iconYxy1");
         }
         else
         {
            this.hide("btn1");
            this.show("iconYxy1");
         }
         if(_loc1_ > 0)
         {
            this.show("btn2");
            this.hide("iconYxy2");
         }
         else
         {
            this.hide("btn2");
            this.show("iconYxy2");
         }
      }
      
      public function get id() : int
      {
         return vo.id;
      }
      
      public function get ticket() : int
      {
         return vo.learn_ticket;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

