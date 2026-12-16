package modules.gameHighJump
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.text.TextField;
   import models.GameData;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.gameHighJump.model.GHJProxy;
   import modules.utils.GameChangeTool;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class GameHighJumpModule extends BasicModule
   {
      
      private var mcMoreBtn:McMoreButton;
      
      private var txtTitle:TextField;
      
      private var txtCentet:TextField;
      
      private var txtTime:TextField;
      
      private var txtCount:TextField;
      
      public function GameHighJumpModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.mcMoreBtn = this.createMcMoreButton("btnStart");
         this.getBtn("btnRank").visible = UnionManager.getIns().hasUnion;
         this.createTxt();
         this.update();
         if(GameData.isDevelopLocal)
         {
            this.createGameChangeTool();
         }
      }
      
      protected function createGameChangeTool() : void
      {
         var _loc1_:Array = ItemVoManager.getIns().getConfigVosByKey("ClimbHighItem");
         _loc1_.unshift(GHJProxy.helpVo);
         this.addChild(new GameChangeTool(_loc1_));
      }
      
      private function createTxt() : void
      {
         this.txtTitle = TextManager.createTextMultiline(200,154,492,85,30,0);
         this.txtCentet = TextManager.createTextMultiline(200,245,492,180,20);
         this.txtTime = this.createTextField(200,380,311,28,"left",20,16724736);
         this.txtCount = this.createTextField(303,468,188,25,"center",18,0);
         this.addChild(this.txtTitle);
         this.addChild(this.txtCentet);
         txtTitle.text = ItemVoManager.getIns().getTipsContentById(503);
         txtCentet.text = ItemVoManager.getIns().getTipsContentById(504);
         txtTime.text = ItemVoManager.getIns().getTipsContentById(505);
      }
      
      public function update() : void
      {
         var _loc1_:int = GHJProxy.remain;
         this.txtCount.text = "今日剩余次数：" + _loc1_;
         this.mcMoreBtn.currentPage = _loc1_ > 0 ? 0 : 1;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("start",this.mcMoreBtn.currentPage);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

