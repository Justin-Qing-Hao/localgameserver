package modules.loverDay.view
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.LoverDayManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class LDEveryDayView extends BasicView
   {
      
      private var btnGet1:McButton;
      
      private var btnGet2:McButton;
      
      private var txtAllActive:TextField;
      
      private var txtActive:TextField;
      
      private var txtShare:TextField;
      
      private var txtChange:TextField;
      
      private var items:Array = [];
      
      public function LDEveryDayView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("everyDayPanel");
         super.render();
         this.createProp();
         this.btnGet1 = this.createMcButton("btnGet1");
         this.btnGet2 = this.createMcButton("btnGet2");
         this.createText();
         this.createItem();
         this.update();
      }
      
      private function createItem() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:Array = LoverDayManager.getIns().helpVo.icon.split(";");
         var _loc3_:int = int(_loc1_.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = new Item(this.moduleName);
            _loc2_.setData(_loc1_[_loc4_]);
            this.addChild(_loc2_);
            items.push(_loc2_);
            _loc4_++;
         }
         Unify.displayRank(items,_loc3_,57,0,168,171);
      }
      
      private function createText() : void
      {
         this.txtAllActive = this.createTextField(335,334,124,22);
         this.txtActive = this.createTextField(344,419,111,22);
         this.txtShare = this.createTextField(482,334,111,22);
         this.txtChange = this.createTextField(617,334,111,22);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:int = param1.currentTarget == btnGet1 ? 1 : 2;
         this.newDispatchEvent("event-click",_loc2_);
      }
      
      private function createProp() : void
      {
         var _loc2_:int = 0;
         propMessage = this.createPropBodyMessage(224,358,4,4,85);
         propMessage.propBodys[2].x = 283;
         propMessage.propBodys[3].x = 416;
         var _loc1_:Array = LoverDayManager.getIns().helpVo.showItem;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            propMessage.propBodys[_loc2_].addPropByItemVo(new ItemVo(_loc1_[_loc2_],0));
            _loc2_++;
         }
         this.addPropBodyEvent(propMessage);
         propMessage.propBodys[1].addFenShu(String(LoverDayManager.getIns().getCodeNum));
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            if(_loc2_.prop.propType == 1000)
            {
               TipsManager.getIns().showSimple("爱心码",_loc2_);
            }
            else
            {
               showTipsManager(_loc2_);
            }
         }
      }
      
      private function checkRed(param1:MovieClip) : void
      {
      }
      
      public function update() : void
      {
         if(EveryDaySetting.getIns().valentineDayDailyRewardTime > 0)
         {
            this.removeMcBtnEvent(this.btnGet1);
            this.btnGet1.gotoStop(4);
         }
         if(EveryDaySetting.getIns().valentineDayCodeTime > 0)
         {
            this.removeMcBtnEvent(this.btnGet2);
            this.btnGet2.gotoStop(4);
         }
         this.checkRed(this.btnGet1.buttonmc);
         this.checkRed(this.btnGet2.buttonmc);
         this.txtAllActive.text = "每日活跃达到" + LoverDayManager.getIns().helpVo.activePoint;
         this.txtActive.text = "当前活跃：" + EveryDaySetting.getIns().activePoint;
         this.txtShare.text = "当前可分享" + LoverDayManager.getIns().codes.length + "次";
         this.txtChange.text = "当前可兑换" + LoverDayManager.getIns().changeCodeNum + "次";
      }
   }
}

import modules.basic.BasicView;
import modules.utils.IconLoad;

class Item extends BasicView
{
   
   private var iconLoad:IconLoad;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = this.addMovieClip("ringItem");
      iconLoad = new IconLoad();
      iconLoad.x = iconLoad.y = 2;
      mainPanel.addChild(iconLoad);
   }
   
   public function setData(param1:String) : void
   {
      iconLoad.load(iconLoad.getIconUrlByType("loverDay",param1));
   }
}
