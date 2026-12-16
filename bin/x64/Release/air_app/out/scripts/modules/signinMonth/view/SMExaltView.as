package modules.signinMonth.view
{
   import com.ywxgame.models.manager.SigninMonthManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.SigninMonthHelperVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import org.moon.TextManager;
   
   public class SMExaltView extends BasicView
   {
      
      private var item1:ItemView;
      
      private var item2:ItemView;
      
      private var txtTitle:TextField;
      
      private var exaltBg:MovieClip;
      
      public function SMExaltView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("exaltPanel");
         super.render();
         item1 = new ItemView(this.getMc("item1"));
         item2 = new ItemView(this.getMc("item2"));
         exaltBg = this.getMc("exaltBg");
         txtTitle = TextManager.createTextMultiline(360,138,250,60,18);
         this.addChild(txtTitle);
         this.propMessage = this.createPropBodyMessage(355,205,3,3,26);
      }
      
      public function update() : void
      {
         var _loc6_:int = 0;
         var _loc7_:SigninMonthHelperVo = SigninMonthManager.getIns().helpVo;
         txtTitle.text = _loc7_.tips;
         this.removePropBodyAll(propMessage);
         var _loc2_:Array = _loc7_.subType.split(",");
         var _loc4_:Array = _loc7_.count.split(",");
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            propMessage.propBodys[_loc6_].addPropByItemVo(new ItemVo(_loc2_[_loc6_],_loc4_[_loc6_]));
            _loc6_++;
         }
         this.addPropBodyEvent(propMessage);
         var _loc3_:Array = SigninMonthManager.getIns().rewardExaltItem;
         item1.setData(SigninMonthManager.getIns().allExaltItem);
         item2.setData(_loc3_);
         var _loc1_:SimpleButton = this.getBtn("btnBuy");
         var _loc5_:SimpleButton = this.getBtn("btnRecharge");
         if(_loc3_.length > 0)
         {
            item2.visible = true;
            exaltBg.gotoAndStop(1);
            _loc1_.y = _loc5_.y = 497;
            this.y = 0;
         }
         else
         {
            item2.visible = false;
            exaltBg.gotoAndStop(2);
            _loc1_.y = _loc5_.y = 395;
            mainPanel.addChild(_loc1_);
            mainPanel.addChild(_loc5_);
            this.y = 60;
         }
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
            propMessage.propBodys[_loc3_].addPropByItemVo(new ItemVo(_loc1_.id,_loc1_.num));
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
