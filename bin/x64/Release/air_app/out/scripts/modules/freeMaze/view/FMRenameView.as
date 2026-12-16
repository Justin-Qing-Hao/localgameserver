package modules.freeMaze.view
{
   import flash.text.TextField;
   import models.GameData;
   import models.vo.module.FreeMazeCommon;
   import modules.basic.BasicView;
   import modules.freeMaze.model.FMProxy;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class FMRenameView extends BasicView
   {
      
      private var text:TextField;
      
      private var txtConsume:TextField;
      
      private var txtMoney:TextField;
      
      private var maxChars:int = 10;
      
      public function FMRenameView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("renamePanel");
         super.render();
         text = TextManager.createInputTextField(360,240,222,25,"none",18,16777215);
         text.maxChars = maxChars;
         this.addChild(text);
         this.createTitleText(311,204,318,"请输入迷宫的新名称（不超过10个字）");
         txtConsume = this.createTextField(388,302,152,25,"center",18);
         txtMoney = this.createTextField(495,406,152,25,"right",18);
         this.updateItem();
      }
      
      public function updateItem() : void
      {
         text.text = "";
         txtConsume.text = Unify.tip(1092,FreeMazeCommon.freeMazeMoney);
         txtMoney.text = "迷宫币：" + FMProxy.myInfoVo.freeMazeMoney;
      }
      
      public function getParam() : String
      {
         return text.text;
      }
      
      public function get hasItem() : Boolean
      {
         return FMProxy.myInfoVo.freeMazeMoney >= FreeMazeCommon.freeMazeMoney;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(GameData.stage)
         {
            GameData.stage.focus = null;
         }
      }
   }
}

