package modules.landingReward15.view
{
   import com.ywxgame.models.manager.LR15Manager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.LandingReward15HelperVo;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class LR15ExaltView extends BasicView
   {
      
      private var item1:ItemView;
      
      private var item2:ItemView;
      
      private var txtTitle:TextField;
      
      private var exaltBg:MovieClip;
      
      private var num:int = 4;
      
      public function LR15ExaltView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("exaltPanel");
         super.render();
         this.createTitleText(363,264,220,"激活后全部签到可额外获得");
         this.createTitleText(399,378,148,"现在激活，可领取");
         item1 = new ItemView(this.getMc("item1"));
         item2 = new ItemView(this.getMc("item2"));
         exaltBg = this.getMc("exaltBg");
         num = LR15Manager.getIns().helpVo.buffIcon.split(",").length;
         var _loc1_:int = num == 3 ? 360 : 310;
         this.propMessage = this.createPropBodyMessage(_loc1_,188,num,num,26);
         txtTitle = TextManager.createTextMultiline(359,107,250,70,22);
         this.addChild(txtTitle);
         this.addBuff();
         this.update();
      }
      
      private function addBuff() : void
      {
         var _loc4_:int = 0;
         var _loc1_:IconLoad = null;
         var _loc2_:PropBody = null;
         var _loc5_:Array = LR15Manager.getIns().helpVo.buffIcon.split(",");
         var _loc3_:Array = LR15Manager.getIns().helpVo.describe.split(";");
         _loc4_ = 0;
         while(_loc4_ < num)
         {
            _loc1_ = new IconLoad();
            _loc1_.load(_loc1_.getIconUrlByType("buff",_loc5_[_loc4_]));
            _loc2_ = propMessage.propBodys[_loc4_];
            _loc2_.addIcon(_loc1_,5,5);
            _loc2_.data.tip = _loc3_[_loc4_];
            _loc2_.setProp(new Prop(101000001));
            _loc4_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      override protected function showTipsManager(param1:PropBody) : void
      {
         TipsManager.getIns().showSimple(param1.data.tip,param1);
      }
      
      public function update() : void
      {
         var _loc3_:LandingReward15HelperVo = LR15Manager.getIns().helpVo;
         txtTitle.text = _loc3_.tips;
         item1.setData(LR15Manager.getIns().heightVos);
         item2.setData(LR15Manager.getIns().canGetVos);
         var _loc1_:SimpleButton = this.getBtn("btnBuy");
         var _loc2_:SimpleButton = this.getBtn("btnRecharge");
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McNumberBar;

class ItemView extends BasicView
{
   
   protected var mcNumberBar:McNumberBar;
   
   protected var onePageNum:int = 5;
   
   protected var items:Array = [];
   
   protected var vos:Array = [];
   
   protected var currPage:int = 0;
   
   protected var totalPage:int = 0;
   
   public function ItemView(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.propMessage = this.createPropBodyMessage(49,2,onePageNum,onePageNum,4);
      this.mainPanel.addChild(this.propMessage);
      this.createMcNumberBar();
   }
   
   private function createMcNumberBar() : void
   {
      var _loc1_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
      mcNumberBar = new McNumberBar();
      mcNumberBar.setTotalPageUpdate(vos.length,onePageNum);
      mcNumberBar.addMcItem(createMcButton("btnPrev",mainPanel),"remove");
      mcNumberBar.addMcItem(createMcButton("btnNext",mainPanel),"add");
      mcNumberBar.addTextItem(_loc1_);
      mcNumberBar.newAddEventListener("change",onChange);
      mcNumberBar.reset();
   }
   
   public function setData(param1:Array) : void
   {
      this.vos = param1;
      mcNumberBar.setTotalPageUpdate(vos.length,onePageNum);
      mcNumberBar.reset();
   }
   
   private function onChange(param1:MoonEvent) : void
   {
      currPage = int(param1.data) - 1;
      this.updateItem();
   }
   
   private function updateItem() : void
   {
      var _loc3_:int = 0;
      var _loc2_:int = 0;
      var _loc1_:Object = null;
      this.removePropBodyAll(propMessage);
      _loc3_ = 0;
      while(_loc3_ < onePageNum)
      {
         _loc2_ = _loc3_ + currPage * onePageNum;
         if(_loc2_ < vos.length)
         {
            _loc1_ = vos[_loc2_];
            propMessage.propBodys[_loc3_].addPropByItemVo(new ItemVo(_loc1_.subType,_loc1_.count));
         }
         _loc3_++;
      }
      this.addPropBodyEvent(propMessage);
   }
   
   override public function set visible(param1:Boolean) : void
   {
      super.visible = param1;
      this.propMessage.visible = param1;
      if(param1)
      {
         Unify.show(mcNumberBar.buttonmcs);
      }
      else
      {
         Unify.hide(mcNumberBar.buttonmcs);
      }
   }
}
