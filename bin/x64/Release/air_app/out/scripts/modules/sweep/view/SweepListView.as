package modules.sweep.view
{
   import flash.display.MovieClip;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SweepVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import org.moon.ListBar;
   import org.moon.event.MoonEvent;
   
   public class SweepListView extends BasicView
   {
      
      private var listBar:ListBar;
      
      private var index:int;
      
      private var btnmc:MovieClip;
      
      private var names:Array = [];
      
      private var sweeps:Array = [];
      
      public function SweepListView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         btnmc = MaterialManager.getIns().getMovieClip("btn_list");
         this.addChild(btnmc);
      }
      
      public function setData(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:SweepVo = null;
         var _loc2_:Array = ItemVoManager.getIns().getConfigVosByKey("Sweep");
         Unify.arraySortByParam(_loc2_,"id");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.type == param1)
            {
               sweeps.push(_loc3_);
               names.push(_loc3_.name);
            }
            _loc4_++;
         }
         this.createListBar();
      }
      
      private function createListBar() : void
      {
         index = 0;
         listBar = CreateComponent.createListBar(listBar,names,onListBar,btnmc,236,147);
         this.addChild(listBar);
         changeList();
      }
      
      private function onListBar(param1:MoonEvent) : void
      {
         index = int(param1.data);
         changeList();
      }
      
      private function changeList() : void
      {
         this.newDispatchEvent("change",sweeps[index]);
      }
      
      public function checkIndex(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:int = int(param1.id || 0);
         if(sweeps)
         {
            _loc4_ = 0;
            while(_loc4_ < sweeps.length)
            {
               _loc3_ = sweeps[_loc4_];
               if(_loc3_.id == _loc2_)
               {
                  this.newDispatchEvent("change",_loc3_);
                  listBar.updateIndex(_loc4_);
                  return;
               }
               _loc4_++;
            }
         }
      }
   }
}

