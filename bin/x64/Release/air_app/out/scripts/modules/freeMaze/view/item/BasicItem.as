package modules.freeMaze.view.item
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import models.vo.module.FreeMazeItemVo;
   import modules.freeMaze.model.SkinDataManager;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.utils.FMUnify;
   import modules.freeMaze.view.edit.BasicEdit;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class BasicItem extends BasicEdit
   {
      
      protected var _id:int;
      
      protected var _type:String;
      
      protected var items:Array;
      
      protected var data:Object;
      
      protected var iconLoad:IconLoad;
      
      protected var _originalId:int;
      
      protected var itemVo:FreeMazeItemVo;
      
      public var myParent:DisplayObjectContainer;
      
      public function BasicItem()
      {
         super();
      }
      
      public function setData(param1:Object) : void
      {
         data = param1;
         this.update();
      }
      
      public function updateData(param1:Object) : void
      {
         data[param1.name] = param1.value;
         this.newDispatchEvent("update",param1);
      }
      
      public function get originalId() : int
      {
         return _originalId;
      }
      
      public function get id() : int
      {
         return _id;
      }
      
      public function set id(param1:int) : void
      {
         _id = param1;
         doIdHandler();
      }
      
      public function get type() : String
      {
         return _type;
      }
      
      protected function doIdHandler() : void
      {
      }
      
      protected function createItem(param1:String, param2:int) : void
      {
         this._type = param1;
         this.removeChildren();
         var _loc3_:String = FMUnify.getLineName(param1,param2);
         _originalId = int(_loc3_.split("_")[1]);
         itemVo = Unify.vo(_originalId,"FreeMazeItem") as FreeMazeItemVo;
         this.mainPanel = this.addMovieClip(_loc3_);
         if(FMConst.isPlayAnation == false)
         {
            this.mainPanel.stop();
         }
      }
      
      protected function createDragArea() : void
      {
         if(!FMUnify.isPlayTest)
         {
            this.graphics.lineStyle(1,16777215);
            this.graphics.beginFill(0,0.3);
            this.graphics.drawCircle(0,0,6);
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = int(this.data.r || 0);
         this.rotation = _loc1_;
         var _loc2_:int = SkinDataManager.getIns().getSelectSkin(originalId);
         if(_loc2_ > 0)
         {
            if(this.type == "snare")
            {
               this.loadItems(_loc2_);
            }
            else
            {
               this.load(_loc2_);
            }
         }
      }
      
      public function play() : void
      {
         var _loc1_:MovieClip = this.mainPanel;
         if(_loc1_ && itemVo.isPlay == 1)
         {
            if(_loc1_.totalFrames > 1)
            {
               if(isForward)
               {
                  _loc1_.nextFrame();
                  if(_loc1_.currentFrame == _loc1_.totalFrames)
                  {
                     _loc1_.gotoAndStop(1);
                  }
               }
               else
               {
                  _loc1_.prevFrame();
                  if(_loc1_.currentFrame == 1)
                  {
                     _loc1_.gotoAndStop(_loc1_.totalFrames);
                  }
               }
            }
         }
      }
      
      public function get isForward() : Boolean
      {
         var _loc1_:int = int(this.data.s || 1);
         return _loc1_ == 1;
      }
      
      public function alonePlay() : void
      {
         this.mainPanel.play();
      }
      
      public function get grandsons() : Array
      {
         return items;
      }
      
      protected function load(param1:int) : void
      {
         if(this.contains(mainPanel))
         {
            iconLoad = new IconLoad();
            iconLoad.newAddEventListener("complete",loadComplete);
            iconLoad.load(iconLoad.getIconUrlByType("freeMaze",param1 + "_" + _originalId + ".png"));
            this.addChildAt(iconLoad,0);
         }
      }
      
      protected function loadComplete(param1:MoonEvent) : void
      {
         if(this.contains(mainPanel))
         {
            this.removeChild(mainPanel);
         }
      }
      
      protected function loadItems(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         if(items.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < items.length)
            {
               _loc2_ = items[_loc3_];
               _loc2_.removeChildren();
               iconLoad = new IconLoad();
               iconLoad.load(iconLoad.getIconUrlByType("freeMaze",param1 + "_" + originalId + ".png"));
               _loc2_.addChildAt(iconLoad,0);
               _loc3_++;
            }
         }
      }
   }
}

