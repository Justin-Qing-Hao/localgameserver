package modules.union.view.utils
{
   import com.ywxgame.models.manager.UnionManager;
   import models.proxys.RequestProxy;
   import org.moon.TextManager;
   
   public class UnionIntroduceView extends UnionRenameView
   {
      
      private var proxy:RequestProxy;
      
      public function UnionIntroduceView(param1:String)
      {
         super(param1);
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClip("introducePanel");
         proxy = new RequestProxy();
      }
      
      override protected function createTxt() : void
      {
         txtInput = TextManager.createInputTextMultiline(286,224,370,137,18,16777215);
         txtInput.maxChars = 50;
         this.addChild(txtInput);
         createTitleText(289,368,96,"联盟介绍不超过50字",0,"left");
      }
      
      override protected function sendMessage() : void
      {
         if(txtInput.text != "")
         {
            this.newDispatchEvent("change",txtInput.text);
         }
         else
         {
            alert(0,"内容不能为空");
         }
      }
      
      private function introduceGet(param1:Object) : void
      {
         proxy.sendMessage("scene.leagueHandler.getLeagueIntroduction",introduceGetBack,param1);
      }
      
      private function introduceGetBack(param1:Object) : void
      {
         trace(param1);
         txtInput.text = param1.content;
      }
      
      public function setData() : void
      {
         introduceGet({"leagueId":UnionManager.getIns().myUnionInfo.id});
      }
   }
}

