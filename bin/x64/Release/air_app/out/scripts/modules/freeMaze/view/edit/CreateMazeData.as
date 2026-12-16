package modules.freeMaze.view.edit
{
   import localfix.LocalFreeMazeUI;
   import models.proxys.RequestProxy;
   import modules.freeMaze.model.DataEdit;
   import modules.freeMaze.model.SkinDataManager;
   import modules.freeMaze.utils.FMUnify;
   import modules.freeMaze.view.map.MapItem;
   import org.moon.sun.McPassword;
   
   public class CreateMazeData extends BasicEdit
   {
      
      private var len:int;
      
      public function CreateMazeData()
      {
         super();
      }
      
      public function setLenght(param1:int) : void
      {
         len = param1;
      }
      
      public function open() : void
      {
         this.createMazeName();
      }
      
      private function createMazeName() : void
      {
         var _loc1_:McPassword = new McPassword("请给你的迷宫起个名字！(字数限制10个)");
         _loc1_.addBtnCancel();
         _loc1_.backFunction = onSetNameComplete;
         this.addChild(_loc1_);
         _loc1_.setTxtInput("");
      }
      
      private function onSetNameComplete(param1:String) : void
      {
         var name:String;
         var proxy:RequestProxy;
         if(LocalFreeMazeUI.createNamed(this,param1,this.len))
         {
            return;
         }
         name = param1;
         proxy = new RequestProxy();
         proxy.checkWord({"str":name},function(param1:*):void
         {
            param1 = getNewData(len);
            FMUnify.localData.writeData(name,param1);
            newDispatchEvent("CREATE_MAP_DATA",{
               "name":name,
               "data":param1
            });
         });
      }
      
      public function getNewData(param1:int = 4) : Object
      {
         var _loc6_:int = 0;
         var _loc4_:MapItem = null;
         SkinDataManager.getIns().resetItemIds();
         var _loc2_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < param1)
         {
            _loc4_ = new MapItem();
            this.createBottomFloor(_loc4_);
            _loc4_.id = _loc6_ + 1;
            _loc2_.push(_loc4_);
            _loc6_++;
         }
         var _loc5_:DataEdit = new DataEdit(_loc2_);
         return _loc5_.editData;
      }
      
      private function createBottomFloor(param1:MapItem) : void
      {
         var _loc2_:int = 21000;
         var _loc3_:Number = 551;
         param1.roomVo.floor[_loc2_] = {
            "id":_loc2_,
            "x":0,
            "y":_loc3_
         };
      }
   }
}

