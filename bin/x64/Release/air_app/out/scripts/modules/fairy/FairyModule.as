package modules.fairy
{
   import com.ywxgame.models.manager.FairyManager;
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.vo.UserVO;
   import models.vo.fairy.FairyIdVo;
   import models.vo.fairy.FairyVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.fairy.view.item.FairyActivate;
   import modules.fairy.view.item.FairySelect;
   import modules.fairy.view.item.FairyUnActivate;
   import modules.fairy.view.item.ItemIcon;
   import modules.utils.MarkLabel;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   import viewers.component.ManDisplay;
   
   public class FairyModule extends BasicModule
   {
      
      private var select:FairySelect;
      
      private var tabbar:McTabBar;
      
      private var pNum:MovieClip;
      
      private var txtName:TextField;
      
      private var roleDisplay:ManDisplay;
      
      private var _userVo:UserVO;
      
      private var fairyVo:FairyVo;
      
      private var itemVo:ItemVo;
      
      private var container:MovieClip;
      
      private var item:ItemIcon = new ItemIcon();
      
      private var fairyId:int;
      
      protected var activate:FairyActivate;
      
      protected var unActivate:FairyUnActivate;
      
      private var markLabel:MarkLabel;
      
      private var red:Sprite;
      
      public function FairyModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         red = Unify.redSprite;
         red.visible = false;
         this.getMc("btn2").addChild(red);
         pNum = mainPanel["pNum"];
         pNum.gotoAndStop(pNum.totalFrames);
         txtName = this.createTextField(293,86,137,25,"center",18);
         activate = new FairyActivate(mainPanel["activate"]);
         unActivate = new FairyUnActivate(mainPanel["unActivate"]);
         activate.btnUpgrade1.addEventListener("click",onClick);
         activate.btnUpgrade2.addEventListener("click",onClick);
         activate.btnEvolve.addEventListener("click",onClick);
         activate.newAddEventListener("event-click",onNewClick);
         unActivate.btnActivate.addEventListener("click",onClick);
         tabbar = getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         container = mainPanel["container"];
         container.addChild(item);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1180);
         setTimeout(this.createSelect,30);
      }
      
      public function createSelect() : void
      {
         this.select = new FairySelect(mainPanel);
         this.select.newAddEventListener("event-click",onSelect);
         this.select.selectFirst();
         markLabel = new MarkLabel(this.moduleName);
         markLabel.setPropMessage(select.getPropMessage());
         this.addChild(markLabel);
      }
      
      protected function onNewClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      public function get paramMore() : Object
      {
         return {
            "entityId":itemVo.entityId,
            "feedId":itemVo.level
         };
      }
      
      public function get isUpgardeMore() : Boolean
      {
         return activate.isUpgardeMore;
      }
      
      public function get paramMore2() : Object
      {
         return {
            "entityId":itemVo.entityId,
            "feedId":activate.propId
         };
      }
      
      public function get isUpgardeMore2() : Boolean
      {
         return activate.isUpgardeMore2;
      }
      
      public function get cancelMc() : MovieClip
      {
         return this.getMovieClip("cancelMc");
      }
      
      public function get btnUpgrade1() : SimpleButton
      {
         return activate.btnUpgrade1;
      }
      
      public function get btnUpgrade2() : SimpleButton
      {
         return activate.btnUpgrade2;
      }
      
      public function get propId() : Number
      {
         return activate.propId;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         TipsManager.getIns().removeTips();
         switch(param1.currentTarget)
         {
            case activate.btnUpgrade1:
               if(isUpgardeMore)
               {
                  this.newDispatchEvent("event-click",paramMore,2);
               }
               else
               {
                  this.newDispatchEvent("remove");
               }
               break;
            case activate.btnUpgrade2:
               if(isUpgardeMore2)
               {
                  this.newDispatchEvent("event-click",{
                     "entityId":itemVo.entityId,
                     "feedId":activate.propId
                  },2);
               }
               else
               {
                  this.newDispatchEvent("remove");
               }
               break;
            case unActivate.btnActivate:
               this.newDispatchEvent("event-click",{"fairyId":fairyVo.originalId},1);
               break;
            case activate.btnEvolve:
               this.newDispatchEvent("event-click",{"itemVo":itemVo},3);
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = tabbar.tabbarIndex;
         this.newDispatchEvent("change",_loc2_);
      }
      
      protected function onControl(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      protected function onSelect(param1:MoonEvent) : void
      {
         var _loc2_:FairyIdVo = param1.data as FairyIdVo;
         fairyId = _loc2_.id;
         this.updateFairyData();
         this.putOnDown();
         this.updateMark();
      }
      
      protected function updateFairyData() : void
      {
         itemVo = FairyManager.getIns().getItemVo(fairyId);
         var _loc2_:int = itemVo != null ? itemVo.step : 1;
         fairyVo = FairyManager.getIns().getFairyVo(fairyId,_loc2_);
         Unify.hide(activate.getMainPanel(),unActivate.getMainPanel());
         var _loc1_:Object = {
            "fairyVo":fairyVo,
            "itemVo":itemVo
         };
         if(itemVo)
         {
            activate.getMainPanel().visible = true;
            activate.setData(_loc1_);
            FairyManager.getIns().currItemVo = itemVo;
         }
         else
         {
            unActivate.getMainPanel().visible = true;
            unActivate.setData(_loc1_);
            FairyManager.getIns().currItemVo = null;
            itemVo = new ItemVo();
            itemVo.id = fairyId;
            itemVo.level = 1;
            itemVo.part = "wing";
            itemVo.pos = -1;
         }
         txtName.text = fairyVo.name;
         item.setData(fairyVo.resourceId);
         putOnDown();
         this.newDispatchEvent("UPDATE_SELECT",_loc1_);
      }
      
      public function updateMark() : void
      {
         markLabel && markLabel.update();
         red.visible = FairyManager.getIns().getHasRed(fairyVo);
      }
      
      public function update(param1:Object) : void
      {
         select.update(param1);
         updateMark();
         updateFairyData();
      }
      
      public function putOnDown() : void
      {
         if(activate.getMainPanel().visible)
         {
            if(Unify.hasP2)
            {
               pNum.gotoAndStop(ClickRoleHead.index + 2);
            }
            else
            {
               pNum.gotoAndStop(1);
            }
            activate.putOnDown();
            if(activate.isPutOn)
            {
               Unify.show(pNum);
            }
            else
            {
               Unify.hide(pNum);
            }
         }
         else
         {
            Unify.hide(pNum);
         }
      }
      
      public function updateSelect() : void
      {
         if(select)
         {
            select.updateSelect();
         }
      }
      
      public function get index() : int
      {
         return pNum.currentFrame - 1;
      }
      
      override public function dispose() : void
      {
         if(isActivity)
         {
            activate.btnUpgrade1.removeEventListener("click",onClick);
            activate.btnUpgrade2.removeEventListener("click",onClick);
            unActivate.btnActivate.removeEventListener("click",onClick);
            tabbar.dispose();
            select.dispose();
            tabbar = null;
            select = null;
         }
         super.dispose();
      }
   }
}

