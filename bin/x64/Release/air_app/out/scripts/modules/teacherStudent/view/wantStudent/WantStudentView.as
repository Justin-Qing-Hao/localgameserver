package modules.teacherStudent.view.wantStudent
{
   import com.ywxgame.models.manager.TSManager;
   import flash.display.Sprite;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.InputText;
   
   public class WantStudentView extends BasicView
   {
      
      protected var txtSay:InputText;
      
      protected var txtUid:TextField;
      
      protected var txtNum:TextField;
      
      protected var red:Sprite;
      
      protected var goForum:GoForumPanel;
      
      public function WantStudentView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("wantStudentPanel");
         super.render();
         txtSay = new InputText(174,268,491,25,"none",18,8870704);
         txtSay.setOrigin("请输入收徒宣言【最多20个字】",8870704);
         txtSay.maxChars = TSManager.getIns().helpVo.manifestoNum;
         this.addChild(txtSay);
         if(TSManager.getIns().findStudentSay != null)
         {
            txtSay.value = TSManager.getIns().findStudentSay;
         }
         txtUid = this.createTextField(313,456,130,25,"left",18,8870704);
         txtNum = this.createTextField(722,550,188,25,"left",18,16776960,true,10040064);
         this.createtTitleTextMultiline(165,152,420,60,"",705,18);
         goForum = new GoForumPanel(this.moduleName);
      }
      
      public function get say() : String
      {
         return txtSay.value;
      }
      
      public function get uid() : String
      {
         return txtUid.text;
      }
      
      public function update(param1:*) : void
      {
         if(mainPanel)
         {
            if(red)
            {
               this.removeChild(red);
               red = null;
            }
            if(param1.length > 0)
            {
               red = Unify.redSprite;
               this.addChild(red);
               red.x = mainPanel.btnCheckStudent.x - 3;
               red.y = mainPanel.btnCheckStudent.y - 3;
            }
         }
      }
      
      public function openGoForum() : void
      {
         this.addChild(goForum);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.events.MouseEvent;
import flash.system.System;
import flash.text.TextField;
import models.GameData;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.TextManager;

class GoForumPanel extends BasicView
{
   
   private var txtTip:TextField;
   
   public function GoForumPanel(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("goForumPanel");
      this.txtTip = TextManager.createTextMultiline(285,242,372,100,16);
      this.addChild(this.txtTip);
      var _loc1_:Number = Unify.playerLevel;
      var _loc2_:Number = Unify.playerPower;
      this.txtTip.text = Unify.tip(718,[GameData.uid,_loc1_,_loc2_]);
      this.addBtnEventByName("btnGo");
      this.addBtnEventByName("btn_close");
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      System.setClipboard(txtTip.text);
      if(param1.currentTarget.name == "btnGo")
      {
         Unify.openWebByUrl(Unify.tip(719));
      }
      else
      {
         this.removeFromParent();
      }
   }
}
