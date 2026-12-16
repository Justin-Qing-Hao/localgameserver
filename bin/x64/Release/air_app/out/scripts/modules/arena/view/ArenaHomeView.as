package modules.arena.view
{
   import com.ywxgame.models.manager.EveryWeekSetting;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ChallengeVo;
   import modules.arena.model.ArenaProxy;
   import modules.arena.view.item.ItemHome;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class ArenaHomeView extends BasicView
   {
      
      protected var items:Array = [];
      
      protected var txtNum:TextField;
      
      protected var max:int;
      
      public function ArenaHomeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("homePanel");
         super.render();
         var _loc1_:TextField = createTextField(243,130,300,25,"left",18);
         _loc1_.text = "【点击头像可进行挑战】\t\t\t\t\t今日剩余挑战次数：";
         txtNum = createTextField(778,130,20,25,"left",18);
         createItem();
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemHome = null;
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            _loc1_ = new ItemHome(this,this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.newAddEventListener("start",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,4,10,5,247,165);
         Unify.hide(items);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc3_:ItemHome = null;
         var _loc2_:Array = param1.recommend;
         Unify.hide(items);
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc3_ = items[_loc6_];
            _loc3_.visible = true;
            _loc3_.setPower(param1);
            _loc3_.setData(_loc2_[_loc6_]);
            _loc6_++;
         }
         var _loc5_:ChallengeVo = ArenaProxy.challengeVo;
         max = _loc5_.jjcChallengeNum.split(";")[DateModelManager.getIns().week];
         var _loc4_:Object = EveryWeekSetting.getIns().arenaSetting.week;
         if(_loc4_ == null)
         {
            _loc4_ = {};
         }
         update();
      }
      
      public function update() : void
      {
         var _loc1_:Object = EveryWeekSetting.getIns().arenaSetting.week;
         txtNum.text = String(max - (_loc1_[DateModelManager.getIns().week] || 0));
      }
      
      public function get isCanFind() : Boolean
      {
         if(int(txtNum.text) > 0)
         {
            return false;
         }
         return true;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

