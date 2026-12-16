package modules.treeWater
{
   import com.ywxgame.models.manager.RecordUserManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.treeWater.model.TreeWaterProxy;
   import modules.utils.Unify;
   import org.moon.InputText;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class TreeWaterModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var treeLevel:MovieClip;
      
      private var txtCode:TextField;
      
      private var txtTitle:TextField;
      
      private var txtGrowth:TextField;
      
      private var txtExp:TextField;
      
      private var txtWater1:TextField;
      
      private var txtWater2:TextField;
      
      private var treeWater2:int = 0;
      
      private var input:InputText;
      
      private var redPoint:Sprite;
      
      public var oldKey:String = "输入好友的邀请码";
      
      public var kettle:MovieClip;
      
      public function TreeWaterModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1077);
         treeLevel = this.getMc("treeLevel");
         txtCode = this.createTextField(611,-300,205,30,"center",22,0);
         txtExp = this.createTextField(486,96,205,25,"left",18,0);
         txtGrowth = this.createTextField(492,378,105,25,"center",18,0);
         txtTitle = this.createtTitleTextMultiline(140,93,309,78,"",0,18);
         txtWater1 = this.createTextField(824,-300,69,25,"left",18,16777215);
         txtWater2 = this.createTextField(824,96,69,25,"left",18,16777215);
         this.createTitleText(40,543,173,"",1081);
         txtCode.text = RecordUserManager.getIns().currentRecordVo._id;
         txtTitle.htmlText = TextManager.align(Unify.tip(1078));
         txtExp.text = "距离发芽期还有900值";
         txtGrowth.text = "未种植";
         txtWater1.text = "99";
         txtWater2.text = "99";
         txtWater1.mouseEnabled = true;
         txtWater1.name = "txtWater1";
         mainPanel.addChild(txtWater1);
         txtWater2.mouseEnabled = true;
         txtWater2.name = "txtWater2";
         mainPanel.addChild(txtWater2);
         help.displayEvent("txtWater1",1082);
         help.displayEvent("txtWater2",1083);
         input = new InputText(480,-300,338,30,"center",22);
         input.maxChars = 20;
         input.setOrigin(oldKey);
         this.addChild(input);
         redPoint = Unify.redSprite;
         mainPanel["btn2"].addChild(redPoint);
         redPoint.visible = false;
         kettle = this.getMc("kettle");
         kettle.gotoAndStop(kettle.totalFrames - 1);
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc4_:int = int(param1.sow || 0);
         var _loc2_:int = int(param1.exp || 0);
         treeWater2 = param1.treeWater2 || 0;
         this.hides(["btnWater1","btnWater2","btnSow","treeLevel"]);
         if(_loc4_ == 0)
         {
            this.shows(["btnSow"]);
         }
         else
         {
            this.shows(["btnWater1","btnWater2","treeLevel"]);
         }
         updateWater1();
         updateWater2();
         var _loc3_:int = TreeWaterProxy.getTreeFrame(_loc2_);
         treeLevel.gotoAndStop(_loc3_);
         _loc3_ = _loc4_ == 0 ? 0 : _loc3_;
         txtGrowth.text = TreeWaterProxy.helpVo.gradeName[_loc3_];
         txtExp.text = TreeWaterProxy.getExpTip(_loc2_);
         redPoint.visible = TreeWaterProxy.getReward();
      }
      
      public function updateWater2(param1:int = 0) : void
      {
         treeWater2 += param1;
         txtWater2.text = "" + treeWater2;
      }
      
      public function updateWater1() : void
      {
         txtWater1.text = "" + TreeWaterProxy.friendNum;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      public function get myCode() : String
      {
         return txtCode.text;
      }
      
      public function get friendCode() : String
      {
         return input.value;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

