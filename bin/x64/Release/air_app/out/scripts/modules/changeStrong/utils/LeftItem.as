package modules.changeStrong.utils
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.StrongerShowVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.sun.McProgressBar;
   
   public class LeftItem extends BasicView
   {
      
      protected var progress:McProgressBar;
      
      protected var txtTitle:TextField;
      
      protected var txtProgress:TextField;
      
      protected var itemVo:ItemVo;
      
      protected var vo:StrongerShowVo;
      
      protected var propBody:PropBody;
      
      protected var iconLoad:IconLoad;
      
      protected var scoreIcon:MovieClip;
      
      public var light:MovieClip;
      
      public var isAutoClick:Boolean = false;
      
      public function LeftItem(param1:String)
      {
         super();
         this.moduleName = param1;
         this.initView();
      }
      
      private function initView() : void
      {
         if(CSExpManager.getIns().hasMain)
         {
            this.mainPanel = this.addMovieClip("leftItem");
            this.progress = this.getMcProgress(this.getMc("progress"));
            this.getBtn("btn").addEventListener("click",onClick);
            this.light = MaterialManager.getIns().getMovieClip("selectLight");
            this.light.gotoAndStop(1);
            this.light.visible = false;
            this.addChild(this.light);
            this.setNoMouseEvent(this.light);
            scoreIcon = this.getMc("scoreIcon");
            progress.progressmc.addEventListener("mouseOver",onTip);
         }
         this.txtTitle = this.createTextField(104,10,70,23,"left",16,16756224,true,6497024);
         this.txtProgress = this.createTextField(162,35,35,21,"center",14,16777215);
         iconLoad = new IconLoad();
         this.addChild(iconLoad);
         this.propMessage = this.createPropBodyMessage(8,4,1);
         this.propBody = this.propMessage.propBodys[0];
         if(this.light)
         {
            this.light.x = this.propMessage.x;
            this.light.y = this.propMessage.y;
         }
      }
      
      protected function onTip(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimple(String(progress.dataObj),progress.progressmc);
      }
      
      public function setData(param1:ItemVo) : void
      {
         this.itemVo = param1;
         this.propBody.removeIcon();
         this.removePropBodyAll(propMessage);
         this.light && (this.light.visible = false);
         if(this.itemVo.id > 0)
         {
            this.propBody.addPropByItemVo(this.itemVo);
            this.addPropBodyEvent(propMessage);
         }
      }
      
      public function setVo(param1:int) : void
      {
         var _loc2_:String = null;
         iconLoad.clearData();
         if(this.itemVo)
         {
            _loc2_ = this.itemVo.part;
            if(_loc2_ == "feather")
            {
               _loc2_ = "wing";
            }
            vo = Unify.vo(_loc2_ + "_" + param1,"StrongerShow");
            txtTitle.text = vo.name;
            if(this.itemVo.id == -1)
            {
               this.propBody.addEquipName(vo.iconName);
            }
            if(vo.icon)
            {
               this.propBody.removeIcon();
               iconLoad.load(iconLoad.getIconUrl("growth/strong/" + vo.icon));
               this.propBody.addIcon(iconLoad,5,5);
            }
            this.visible = !!vo.isOpen;
            progress && CSExpManager.getIns().setSingle(this);
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.isAutoClick = false;
         this.clickHandler();
      }
      
      public function clickHandler() : void
      {
         if(this.itemVo.id > 0)
         {
            this.newDispatchEvent("event-click",this);
         }
         else if(this.itemVo.data == null)
         {
            this.alert(0,this.vo.describe);
         }
         else
         {
            this.newDispatchEvent("event-click",this);
         }
      }
      
      public function get showData() : Object
      {
         return {
            "progress":progress,
            "txt":txtProgress,
            "scoreIcon":scoreIcon
         };
      }
      
      public function get param() : Object
      {
         return {
            "vo":this.vo,
            "propBody":propBody,
            "itemVo":this.itemVo
         };
      }
      
      override public function dispose() : void
      {
         progress.progressmc.removeEventListener("mouseOver",onTip);
         this.getBtn("btn").removeEventListener("click",onClick);
         super.dispose();
      }
   }
}

