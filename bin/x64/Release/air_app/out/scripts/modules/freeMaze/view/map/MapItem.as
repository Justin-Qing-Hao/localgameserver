package modules.freeMaze.view.map
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.freeMaze.model.FMRoomVo;
   import modules.freeMaze.view.edit.BasicEdit;
   import modules.utils.Unify;
   
   public class MapItem extends BasicEdit
   {
      
      private var room:FMRoomVo = new FMRoomVo();
      
      private var _select:Boolean;
      
      private var _id:int;
      
      private var mark:Sprite;
      
      private var mh:Number;
      
      private var mw:Number;
      
      private var txt:TextField;
      
      private var title:MovieClip;
      
      private var num4s:Object = {};
      
      private var num5s:Object = {};
      
      private var num6s:Object = {};
      
      public const LINE:String = "line";
      
      public const EDIT:String = "edit";
      
      public function MapItem()
      {
         super();
         this.mainPanel = this.addMovieClip("mapItem");
         this.title = this.mainPanel.title;
         var _loc1_:int = 15;
         mw = this.mainPanel.width >> 1;
         mh = this.mainPanel.height - _loc1_ >> 1;
         mark = new Sprite();
         mark.graphics.beginFill(16777215);
         mark.graphics.drawCircle(mw,mh,3);
         var _loc2_:SimpleButton = this.getBtn("line");
         _loc2_.x = mainPanel.width - _loc2_.width >> 1;
         _loc2_.y = mainPanel.height - _loc2_.height - _loc1_ >> 1;
         txt = this.createTextField(2,35,15,23,"center",16,16776960);
         this.title.addChild(txt);
         this.addBtnEventByName("line");
         this.addBtnEventByName("edit");
         initBtnPosData();
      }
      
      private function initBtnPosData() : void
      {
         num4s[1] = {
            "x1":4,
            "y1":4,
            "x2":53,
            "y2":6
         };
         num4s[2] = {
            "x1":87,
            "y1":3,
            "x2":53,
            "y2":86
         };
         num4s[3] = {
            "x1":4,
            "y1":49,
            "x2":53,
            "y2":86
         };
         num4s[4] = {
            "x1":4,
            "y1":5,
            "x2":3,
            "y2":86
         };
         num5s[1] = {
            "x1":4,
            "y1":4,
            "x2":53,
            "y2":6
         };
         num5s[2] = {
            "x1":87,
            "y1":3,
            "x2":53,
            "y2":86
         };
         num5s[3] = {
            "x1":85,
            "y1":4,
            "x2":53,
            "y2":86
         };
         num5s[4] = {
            "x1":4,
            "y1":5,
            "x2":3,
            "y2":86
         };
         num5s[5] = {
            "x1":4,
            "y1":5,
            "x2":3,
            "y2":86
         };
         num6s[1] = {
            "x1":4,
            "y1":4,
            "x2":53,
            "y2":6
         };
         num6s[2] = {
            "x1":87,
            "y1":3,
            "x2":4,
            "y2":6
         };
         num6s[3] = {
            "x1":87,
            "y1":3,
            "x2":53,
            "y2":85
         };
         num6s[4] = {
            "x1":86,
            "y1":49,
            "x2":4,
            "y2":85
         };
         num6s[5] = {
            "x1":4,
            "y1":5,
            "x2":4,
            "y2":85
         };
         num6s[6] = {
            "x1":4,
            "y1":4,
            "x2":53,
            "y2":6
         };
      }
      
      public function updateBtn(param1:*) : void
      {
         var _loc2_:Object = null;
         var _loc3_:SimpleButton = this.getBtn("edit");
         title;
         if(param1 == 4)
         {
            _loc2_ = num4s;
         }
         else if(param1 == 5)
         {
            _loc2_ = num5s;
         }
         else if(param1 == 6)
         {
            _loc2_ = num6s;
         }
         var _loc4_:Object = _loc2_[id];
         title.x = _loc4_.x1;
         title.y = _loc4_.y1;
         _loc3_.x = _loc4_.x2;
         _loc3_.y = _loc4_.y2;
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.newDispatchEvent("event-click",param1.currentTarget.name);
      }
      
      public function get id() : int
      {
         return _id;
      }
      
      public function set id(param1:int) : void
      {
         _id = param1;
         room.roomId = id;
         txt.text = "" + id;
      }
      
      public function get cx() : Number
      {
         return this.x + mw;
      }
      
      public function get cy() : Number
      {
         return this.y + mh;
      }
      
      public function get select() : Boolean
      {
         return _select;
      }
      
      public function get roomVo() : FMRoomVo
      {
         return room;
      }
      
      public function set roomData(param1:Object) : void
      {
         room.buildFromObject(param1);
      }
      
      public function pushDoorId(param1:int) : void
      {
         var _loc4_:int = 0;
         if(room.door[param1] == null)
         {
            _loc4_ = 200;
            room.door[param1] = {
               "id":param1,
               "x":_loc4_ + Unify.objLength(room.door) * 86,
               "y":0
            };
            loop0:
            for each(var _loc2_:Object in room.door)
            {
               for each(var _loc3_:Object in room.door)
               {
                  if(_loc2_.id != _loc3_.id && (_loc2_.x == _loc3_.x && _loc2_.y == _loc3_.y))
                  {
                     _loc2_.x = _loc4_;
                     break loop0;
                  }
               }
            }
         }
      }
      
      public function set select(param1:Boolean) : void
      {
         _select = param1;
         if(_select)
         {
            this.addChild(mark);
         }
         else if(this.contains(mark))
         {
            this.removeChild(mark);
         }
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("line");
         this.removeBtnEventByName("edit");
         room.clearData();
         room = null;
         super.dispose();
      }
   }
}

