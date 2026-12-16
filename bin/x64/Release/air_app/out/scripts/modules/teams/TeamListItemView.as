package modules.teams
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.frame.ViewBasic;
   import com.wdcgame.net.AssetItem;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.vo.TeamVO;
   
   public class TeamListItemView extends ViewBasic
   {
      
      private var _mc:MovieClip;
      
      private var tvo:TeamVO;
      
      private var _loadingData:Boolean;
      
      public function TeamListItemView(param1:Class, param2:TeamVO)
      {
         super(param1);
         this.tvo = param2;
         _mc = new param1();
         addChild(_mc);
         if(param2.members.length == 0)
         {
            return;
         }
         _mc.txt_name = buildText(_mc.txt_name);
         _mc.txt_levname = buildText(_mc.txt_levname);
         _mc.txt_members = buildText(_mc.txt_members);
         _mc.txt_name.text = "队长：" + param2.members[0].name.toString();
         _mc.btn_join.addEventListener("click",onBtnJoinClick);
         _mc.txt_members.text = param2.members.length + "/" + 2;
      }
      
      private function onC(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         var _loc2_:Bitmap = new Bitmap(_loc3_.bitmap.bitmapData);
         _loc2_.x = -_loc2_.width / 2;
         _loc2_.y = -_loc2_.height / 2;
         _mc.mc_pic.addChild(_loc2_);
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
      
      private function onBtnJoinClick(param1:MouseEvent) : void
      {
         var _loc3_:int = tvo.dungeonId;
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc3_);
         var _loc4_:Boolean = _loc2_.getCanEnter(true);
         if(_loc4_)
         {
            if(_loadingData)
            {
               return;
            }
            _loadingData = true;
            ApplicationFacade.getInstance().sendNotification("cmdTeamOperate",{
               "op":2,
               "roomId":tvo.roomId,
               "back":onComplete
            });
         }
      }
      
      private function onComplete() : void
      {
         _loadingData = false;
      }
   }
}

