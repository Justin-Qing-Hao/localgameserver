package modules.sweep.view
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SweepVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevBar;
   
   public class SweepNextPrevView extends BasicView
   {
      
      private var bar:McNextPrevBar;
      
      private var levels:Array = [];
      
      public function SweepNextPrevView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         bar = new McNextPrevBar();
         bar.createPageBar(195,142,240);
         bar.newAddEventListener("change",onUpage);
         this.addChild(bar);
      }
      
      protected function onUpage(param1:MoonEvent) : void
      {
         var _loc3_:LevelConfigVO = levels[int(param1.data) - 1];
         var _loc2_:Object = Unify.vo(_loc3_.id,"Sweep");
         this.newDispatchEvent("change",_loc2_);
      }
      
      public function setData(param1:SweepVo) : void
      {
         var _loc7_:int = 0;
         var _loc3_:* = 0;
         var _loc9_:Array = null;
         var _loc8_:int = 0;
         var _loc5_:LevelConfigVO = null;
         var _loc6_:SweepVo = null;
         var _loc4_:Boolean = false;
         var _loc2_:LevelConfigVO = ItemVoManager.getIns().getLevelConfigVo(param1.id);
         this.visible = _loc2_.difficult == 1;
         if(this.visible)
         {
            _loc7_ = 0;
            _loc3_ = 0;
            _loc9_ = ItemVoManager.getIns().getLevelVos();
            Unify.arraySortByParam(_loc9_,"id");
            _loc8_ = 0;
            while(_loc8_ < _loc9_.length)
            {
               _loc5_ = _loc9_[_loc8_];
               if(_loc5_.isShowList == 1 && _loc5_.difficult == 1)
               {
                  _loc6_ = Unify.vo(_loc5_.id,"Sweep");
                  if(_loc6_)
                  {
                     _loc4_ = ItemVoManager.getIns().isPassLevel(_loc6_.openSweepDungeonId);
                     if(_loc4_ && checkPrevPass(_loc5_))
                     {
                        levels.push(_loc5_);
                        _loc7_++;
                        if(_loc5_.id == param1.id)
                        {
                           _loc3_ = _loc7_;
                        }
                     }
                  }
               }
               _loc8_++;
            }
            bar.setTotal(levels.length);
            bar.setCurrent(_loc3_);
         }
      }
      
      private function checkPrevPass(param1:LevelConfigVO) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:Array = param1.prevId.split(";");
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(ItemVoManager.getIns().isPassLevel(int(_loc3_[_loc4_])))
            {
               _loc2_++;
            }
            _loc4_++;
         }
         return _loc2_ == _loc3_.length;
      }
   }
}

