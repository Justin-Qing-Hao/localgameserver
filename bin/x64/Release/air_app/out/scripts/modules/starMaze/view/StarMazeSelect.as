package modules.starMaze.view
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import modules.abc.RoleHeadView;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import xingdou.MazeDungeonManager;
   
   public class StarMazeSelect extends BasicView
   {
      
      private var roleHeadView:RoleHeadView;
      
      private var index:int = 0;
      
      public function StarMazeSelect(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         this.mainPanel = this.addMovieClip("selectPanel");
         this.addBtnEventByName("btnSure");
         this.addBtnEventByName("btnCancel");
         var _loc1_:String = TipsManager.align(Unify.tip(1067));
         this.createtTitleTextMultiline(263,214,417,60,_loc1_,0,16);
         roleHeadView = new RoleHeadView(new Point(360,258),new Point(496,258));
         roleHeadView.newAddEventListener("change",onChange);
         roleHeadView.setP1Level(MazeDungeonManager.getIns().mazeDeploy.roleLevel);
         roleHeadView.setP2Level(MazeDungeonManager.getIns().mazeDeploy.roleLevel);
         roleHeadView.selectIndex = 0;
         this.addChild(roleHeadView);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         index = int(param1.data);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.removeFromParent();
         if(param1.currentTarget.name == "btnSure")
         {
            this.newDispatchEvent("change",{"index":index});
         }
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btnSure");
         this.removeBtnEventByName("btnCancel");
         super.dispose();
      }
   }
}

