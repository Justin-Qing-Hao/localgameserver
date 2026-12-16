package modules.union.view.utils
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class UnionTraineeSetView extends UnionRenameView
   {
      
      private var tabbar:McTabBar;
      
      private var txtTip:TextField;
      
      public function UnionTraineeSetView(param1:String)
      {
         super(param1);
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClip("traineeSet");
         tabbar = this.getMcTabBar(["btn1","btn2"]);
      }
      
      override protected function createTxt() : void
      {
         txtInput = TextManager.createInputTextField(463,349,79,25,"none",18,16777215);
         txtInput.maxChars = 3;
         txtInput.restrict = "0-9";
         this.addChild(txtInput);
         txtTip = createTextField(410,444,122,23,"center",16);
         txtTip.text = "修改需消耗个人贡献：" + CommonConfig.unionModifyTrainee;
         var _loc2_:Array = CommonConfig.unionTraineeTurn.split(";");
         var _loc1_:String = "（" + _loc2_[0] + "-" + _loc2_[1] + "）";
         this.createTitleText(544,349,100,_loc1_,0,"left");
      }
      
      override protected function render() : void
      {
         super.render();
         this.update();
      }
      
      public function update() : void
      {
         txtInput.text = "" + UnionManager.getIns().myUnionInfo.jobSetting.pre2DefDevote;
         tabbar.tabbarIndex = UnionManager.getIns().myUnionInfo.jobSetting.defaultJob - 4;
         if(UnionManager.getIns().myJob > 1)
         {
            txtTip.text = Unify.tip(1006);
            this.buttonIsGray(btnSure,true);
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         _loc2_.currentPage = 1 - _loc2_.currentPage;
      }
      
      override protected function sendMessage() : void
      {
         var setting:Object;
         var roleLevel:int;
         if(UnionManager.getIns().unionMoney < CommonConfig.unionModifyTrainee)
         {
            alert(0,"个人贡献值不够");
            return;
         }
         setting = {};
         roleLevel = int(txtInput.text);
         againSure(0,"确定消耗个人贡献" + CommonConfig.unionModifyTrainee + "来设置吗？").backFunction = (function():*
         {
            var backFun:Function;
            return backFun = function():void
            {
               newDispatchEvent("change",{"setting":{
                  "defaultJob":4 + tabbar.tabbarIndex,
                  "pre2DefDevote":Number(txtInput.text)
               }});
            };
         })();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

