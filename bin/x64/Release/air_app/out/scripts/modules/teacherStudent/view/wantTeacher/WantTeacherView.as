package modules.teacherStudent.view.wantTeacher
{
   import com.ywxgame.models.manager.TSManager;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import org.moon.InputText;
   
   public class WantTeacherView extends BasicView
   {
      
      protected var txtSay:InputText;
      
      protected var txtUid:InputText;
      
      protected var txtNum:TextField;
      
      protected var remain:int;
      
      public function WantTeacherView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("wantTeacherPanel");
         super.render();
         txtSay = new InputText(174,324,491,25,"none",18,8870704);
         txtSay.setOrigin("请输入拜师宣言【最多20个字】",8870704);
         txtSay.maxChars = TSManager.getIns().helpVo.manifestoNum;
         this.addChild(txtSay);
         if(TSManager.getIns().findTeacherSay != null)
         {
            txtSay.value = TSManager.getIns().findTeacherSay;
         }
         txtUid = new InputText(178,480,304,25,"none",18,8870704);
         txtUid.setOrigin("请输入玩家UID",8870704);
         txtUid.maxChars = 15;
         txtUid.restrict = "0-9";
         this.addChild(txtUid);
         txtNum = this.createTextField(722,550,188,25,"left",18,16776960,true,10040064);
         this.updateNum();
         this.createtTitleTextMultiline(168,151,400,60,"",703,18);
         this.createTitleText(168,247,300,"",704,"left");
      }
      
      public function get say() : String
      {
         return txtSay.value;
      }
      
      public function get uid() : String
      {
         return txtUid.value;
      }
      
      public function updateNum() : void
      {
         this.remain = TSManager.getIns().helpVo.remainSelectTeacherNum;
         this.txtNum.text = "今日剩余拜师次数：" + this.remain;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

