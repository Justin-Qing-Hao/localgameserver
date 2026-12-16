package modules.teams
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.frame.ViewBasic;
   import com.wdcgame.net.AssetItem;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.vo.TeamMemberVO;
   import models.vo.UserVO;
   import viewers.component.ManDisplay;
   
   public class TeamMemberItemView extends ViewBasic
   {
      
      private var _mc:MovieClip;
      
      private var memvo:TeamMemberVO;
      
      private var _roleDisplay:ManDisplay;
      
      private var _ass:AssetItem;
      
      public function TeamMemberItemView(param1:AssetItem, param2:TeamMemberVO)
      {
         var _loc9_:int = 0;
         var _loc7_:MovieClip = null;
         _ass = param1;
         var _loc5_:Class = _ass.getClass("teamMember") as Class;
         super(_loc5_);
         this.memvo = param2;
         _mc = new _loc5_();
         addChild(_mc);
         _mc.txt_name = buildText(_mc.txt_name);
         _mc.txt_name.text = "" + memvo.name;
         _mc.mc_captain.visible = _mc.btn_kick.visible = false;
         if(memvo.isCaptain)
         {
            _mc.mc_captain.visible = true;
         }
         _mc.btn_kick.addEventListener("click",onBtnKickClick);
         var _loc4_:Array = "123467890".split("");
         var _loc10_:Number = 82;
         var _loc8_:Number = 257;
         var _loc3_:Class = _ass.getClass("num") as Class;
         _loc9_ = 0;
         while(_loc9_ < _loc4_.length)
         {
            _loc7_ = new _loc3_();
            _loc7_.mouseChildren = _loc7_.mouseEnabled = false;
            _loc7_.cacheAsBitmap = true;
            _loc7_.gotoAndStop(int(_loc4_[_loc9_]) + 1);
            addChild(_loc7_);
            _loc7_.x = _loc10_;
            _loc7_.y = _loc8_;
            _loc10_ += 16;
            _loc9_++;
         }
         var _loc6_:UserVO = new UserVO();
         _roleDisplay = new ManDisplay(2001,_loc6_,110,194);
         addChild(_roleDisplay.gameObject);
      }
      
      private function buildText(param1:TextField, param2:Boolean = false) : TextField
      {
         var _loc4_:TextField = new TextField();
         _loc4_.embedFonts = true;
         var _loc3_:TextFormat = param1.defaultTextFormat;
         if(_loc4_)
         {
            _loc4_.multiline = param2;
            _loc4_.wordWrap = param2;
         }
         _loc4_.defaultTextFormat = _loc3_;
         param1.visible = false;
         _loc4_.x = param1.x;
         _loc4_.y = param1.y;
         _loc4_.width = param1.width;
         _loc4_.height = param1.height;
         param1.parent.addChild(_loc4_);
         _loc4_.filters = param1.filters;
         _loc4_.selectable = false;
         _loc4_.mouseEnabled = false;
         return _loc4_;
      }
      
      private function onBtnKickClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdTeamOperate",{
            "op":6,
            "roomId":memvo.roomId,
            "targetPlayerId":memvo.playerId
         });
      }
      
      public function ping(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(this.memvo.playerId == param1.playerId)
         {
            _loc2_ = 1;
            if(param1.time <= 50)
            {
               _loc2_ = 1;
            }
            else if(param1.time > 50 && param1.time <= 100)
            {
               _loc2_ = 2;
            }
            else
            {
               _loc2_ = 3;
            }
            this._mc.mc_xh.gotoAndStop(_loc2_);
         }
      }
      
      override public function Destroy() : void
      {
         if(_roleDisplay)
         {
            _roleDisplay.Destroy();
            _roleDisplay = null;
         }
         super.Destroy();
      }
   }
}

