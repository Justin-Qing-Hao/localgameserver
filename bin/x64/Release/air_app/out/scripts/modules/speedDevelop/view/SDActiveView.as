package modules.speedDevelop.view
{
   import com.ywxgame.models.manager.ActivityManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ActivityVo;
   import models.vo.module.RoleIconVo;
   import models.vo.module.SpeedDevelopVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicViewNumPage;
   import modules.speedDevelop.model.SDProxy;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class SDActiveView extends BasicViewNumPage
   {
      
      private var vo:ActivityVo;
      
      private var items:Array = [];
      
      public function SDActiveView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc9_:int = 0;
         var _loc6_:MovieClip = null;
         var _loc8_:TextField = null;
         mainPanel = this.addMovieClip("timeLimit");
         super.render();
         var _loc10_:SpeedDevelopVo = SDProxy.getSDVo();
         this.getMc("timeIcon").gotoAndStop(_loc10_.develop_frame);
         var _loc7_:Array = _loc10_.jumpName.split(";");
         var _loc5_:Array = _loc10_.openModule.split(";");
         var _loc2_:Array = _loc10_.openModuleParam.split(";");
         var _loc1_:Array = _loc10_.arrowTip.split(";");
         _loc9_ = 0;
         while(_loc9_ < _loc7_.length)
         {
            _loc6_ = this.getMc("item" + _loc9_);
            _loc8_ = this.createtTitleTextMultiline(8,17,72,60,"",0,18,16777215,true,7216393);
            _loc8_.htmlText = TipsManager.align(_loc7_[_loc9_]);
            _loc6_.addChild(_loc8_);
            _loc6_.data = _loc5_[_loc9_];
            _loc6_.param = _loc2_[_loc9_];
            _loc6_.arrow.gotoAndStop(_loc1_[_loc9_]);
            _loc6_.buttonMode = true;
            _loc6_.addEventListener("click",onClick);
            items.push(_loc6_);
            _loc9_++;
         }
         help = new BasicHelp(mainPanel);
         help.displayEvent("btn_help",0,_loc10_.tips1);
         this.addIcon();
         this.createTitleText(222,470,170,"点击图标可立即前往",0);
         var _loc4_:int = ActivityManager.getIns().getDropNum(_loc10_.dropActivityId,_loc10_.dropId);
         var _loc3_:String = Unify.replaces(_loc10_.tips2,[_loc4_]);
         this.createTitleText(150,507,340,_loc3_);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Object = param1.currentTarget;
         this.newDispatchEvent("event-click",_loc2_.data,_loc2_.param);
      }
      
      protected function addIcon() : void
      {
         var _loc1_:int = int(SDProxy.getSDVo().roleIconId.split(";")[0]);
         var _loc3_:RoleIconVo = Unify.vo(_loc1_,"RoleIcon");
         var _loc2_:IconLoad = new IconLoad();
         this.getMc("content").addChild(_loc2_);
         _loc2_.load(_loc2_.getIconUrlByType("role",_loc3_.activityBodyIcon));
      }
   }
}

