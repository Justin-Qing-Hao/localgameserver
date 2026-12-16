package viewers.container.uis
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.wui.components.Component;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import modules.utils.CreateComponent;
   import org.moon.TextManager;
   import org.moon.WarnBar;
   import org.moon.utils.Scale9Image;
   import viewers.component.IconBase;
   
   public class FriendRqeuestQcViewer extends Component
   {
      
      private var _mc:MovieClip;
      
      private var data:Object;
      
      private var _label:TextField;
      
      private var warnBar:WarnBar;
      
      private var _countDown:int = 10;
      
      private var _txt_reqName:TextField;
      
      private var _txt_role:TextField;
      
      private var _txt_fightPower:TextField;
      
      private var _txt_time:TextField;
      
      private var _delay:uint;
      
      public function FriendRqeuestQcViewer(param1:Object, param2:DisplayObject, param3:Number, param4:Number)
      {
         var _loc6_:ManConfigVO = null;
         var _loc11_:ResourceVO = null;
         var _loc10_:String = null;
         var _loc5_:IconBase = null;
         this.data = param1;
         this.addEventListener("enterFrame",FOCUS_IN);
         var _loc9_:Class = ModelManager.getMissionClass("normalBg");
         var _loc8_:Scale9Image = new Scale9Image(new _loc9_());
         addChild(_loc8_);
         _loc8_.width = 415;
         _loc8_.height = 217;
         _loc8_.x = -_loc8_.width / 2;
         _loc8_.y = -_loc8_.height / 2;
         var _loc7_:Class = ModelManager.getMissionClass("whoRequestQc");
         this._mc = new _loc7_();
         this.graphics.beginFill(0,0.3);
         this.graphics.drawRect(-500,-300,1000,600);
         this.graphics.endFill();
         this.addChild(_mc);
         this._mc["txt_50010"].visible = param1.dungeonId == 50010;
         this._mc["txt_50080"].visible = param1.dungeonId == 50080;
         _txt_reqName = createTextField(-50,-65,100,"left",20,0);
         _txt_reqName.text = param1.name;
         _txt_fightPower = createTextField(-50,-34,100,"left",20,16711680);
         _txt_fightPower.text = "战力：" + param1.fightPower;
         _txt_time = createTextField(112,52,40,"center",14,6233605);
         _txt_time.text = "(" + _countDown + ")";
         addChild(_txt_reqName);
         addChild(_txt_fightPower);
         addChild(_txt_time);
         if(_mc.head)
         {
            _loc6_ = ManModelManager.getIns().getManById(param1.charId);
            _loc11_ = ResourceManager.getIns().getResourceByID(_loc6_.resourceId);
            _loc10_ = _loc11_.getIcon1Url();
            _loc5_ = new IconBase(_loc10_);
            _mc.head.mc.addChild(_loc5_);
            _mc.head.txt_lev.text = param1.hasOwnProperty("level") ? param1.level : 0;
         }
         _delay = setTimeout(do1second,1000);
         super(param2,param3,param4);
      }
      
      protected function FOCUS_IN(param1:Event) : void
      {
         GameFrame.stage.focus = this;
      }
      
      private function do1second() : void
      {
         _countDown = _countDown - 1;
         _txt_time.text = "(" + _countDown + ")";
         if(_countDown <= 1)
         {
            onCancelClick();
         }
         else
         {
            _delay = setTimeout(do1second,1000);
         }
      }
      
      override protected function init() : void
      {
         super.init();
         this._mc.btn_ok.addEventListener("click",onbtn_ok);
         this._mc.btn_cancel.addEventListener("click",onbtn_cancel);
      }
      
      private function onbtn_ok(param1:MouseEvent) : void
      {
         onQcClick();
      }
      
      private function onbtn_cancel(param1:MouseEvent) : void
      {
         onCancelClick();
      }
      
      private function onCancelClick() : void
      {
         if(_delay > 0)
         {
            clearTimeout(_delay);
         }
         ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
            "op":5,
            "param":{
               "isAgree":0,
               "targetId":data.uid,
               "token":data.token
            }
         });
         ApplicationFacade.getInstance().removeMediator("FriendRqeuestQcViewerMediator");
         if(ModelManager.friendRequest.length > 0)
         {
            CommandModelManager.ShowFriendRqeust(ModelManager.friendRequest.shift());
         }
      }
      
      private function onQcClick() : void
      {
         CommandModelManager.pause();
         ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
            "op":5,
            "param":{
               "isAgree":1,
               "targetId":data.uid,
               "dungeonId":data.dungeonId,
               "token":data.token
            }
         });
         ApplicationFacade.getInstance().removeMediator("FriendRqeuestQcViewerMediator");
         CreateComponent.createMask(2);
      }
      
      override protected function onDestroy() : void
      {
         if(_delay > 0)
         {
            clearTimeout(_delay);
            _delay = 0;
         }
         super.onDestroy();
         this._mc.btn_ok.removeEventListener("click",onQcClick);
         this._mc.btn_cancel.removeEventListener("click",onCancelClick);
         this.removeEventListener("enterFrame",FOCUS_IN);
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6) : TextField
      {
         var _loc8_:TextField = new TextField();
         _loc8_.selectable = false;
         _loc8_.mouseEnabled = false;
         _loc8_.autoSize = "left";
         _loc8_.x = param1;
         _loc8_.y = param2;
         _loc8_.width = param3;
         var _loc9_:TextFormat = new TextFormat();
         _loc8_.embedFonts = true;
         _loc9_.leading = param7;
         _loc9_.font = TextManager.fonts[TextManager.fontName];
         _loc9_.size = param5;
         _loc9_.align = param4;
         _loc9_.color = param6;
         _loc8_.defaultTextFormat = _loc9_;
         return _loc8_;
      }
   }
}

