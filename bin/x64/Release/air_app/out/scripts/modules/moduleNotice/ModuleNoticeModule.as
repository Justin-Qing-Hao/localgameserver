package modules.moduleNotice
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ModuleNoticeVo;
   import modules.BasicModule;
   import modules.moduleNotice.model.MNProxy;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class ModuleNoticeModule extends BasicModule
   {
      
      private var mcbtn:McButton;
      
      private var container:MovieClip;
      
      private var txt:TextField;
      
      private var icon:IconLoad;
      
      public function ModuleNoticeModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         mcbtn = this.createMcButton("mcbtn");
         container = mcbtn.buttonmc;
         txt = this.createTextField(0,63,82,21,"center",14,16777113,true);
         container.addChild(txt);
         icon = new IconLoad();
         icon.x = 7;
         container.addChild(icon);
         update();
      }
      
      public function update() : void
      {
         var _loc3_:Array = null;
         var _loc2_:Object = MNProxy.getCurrTask();
         var _loc1_:Boolean = false;
         if(_loc2_ == null)
         {
            _loc3_ = Unify.vos("ModuleNotice");
            Unify.arraySortByParam(_loc3_,"order");
            _loc2_ = {"configVo":_loc3_[_loc3_.length - 1]};
            _loc1_ = true;
         }
         var _loc4_:ModuleNoticeVo = _loc2_.configVo;
         txt.text = _loc1_ ? "领取奖励" : _loc4_.title1;
         icon.load(icon.getIconUrlByType("moduleNotice",_loc4_.iconId));
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click");
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

