package modules.freeMaze.view.map
{
   import flash.display.Sprite;
   import modules.freeMaze.model.DataEdit;
   import modules.freeMaze.model.FMProxy;
   import modules.freeMaze.model.SkinDataManager;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.view.edit.BasicEdit;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class MapEditTool extends BasicEdit
   {
      
      private var maps:Array = [];
      
      private var lineMaps:Array = [];
      
      private var lineContainer:Sprite = new Sprite();
      
      private var container:Sprite = new Sprite();
      
      private var dataEdit:DataEdit;
      
      public function MapEditTool()
      {
         super();
         this.addChild(container);
         this.addChild(lineContainer);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:MapItem = null;
         this.clearData();
         var _loc4_:Object = JSON.parse(String(param1));
         var _loc5_:int = Unify.objLength(_loc4_);
         SkinDataManager.getIns().initSelectSkin(_loc4_.skin);
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc2_ = _loc6_ + 1;
            if(_loc4_.hasOwnProperty(_loc2_))
            {
               _loc3_ = new MapItem();
               _loc3_.id = _loc2_;
               container.addChild(_loc3_);
               maps.push(_loc3_);
            }
            _loc6_++;
         }
         LayoutManager.displayCircle(maps,410,205,135,2 * 3.141592653589793,3.141592653589793 / 2,0,0,30);
         for each(_loc3_ in maps)
         {
            _loc3_.updateBtn(maps.length);
         }
         FMProxy.setMapData(maps);
         this.initData(_loc4_);
         this.clickOpen();
      }
      
      private function initData(param1:Object) : void
      {
         dataEdit = new DataEdit(maps);
         dataEdit.createData(param1,this);
      }
      
      private function clearData() : void
      {
         for each(var _loc1_:MapItem in maps)
         {
            _loc1_.removeFromParent(true);
            _loc1_ = null;
         }
         maps.length = 0;
         lineContainer.removeChildren();
      }
      
      private function clickOpen() : void
      {
         for each(var _loc1_:MapItem in maps)
         {
            _loc1_.newAddEventListener("event-click",onClick);
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:MapItem = param1.currentTarget as MapItem;
         if("line" == param1.data)
         {
            this.drawLine(_loc2_);
         }
         else
         {
            FMConst.editRoomId = _loc2_.roomVo.roomId;
            this.newDispatchEvent("ROOM_EDIT",_loc2_.roomVo);
            this.removeLineMaps();
         }
      }
      
      public function redrawLine() : void
      {
         lineContainer.removeChildren();
         dataEdit.createData(null,this);
      }
      
      public function drawLine(param1:MapItem) : void
      {
         var _loc3_:MapItem = null;
         var _loc2_:Sprite = null;
         param1.select = true;
         lineMaps.push(param1);
         if(lineMaps.length == 2)
         {
            param1 = lineMaps[0];
            _loc3_ = lineMaps[1];
            if(param1.id != _loc3_.id)
            {
               param1.pushDoorId(_loc3_.id);
               _loc3_.pushDoorId(param1.id);
               _loc2_ = new Sprite();
               lineContainer.addChild(_loc2_);
               _loc2_.graphics.lineStyle(2,16776960);
               _loc2_.graphics.moveTo(param1.cx,param1.cy);
               _loc2_.graphics.lineTo(_loc3_.cx,_loc3_.cy);
            }
            this.removeLineMaps();
         }
      }
      
      public function removeLineMaps() : void
      {
         for each(var _loc1_:MapItem in lineMaps)
         {
            _loc1_.select = false;
         }
         lineMaps.length = 0;
      }
      
      public function get editData() : String
      {
         return dataEdit.editData;
      }
   }
}

