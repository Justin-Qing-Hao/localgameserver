package modules.growth.view.hankbook
{
   import flash.display.MovieClip;
   import models.vo.module.HandbookVo;
   import modules.basic.BasicViewScroll;
   import modules.mall.view.SeekItemView;
   import modules.utils.Unify;
   import org.moon.TabBar;
   import org.moon.event.MoonEvent;
   
   public class HandBookView extends BasicViewScroll
   {
      
      protected var vos:Array;
      
      protected var tabbar:TabBar;
      
      protected var basView:AHBasView;
      
      protected var seekView:SeekItemView;
      
      protected var findName:String;
      
      public function HandBookView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc3_:HandbookVo = null;
         var _loc1_:MovieClip = null;
         mainPanel = addMovieClipAt("HandBookPanel");
         super.render();
         createScroll(275,253,155,276);
         vos = Unify.vos("Handbook");
         Unify.arraySortByParam(vos,"order");
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < vos.length)
         {
            _loc3_ = vos[_loc4_];
            _loc1_ = this.getMovieClip("leftBtn");
            _loc1_.addChild(this.createTitleText(6,5,124,_loc3_.labelName,0,"center",20));
            _loc1_.name = "id_" + _loc3_.id;
            this.addItem(_loc1_);
            _loc2_.push(_loc1_);
            _loc4_++;
         }
         Unify.displayRank(_loc2_,1,4,4,15,3);
         tabbar = this.getMcTabBar(_loc2_);
         tabbar.tabbarIndex = 0;
         createSeek(mainPanel["seekPanel"]);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(basView)
         {
            basView.removeFromParent(true);
            basView = null;
         }
         var _loc3_:String = tabbar.buttonmcs[tabbar.tabbarIndex].name;
         var _loc2_:int = int(_loc3_.split("_")[1]);
         switch(_loc2_ - 1)
         {
            case 0:
               basView = new AHBEquipView(this.moduleName);
               break;
            case 1:
               basView = new AHBFashionView(this.moduleName);
               break;
            case 2:
               basView = new AHBMagicView(this.moduleName);
               break;
            case 3:
               basView = new AHBTitleView(this.moduleName);
               break;
            case 4:
               basView = new AHBFormationView(this.moduleName);
               break;
            case 5:
               basView = new AHBFeatherView(this.moduleName);
               break;
            case 6:
               basView = new AHBHaloFacadeView(this.moduleName);
               break;
            case 7:
               basView = new AHBPropGemView(this.moduleName);
               break;
            case 8:
               basView = new AHBPetEquipView(this.moduleName);
         }
         if(basView)
         {
            this.addChild(basView);
            basView.setData(vos[tabbar.tabbarIndex]);
         }
      }
      
      public function createSeek(param1:MovieClip) : void
      {
         seekView = new SeekItemView(param1);
         seekView.setMaxChars(4);
         seekView.setTextWidth(80);
         seekView.newAddEventListener("complete",onSeekCom);
      }
      
      protected function onSeekCom(param1:*) : void
      {
         var _loc2_:String = null;
         var _loc3_:Object = param1.data;
         if(_loc3_.type == 0)
         {
            _loc2_ = param1.data.name;
            basView.seekName(_loc2_);
         }
         else
         {
            basView.seekName(null);
         }
      }
      
      override public function dispose() : void
      {
         if(seekView)
         {
            seekView.dispose();
            seekView = null;
            basView.removeFromParent(true);
            basView = null;
         }
      }
   }
}

