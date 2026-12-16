package viewers.container.uis
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.wui.components.Component;
   import com.ywxgame.models.manager.PetHorseManager;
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
   
   public class FriendRqeuestPetQcViewer extends Component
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
      
      public function FriendRqeuestPetQcViewer(param1:Object, param2:DisplayObject, param3:Number, param4:Number)
      {
         var _loc9_:int = 0;
         var _loc11_:Object = null;
         var _loc5_:int = 0;
         var _loc12_:MovieClip = null;
         var _loc10_:int = 0;
         this.data = param1;
         this.addEventListener("enterFrame",FOCUS_IN);
         var _loc8_:Class = ModelManager.getMissionClass("normalBg");
         var _loc13_:Scale9Image = new Scale9Image(new _loc8_());
         addChild(_loc13_);
         _loc13_.width = 415;
         _loc13_.height = 217;
         _loc13_.x = -_loc13_.width / 2;
         _loc13_.y = -_loc13_.height / 2;
         var _loc7_:Class = ModelManager.getMissionClass("whoRequestPetQc");
         this._mc = new _loc7_();
         this.graphics.beginFill(0,0.3);
         this.graphics.drawRect(-500,-300,1000,600);
         this.graphics.endFill();
         this.addChild(_mc);
         _txt_reqName = createTextField(-137,-69,100,"left",20,0);
         _txt_reqName.text = param1.name;
         _txt_time = createTextField(112,52,40,"center",14,6233605);
         _txt_time.text = "(" + _countDown + ")";
         addChild(_txt_reqName);
         addChild(_txt_time);
         var _loc6_:Number = 0;
         var _loc14_:Array = param1.pets;
         _loc9_ = 0;
         while(_loc9_ < _loc14_.length)
         {
            _loc11_ = _loc14_[_loc9_];
            _loc5_ = int(_loc11_.facadeId || 0);
            _loc6_ += _loc11_.fightPower;
            _loc12_ = _mc["mc_icon1_" + (_loc9_ + 1)];
            _loc12_.scaleX = -1;
            _loc12_.x += _loc12_.width;
            if(_loc5_ > 0)
            {
               _loc10_ = PetHorseManager.getIns().getResourceId(_loc5_,_loc11_.sex);
               CreateComponent.getPetHeadByResourceId(_loc12_,_loc10_);
            }
            else
            {
               CreateComponent.getPetHead(_loc12_,_loc11_.id,_loc11_.sex);
            }
            _loc9_++;
         }
         _txt_fightPower = createTextField(6,-34,100,"left",20,16711680);
         _txt_fightPower.text = "战力：" + _loc6_;
         addChild(_txt_fightPower);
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
            "op":51,
            "param":{
               "isAgree":0,
               "targetId":data.uid,
               "token":data.token
            }
         });
         ApplicationFacade.getInstance().removeMediator("FriendRqeuestPetQcViewerMediator");
      }
      
      private function onQcClick() : void
      {
         CommandModelManager.pause();
         ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
            "op":51,
            "param":{
               "isAgree":1,
               "targetId":data.uid,
               "token":data.token
            }
         });
         ApplicationFacade.getInstance().removeMediator("FriendRqeuestPetQcViewerMediator");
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

