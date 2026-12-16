package modules.freeMaze.view
{
   import flash.display.SimpleButton;
   import localfix.LocalFreeMazeUI;
   import models.GameData;
   import models.vo.module.FreeMazeCommon;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.freeMaze.model.FMRoomVo;
   import modules.freeMaze.model.KeyDataManager;
   import modules.freeMaze.model.MazeDataManager;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.utils.FMUnify;
   import modules.freeMaze.view.game.EditAndPaly;
   import modules.freeMaze.view.game.Recommend;
   import modules.freeMaze.view.game.Upload;
   import modules.freeMaze.view.map.MapEditTool;
   import org.moon.event.MoonEvent;
   
   public class FMEditView extends BasicView
   {
      
      private var mapEditTool:MapEditTool;
      
      private var upload:Upload;
      
      private var editAndPlay:EditAndPaly;
      
      private var recommend:Recommend;
      
      private var btnRcommend:SimpleButton;
      
      public function FMEditView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("editorToolMap");
         super.render();
         upload = new Upload();
         upload.newAddEventListener("event-click",onUpload);
         mapEditTool = new MapEditTool();
         mapEditTool.newAddEventListener("ROOM_EDIT",editRoom);
         editAndPlay = new EditAndPaly();
         editAndPlay.newAddEventListener("CHECK_UPLOAD",onUpdateUpload);
         editAndPlay.newAddEventListener("CLOSE_VIEW",onCloseEdit);
         recommend = new Recommend();
         recommend.newAddEventListener("event-click",onRecommend);
         btnRcommend = this.getBtn("btn_recommend");
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(562);
         LocalFreeMazeUI.editor(this,mainPanel);
      }
      
      private function onCloseEdit(param1:MoonEvent) : void
      {
         mapEditTool.redrawLine();
         this.saveData();
      }
      
      private function onUpdateUpload(param1:MoonEvent) : void
      {
         upload.setData(mapEditTool.editData);
         upload.update(param1.data);
      }
      
      protected function editRoom(param1:MoonEvent) : void
      {
         FMConst.currState = 2;
         this.addChild(editAndPlay);
         editAndPlay.editRoom(param1.data as FMRoomVo);
      }
      
      protected function onRecommend(param1:MoonEvent) : void
      {
         this.newDispatchEvent("up recommend",param1.data);
      }
      
      protected function onUpload(param1:MoonEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:String = null;
         if(FMConst.currState == 13)
         {
            _loc3_ = FMConst.mazeName;
            _loc4_ = mapEditTool.editData;
            _loc2_ = String(param1.data);
            this.newDispatchEvent("event-click",{
               "name":_loc3_,
               "data":_loc4_,
               "token":_loc2_
            });
            upload.removeFromParent();
         }
         else
         {
            this.addChild(editAndPlay);
            editAndPlay.playGame();
         }
      }
      
      public function createMap() : void
      {
         this.addChild(mapEditTool);
      }
      
      public function openRecommend() : void
      {
         this.addChild(recommend);
         recommend.update();
      }
      
      public function openUpload() : void
      {
         upload.initData();
         this.addChild(upload);
      }
      
      public function play() : void
      {
         if(mapEditTool.parent)
         {
            FMConst.currState = 3;
            this.addChild(editAndPlay);
            editAndPlay.playGame();
            KeyDataManager.getIns().init();
         }
      }
      
      public function playRecord() : void
      {
         if(mapEditTool.parent)
         {
            FMConst.currState = 3;
            this.addChild(editAndPlay);
            editAndPlay.playGame();
            editAndPlay.playRecord();
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(mapEditTool)
         {
            _loc3_ = MazeDataManager.getIns().getCurrMaze().pos;
            _loc2_ = int(FreeMazeCommon.countDown.split(";")[_loc3_]);
            editAndPlay.setCountDown(_loc2_);
            this.addChild(mapEditTool);
            mapEditTool.setData(param1);
            FMConst.isGameTime = false;
         }
         this.updateBtn();
      }
      
      public function updateBtn() : void
      {
         var _loc1_:Boolean = MazeDataManager.getIns().getCurrMaze().isRelease;
         this.buttonIsGray(btnRcommend,!_loc1_);
         if(FMUnify.recommendRemainTime > GameData.serverTime)
         {
            help.tip.removeEvent(btnRcommend.name);
            help.displayEvent(btnRcommend.name,0,FMUnify.getRecommendTime(2,0));
         }
      }
      
      public function saveData() : void
      {
         var _loc1_:String = FMConst.mazeName;
         LocalFreeMazeUI.writeDraft(_loc1_,mapEditTool.editData);
      }
      
      public function removeEditData() : void
      {
         mapEditTool.removeLineMaps();
      }
      
      override public function dispose() : void
      {
         if(mapEditTool)
         {
            mapEditTool.removeFromParent(true);
            mapEditTool = null;
            upload.removeFromParent(true);
            upload = null;
            editAndPlay.removeFromParent(true);
            editAndPlay = null;
            recommend.removeFromParent(true);
            recommend = null;
         }
         super.dispose();
      }
   }
}

