package modules.createTeam.view
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.ywxgame.face.IUpdate;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicViewScroll;
   import modules.createTeam.model.CreateTeamProxy;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class TeamAllBattleView extends BasicViewScroll implements IUpdate
   {
      
      private var levels:Array;
      
      private var mcbtns:Array;
      
      private var posx:int = 304;
      
      private var posy:int = 43;
      
      private var maxx:int;
      
      private var maxy:int;
      
      public function TeamAllBattleView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         createScroll(414,11,430,180);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("allBattle");
         maxx = posx + this.width;
         maxy = posy + this.height;
         this.x = posx;
         this.y = posy;
      }
      
      private function removeButton() : void
      {
         var _loc3_:int = 0;
         var _loc2_:LevelConfigVO = null;
         var _loc1_:McButton = null;
         if(mcbtns)
         {
            _loc3_ = 0;
            while(_loc3_ < mcbtns.length)
            {
               _loc2_ = levels[_loc3_];
               _loc1_ = mcbtns[_loc3_];
               _loc1_.removeEvent();
               _loc1_.newRemoveEventListener("event-down",onMoonHandler);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc3_++;
            }
            mcbtns.length = 0;
            mcbtns = null;
         }
      }
      
      private function createButton() : void
      {
         var _loc2_:McButton = null;
         var _loc4_:TextField = null;
         var _loc5_:int = 0;
         var _loc1_:LevelConfigVO = null;
         removeButton();
         levels = CreateTeamProxy.getLevels();
         var _loc3_:Array = [];
         mcbtns = [];
         _loc5_ = 0;
         while(_loc5_ < levels.length)
         {
            _loc1_ = levels[_loc5_];
            _loc2_ = createMcButton(null,null,"btnBg");
            _loc2_.data = _loc1_.id;
            _loc4_ = TextManager.createTextField(5,6,112,25,"center",18,5251584);
            _loc4_.text = _loc1_.name;
            _loc2_.buttonmc.addChild(_loc4_);
            addItem(_loc2_.buttonmc);
            _loc3_.push(_loc2_.buttonmc);
            mcbtns.push(_loc2_);
            _loc5_++;
         }
         Unify.displayRank(_loc3_,3,10,10,35,0);
      }
      
      private function onMovie(param1:MouseEvent) : void
      {
         if(this.stage.mouseX < posx || this.stage.mouseX > maxx || this.stage.mouseY > maxy)
         {
            this.removeFromParent();
         }
      }
      
      public function updateItem() : void
      {
         createButton();
         if(this.stage)
         {
            this.stage.removeEventListener("mouseMove",onMovie);
            this.stage.addEventListener("mouseMove",onMovie);
         }
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         this.stage.removeEventListener("mouseMove",onMovie);
         super.removeFromParent(param1);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.currentTarget.data);
         this.removeFromParent();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         removeButton;
      }
   }
}

