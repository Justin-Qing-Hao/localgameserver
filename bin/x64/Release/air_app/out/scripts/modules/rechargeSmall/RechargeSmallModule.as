package modules.rechargeSmall
{
   import com.greensock.TweenMax;
   import com.ywxgame.models.manager.RecordUserManager;
   import flash.text.TextField;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevBar;
   
   public class RechargeSmallModule extends BasicModule
   {
      
      protected var items:Array = [];
      
      protected var numBar:McNextPrevBar;
      
      protected var vos:Array;
      
      protected var curr:int = 1;
      
      protected var total:int = 1;
      
      protected var moves:Array;
      
      public function RechargeSmallModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc1_:ItemView = null;
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         this.createText();
         onePageNum = 4;
         vos = Unify.vos("RechargeSmall");
         total = Math.ceil(vos.length / onePageNum);
         _loc3_ = 0;
         while(_loc3_ < vos.length)
         {
            _loc1_ = new ItemView(this.moduleName);
            _loc1_.setData(vos[_loc3_]);
            _loc1_.newAddEventListener("event-click",onClick);
            mainPanel.content.addChild(_loc1_);
            items.push(_loc1_);
            _loc3_++;
         }
         Unify.displayRank(items,items.length,23);
         checkMoves();
         var _loc2_:int = updateView();
         numBar = new McNextPrevBar();
         numBar.setTotal(total);
         numBar.createMcPageBar(this.getMc("btnPrev"),this.getMc("btnNext"));
         numBar.newAddEventListener("change",onChange);
         numBar.setCurrentPaget(Math.ceil(_loc2_ / onePageNum));
      }
      
      protected function createText() : void
      {
         this.createTextField(651,110,190,23,"center",16,15722710,true,2576701).text = Unify.tip(1263);
         var _loc1_:TextField = TextManager.createTextMultiline(627,148,238,60,16,12926216);
         this.addChild(_loc1_);
         _loc1_.htmlText = TextManager.align(Unify.tip(1264));
         _loc1_ = TextManager.createTextMultiline(622,217,252,60,16,2576701);
         this.addChild(_loc1_);
         _loc1_.htmlText = TextManager.align(Unify.tip(1265));
      }
      
      protected function checkMoves() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 76;
         var _loc2_:int = 785;
         var _loc1_:int = Math.floor(mainPanel.content.width / _loc2_);
         var _loc3_:Number = mainPanel.content.width % _loc2_;
         moves = [_loc5_];
         _loc4_ = 0;
         while(_loc4_ < _loc1_)
         {
            if(_loc4_ == _loc1_ - 1)
            {
               _loc5_ -= _loc3_;
            }
            else
            {
               _loc5_ -= _loc2_ + 23;
            }
            moves.push(_loc5_);
            _loc4_++;
         }
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         var _loc2_:int = numBar.getCurrentPaget();
         if(_loc2_ == curr)
         {
            return;
         }
         var _loc3_:int = _loc2_ - 1;
         var _loc4_:int = int(moves[_loc3_]);
         TweenMax.to(mainPanel.content,0.5,{"x":_loc4_});
         curr = _loc2_;
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function updateView() : int
      {
         var _loc1_:int = 0;
         var _loc6_:int = 0;
         var _loc10_:int = 0;
         var _loc5_:ItemView = null;
         var _loc8_:int = int(items.length);
         var _loc7_:Object = RecordUserManager.getIns().smallRecharge.rewards || {
            1:1,
            2:0
         };
         var _loc3_:Object = {};
         var _loc2_:int = 0;
         var _loc9_:int = 0;
         for(var _loc4_:String in _loc7_)
         {
            _loc1_ = Number(_loc4_);
            _loc6_ = int(_loc7_[_loc1_]);
            _loc3_[_loc1_] = _loc6_;
            if(_loc1_ % 2 == 0)
            {
               if(!_loc7_[_loc1_ - 1])
               {
                  _loc3_[_loc1_ - 1] = 1;
               }
            }
            if(_loc6_ == 2)
            {
               _loc9_++;
            }
         }
         _loc2_ = Math.floor(_loc9_ / 2) * 2 + 1;
         var _loc11_:int = _loc2_ + 1;
         if(_loc11_ % 2 == 0 && !_loc7_[_loc11_])
         {
            if(!_loc7_[_loc2_])
            {
               _loc3_[_loc2_] = 1;
            }
            _loc3_[_loc11_] = 3;
         }
         trace(_loc11_,JSON.stringify(_loc3_));
         _loc10_ = 0;
         while(_loc10_ < _loc8_)
         {
            _loc5_ = items[_loc10_];
            _loc6_ = int(_loc3_[_loc5_.vo.id]);
            if(_loc6_ == 3)
            {
               _loc5_.showBottom(1);
            }
            else if(_loc5_.vo.id <= _loc11_)
            {
               if(_loc6_ == 1)
               {
                  _loc5_.showBottom(0);
               }
               else if(_loc6_ == 2)
               {
                  _loc5_.showBottom(2);
               }
            }
            _loc10_++;
         }
         return _loc11_;
      }
   }
}

import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.RechargeSmallVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;

class ItemView extends BasicView
{
   
   public var vo:RechargeSmallVo;
   
   protected var txtNum:TextField;
   
   protected var names:Array;
   
   public function ItemView(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("item");
      propMessage = this.createPropBodyMessage(28,31,4,2,8,8);
      txtNum = this.createTextField(66,182,43,23);
      names = ["btn_get","btn_recharge","getIcon"];
      this.hides(names);
      mainPanel.lock.visible = true;
      this.addBtnEventAll();
   }
   
   public function setData(param1:RechargeSmallVo) : void
   {
      var _loc5_:int = 0;
      var _loc2_:PropBody = null;
      this.vo = param1;
      var _loc4_:Array = param1.subType.split(",");
      var _loc3_:Array = param1.count.split(",");
      this.removePropBodyAll(propMessage);
      _loc5_ = 0;
      while(_loc5_ < 4)
      {
         _loc2_ = propMessage.propBodys[_loc5_];
         _loc2_.addPropByItemVo(new ItemVo(_loc4_[_loc5_],_loc3_[_loc5_]));
         _loc5_++;
      }
      this.addPropBodyEvent(propMessage);
      if(param1.rechargeTicket > 0)
      {
         txtNum.text = "单笔充值满" + param1.rechargeTicket + "点券";
         mainPanel.txtBg.gotoAndStop(1);
      }
      else
      {
         txtNum.text = "免费";
         mainPanel.txtBg.gotoAndStop(2);
      }
   }
   
   public function showBottom(param1:int) : void
   {
      this.hides(names);
      this.show(names[param1]);
      mainPanel.lock.visible = false;
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
      if(_loc2_.name == names[2])
      {
         Unify.goTopUp();
      }
      else
      {
         this.newDispatchEvent("event-click",vo.id);
      }
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventAll();
      super.dispose();
   }
}
