package modules
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.vo.module.DungeonHelperVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SweepVo;
   import modules.utils.Unify;
   
   public class BasicSweepModule extends BasicModule
   {
      
      protected var battleIds:Vector.<Number>;
      
      protected var sweepBtns:Array = [];
      
      public function BasicSweepModule()
      {
         super();
      }
      
      protected function setBattleIds(param1:int) : void
      {
         var _loc2_:DungeonHelperVo = ItemVoManager.getIns().getConfigVoById(param1,"DungeonHelper") as DungeonHelperVo;
         battleIds = _loc2_.shareDailyDungeonId;
      }
      
      protected function initSweepBtn() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         _loc2_ = 0;
         while(_loc2_ < mainPanel.numChildren)
         {
            _loc1_ = mainPanel["s" + _loc2_];
            if(_loc1_)
            {
               this.sweepBtns.push(_loc1_);
               _loc1_.addEventListener("click",onSweep);
            }
            _loc2_++;
         }
         this.checkSweepOpen();
      }
      
      protected function checkSweepOpen() : void
      {
         var _loc5_:int = 0;
         var _loc2_:SimpleButton = null;
         var _loc1_:int = 0;
         var _loc3_:SweepVo = null;
         var _loc4_:Boolean = false;
         Unify.hide(sweepBtns);
         _loc5_ = 0;
         while(_loc5_ < sweepBtns.length)
         {
            _loc2_ = sweepBtns[_loc5_];
            if(_loc5_ < battleIds.length)
            {
               _loc1_ = battleIds[_loc5_];
               _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc1_,"Sweep") as SweepVo;
               _loc4_ = false;
               if(_loc3_)
               {
                  _loc4_ = ItemVoManager.getIns().isPassLevel(_loc3_.openSweepDungeonId);
               }
               _loc2_.visible = _loc4_;
            }
            _loc5_++;
         }
      }
      
      protected function onSweep(param1:MouseEvent) : void
      {
         var _loc3_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc2_:int = battleIds[int(_loc3_.name.split("s")[1]) - 1];
         this.newDispatchEvent("event-click",{
            "id":_loc2_,
            "type":"sweep"
         });
      }
   }
}

