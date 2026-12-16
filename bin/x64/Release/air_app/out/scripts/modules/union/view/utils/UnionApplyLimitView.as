package modules.union.view.utils
{
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.union.MyUnionVo;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import modules.utils.DisplayObjectTips;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class UnionApplyLimitView extends UnionRenameView
   {
      
      private var txtInput2:TextField;
      
      private var txtInput3:TextField;
      
      private var btnClear:SimpleButton;
      
      private var disTips:DisplayObjectTips;
      
      private var autoAdd:McMoreButton;
      
      public function UnionApplyLimitView(param1:String)
      {
         super(param1);
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClip("applyLimit");
         autoAdd = this.createMcMoreButton("autoAdd");
         btnClear = mainPanel["btnClear"];
         disTips = new DisplayObjectTips();
         disTips.addEvent(btnClear,0,"一键清除所有设置");
      }
      
      override protected function createBtn() : void
      {
         super.createBtn();
         btnClear.addEventListener("click",onClick);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         if(e.currentTarget == btnSure)
         {
            sendMessage();
         }
         else if(e.currentTarget == btnClose)
         {
            this.removeFromParent();
         }
         else
         {
            againSure(0,"确定消耗个人贡献" + CommonConfig.unionModifyApply + "清除所有申请限制？").backFunction = (function():*
            {
               var backFun:Function;
               return backFun = function():void
               {
                  var _loc1_:Object = {};
                  _loc1_["roleLevel"] = 0;
                  _loc1_["rolePower"] = 0;
                  _loc1_["password"] = 0;
                  _loc1_["autoAdd"] = 0;
                  txtInput.text = txtInput2.text = txtInput3.text = "";
                  newDispatchEvent("change",{"setting":_loc1_});
               };
            })();
         }
      }
      
      override protected function createTxt() : void
      {
         txtInput = TextManager.createInputTextField(437,244,79,25,"none",18,16777215);
         txtInput.maxChars = 3;
         txtInput.restrict = "0-9";
         txtInput2 = TextManager.createInputTextField(437,286,79,25,"none",18,16777215);
         txtInput2.maxChars = 7;
         txtInput2.restrict = "0-9";
         txtInput3 = TextManager.createInputTextField(437,328,79,25,"none",18,16777215);
         txtInput3.maxChars = 6;
         txtInput3.restrict = "0-9";
         this.addChild(txtInput);
         this.addChild(txtInput2);
         this.addChild(txtInput3);
         var _loc1_:TextField = createTextField(338,206,263,25,"left",18,0);
         _loc1_.text = "请选择申请加入联盟的限制条件";
         var _loc2_:TextField = createTextField(410,444,122,23,"center",16);
         _loc2_.text = "修改需消耗个人贡献：" + CommonConfig.unionModifyApply;
      }
      
      override protected function render() : void
      {
         super.render();
         var _loc1_:MyUnionVo = UnionManager.getIns().myUnionInfo;
         if(_loc1_.roleLevel != 0)
         {
            txtInput.text = "" + _loc1_.roleLevel;
         }
         if(_loc1_.rolePower != 0)
         {
            txtInput2.text = "" + _loc1_.rolePower;
         }
         if(_loc1_.password != 0)
         {
            txtInput3.text = "" + _loc1_.password;
         }
         autoAdd.currentPage = _loc1_.autoAdd;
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
         var rolePower:int;
         var password:int;
         if(UnionManager.getIns().unionMoney < CommonConfig.unionModifyApply)
         {
            alert(0,"个人贡献值不够");
            return;
         }
         setting = {};
         roleLevel = int(txtInput.text);
         rolePower = int(txtInput2.text);
         password = int(txtInput3.text);
         setting["roleLevel"] = roleLevel;
         setting["rolePower"] = rolePower;
         setting["password"] = password;
         setting["autoAdd"] = autoAdd.currentPage;
         againSure(0,"确定消耗个人贡献" + CommonConfig.unionModifyApply + "来设置申请限制？").backFunction = (function():*
         {
            var backFun:Function;
            return backFun = function():void
            {
               newDispatchEvent("change",{"setting":setting});
            };
         })();
      }
      
      override public function dispose() : void
      {
         if(autoAdd)
         {
            autoAdd.dispose();
            autoAdd = null;
         }
         super.dispose();
      }
   }
}

