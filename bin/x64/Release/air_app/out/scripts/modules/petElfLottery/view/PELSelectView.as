package modules.petElfLottery.view
{
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class PELSelectView extends BasicView
   {
      
      public function PELSelectView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc1_:McButton = null;
         var _loc4_:TextField = null;
         mainPanel = addMovieClipAt("selectPanel");
         super.render();
         var _loc3_:Array = PetHorseManager.getIns().getPetElfLotteryTbs();
         var _loc2_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc6_];
            _loc1_ = this.createMcButton(null,mainPanel,"selectItem");
            _loc4_ = this.createTextField(13,9,114,30,"center",22,16777215,true,39372);
            _loc4_.text = _loc5_.name;
            _loc1_.buttonmc.addChild(_loc4_);
            _loc1_.name = String(_loc6_);
            _loc2_.push(_loc1_.buttonmc);
            _loc6_++;
         }
         Unify.displayRank(_loc2_,3,12,12,234,232);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.currentTarget.name);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

