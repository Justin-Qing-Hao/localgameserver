package modules.teams
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.vo.AssetVO;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.vo.LandDataVO;
   import models.vo.TeamVO;
   import models.vo.module.PropVo;
   import modules.ModulesBase;
   
   public class TeamView extends ModulesBase
   {
      
      private var _mc:MovieClip;
      
      private var btn_lbanClass:Class;
      
      private var vos:Vector.<PropVo>;
      
      private var _currentProp:PropVo;
      
      private var landData:LandDataVO;
      
      private var txt_d1:TextField;
      
      private var txt_d2:TextField;
      
      private var yb:int;
      
      private var _obj:Object;
      
      private var _mes:Vector.<TeamMemberItemView> = new Vector.<TeamMemberItemView>();
      
      private var _loadingData:Boolean;
      
      public function TeamView(param1:Vector.<AssetVO>, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0, param5:Object = null)
      {
         _obj = param5;
         super(param1,param2,param3,param4);
      }
      
      public function get obj() : Object
      {
         return _obj;
      }
      
      override protected function drawUI() : void
      {
         super.drawUI();
         var _loc1_:Class = _ass.getClass("team") as Class;
         _mc = new _loc1_();
         addChild(_mc);
         _mc.btn_enter.addEventListener("click",onBtnEnterClick);
         _mc.btn_close.addEventListener("click",onBtnCloseClick);
         var _loc2_:TeamVO = _obj.team;
         _mc.txt_name = buildText(_mc.txt_name);
         var _loc3_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc2_.dungeonId);
         _mc.txt_name.text = _loc3_.name;
         _mc.txt_prop = buildText(_mc.txt_prop);
         showMem();
      }
      
      public function onPingWaitingRoom(param1:Object) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _mes.length)
         {
            _mes[_loc2_].ping(param1);
            _loc2_++;
         }
      }
      
      public function updateTeamVO(param1:TeamVO) : void
      {
         var _loc2_:TeamVO = _obj.team;
         if(_loc2_.roomId == param1.roomId)
         {
            _obj.team = param1;
            showMem();
         }
      }
      
      private function showMem() : void
      {
         var _loc1_:Class = null;
         var _loc3_:TeamMemberItemView = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:TeamVO = _obj.team;
         _loc1_ = _ass.getClass("teamMember") as Class;
         _loc4_ = 0;
         while(_loc4_ < _mes.length)
         {
            _loc3_ = _mes[_loc4_];
            _loc3_.Destroy();
            _loc4_++;
         }
         _mes.length = 0;
         _loc5_ = 0;
         while(_loc5_ < _loc2_.members.length)
         {
            _loc3_ = new TeamMemberItemView(_ass,_loc2_.members[_loc5_]);
            addChild(_loc3_);
            _loc3_.x = 100 + _loc5_ * 260;
            _loc3_.y = 218;
            _mes.push(_loc3_);
            _loc5_++;
         }
      }
      
      private function onBtnEnterClick(param1:MouseEvent) : void
      {
         if(_loadingData)
         {
            return;
         }
         _loadingData = true;
         var _loc2_:TeamVO = _obj.team;
         ApplicationFacade.getInstance().sendNotification("cmdTeamOperate",{
            "op":4,
            "back":onComplete,
            "dungeonId":_loc2_.dungeonId,
            "roomId":_loc2_.roomId
         });
      }
      
      private function onComplete() : void
      {
      }
      
      private function onBtnCloseClick(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().removeMediator("TeamViewMediator");
      }
      
      private function buildText(param1:TextField) : TextField
      {
         var _loc3_:TextField = new TextField();
         _loc3_.embedFonts = true;
         var _loc2_:TextFormat = param1.defaultTextFormat;
         _loc3_.defaultTextFormat = _loc2_;
         param1.visible = false;
         _loc3_.x = param1.x;
         _loc3_.y = param1.y;
         _loc3_.width = param1.width;
         param1.parent.addChild(_loc3_);
         _loc3_.filters = param1.filters;
         _loc3_.selectable = false;
         return _loc3_;
      }
      
      override public function Destroy() : void
      {
         var _loc2_:TeamMemberItemView = null;
         var _loc3_:int = 0;
         super.Destroy();
         if(_mc && _mc.btn_seed)
         {
            _mc.btn_close.removeEventListener("click",onBtnCloseClick);
            _mc.btn_enter.removeEventListener("click",onBtnEnterClick);
         }
         _loc3_ = 0;
         while(_loc3_ < _mes.length)
         {
            _loc2_ = _mes[_loc3_];
            _loc2_.Destroy();
            _loc3_++;
         }
         _mes.length = 0;
         if(_mc && _mc.btn_tips)
         {
         }
         var _loc1_:TeamVO = _obj.team;
         ApplicationFacade.getInstance().sendNotification("cmdTeamOperate",{
            "op":3,
            "back":null,
            "roomId":_loc1_.roomId
         });
      }
   }
}

