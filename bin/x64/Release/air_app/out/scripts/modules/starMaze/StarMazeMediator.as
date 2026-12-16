package modules.starMaze
{
   import flash.geom.Point;
   import flash.utils.setTimeout;
   import modules.BasicMediator;
   import modules.abc.RoleHeadView;
   import modules.starMaze.model.StarMazeProxy;
   import modules.starMaze.view.StarMazeBagMediator;
   import modules.starMaze.view.StarMazeBoxMediator;
   import modules.starMaze.view.StarMazeEventMediator;
   import modules.starMaze.view.StarMazeRewardMediator;
   import modules.starMaze.view.StarMazeSelect;
   import modules.starMaze.view.StarMazeShopMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import xingdou.MazeDungeonManager;
   
   public class StarMazeMediator extends BasicMediator
   {
      
      private var viewer:StarMazeModule;
      
      private var roleHeadView:RoleHeadView;
      
      protected var proxy:StarMazeProxy;
      
      protected var select:StarMazeSelect;
      
      public function StarMazeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as StarMazeModule;
         roleHeadView = new RoleHeadView(new Point(5,5),null);
         viewer.addChild(roleHeadView);
         roleHeadView.setOnlyShowP1();
         roleHeadView.newAddEventListener("change",onChange);
         select = new StarMazeSelect(viewer.getModuleName());
         select.newAddEventListener("change",onSelectChange);
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_STAR_MAZE_BAG");
      }
      
      protected function onSelectChange(param1:MoonEvent) : void
      {
         viewer.setBtnReset();
         MazeDungeonManager.getIns().Reset(onResetBack,param1.data);
      }
      
      protected function updateRole() : void
      {
         roleHeadView.setP1Level(MazeDungeonManager.getIns().mazeDeploy.roleLevel);
         var _loc1_:int = 2000 + MazeDungeonManager.getIns().career;
         roleHeadView.setP1RoleIcon(_loc1_);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         this.nameList.push("NF_GET_MAP_DATA");
         this.nameList.push("NF_UPDATE_COIN_STRENGTH");
         this.nameList.push("NF_MAP_CURRENT_POS");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "NF_GET_MAP_DATA":
               this.viewer.OnGetMapData(param1.getBody());
               this.updateRole();
               break;
            case "NF_UPDATE_COIN_STRENGTH":
               viewer.updateTxt();
               break;
            case "NF_MAP_CURRENT_POS":
               viewer.synchPos(param1.getBody());
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new StarMazeProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new StarMazeBagMediator("STAR_MAZE_BAG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new StarMazeShopMediator("STAR_MAZE_SHOP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new StarMazeEventMediator("STAR_MAZE_EVENT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new StarMazeBoxMediator("STAR_MAZE_BOX_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new StarMazeRewardMediator("STAR_MAZE_REWARD_MEDIATOR",viewComponent,moduleName));
         MazeDungeonManager.getIns();
         MazeDungeonManager.getIns().Start();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         super.buttonHandler(btnName);
         if(btnName == "btn_reset")
         {
            if(Unify.hasP2)
            {
               viewer.addChild(select);
               return;
            }
            viewer.againSure(466).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  viewer.setBtnReset();
                  MazeDungeonManager.getIns().Reset(onResetBack);
               };
            })();
         }
         else if(btnName == "btn_help")
         {
            viewer.openHelp();
         }
         else if(btnName == "btn_box")
         {
            facade.sendNotification("OPEN_STAR_MAZE_REWARD");
         }
         else if(btnName == "btn_add")
         {
            viewer.againSure(467).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  proxy.buyShop({
                     "shopId":99001,
                     "count":1
                  });
               };
            })();
         }
         else if(btnName == "btn_shop")
         {
            proxy.openModule("shop",23);
         }
         else if(btnName == "btn_nextChapter")
         {
            MazeDungeonManager.getIns().GotoNextChapter(this.onNextChapter);
         }
      }
      
      private function onNextChapter(param1:Object) : void
      {
         setTimeout(viewer.setTime,200);
      }
      
      private function onResetBack(param1:Object) : void
      {
         setTimeout(viewer.setTime,200);
         this.updateRole();
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MidAutumnProxy");
         facade.removeMediator("STAR_MAZE_BAG_MEDIATOR");
         facade.removeMediator("STAR_MAZE_SHOP_MEDIATOR");
         facade.removeMediator("STAR_MAZE_EVENT_MEDIATOR");
         facade.removeMediator("STAR_MAZE_BOX_MEDIATOR");
         facade.removeMediator("STAR_MAZE_REWARD_MEDIATOR");
      }
   }
}

