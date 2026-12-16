package modules.recharge.view
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Quint;
   import com.ywxgame.models.manager.RechargeManager;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.RechargeDrawVo;
   import models.vo.module.RewardVo;
   import modules.recharge.iface.IRecharge;
   import modules.redPacket.view.RedPacHelpView;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class RechargeDraw extends RechargeBasic implements IRecharge
   {
      
      protected var getId:String;
      
      protected var txtMoney:TextField;
      
      protected var txtNum:TextField;
      
      protected var iconLoad:IconLoad;
      
      protected var reDrawVo:RechargeDrawVo;
      
      protected var items:Array = [];
      
      private var tipView:RedPacHelpView;
      
      public function RechargeDraw()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("rechargeDraw");
         super.render();
         initView();
      }
      
      override protected function initView() : void
      {
         var _loc7_:int = 0;
         var _loc5_:ItemView = null;
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         super.initView();
         reDrawVo = Unify.vo(1,"RechargeDraw");
         rechargeVo = Unify.vo(reDrawVo.rechargeActivityId,"RechargeActivity");
         txtNum = this.createTextField(368,466,188,25,"center",18,16763998,true,0);
         txtMoney = this.createTextField(85,515,240,25,"center",18,13953015,true,737903);
         this.createTitleText(603,527,245,Unify.getEndTime(rechargeVo),0,"center",16,16777215,true,737903);
         var _loc6_:Array = reDrawVo.rewardId.split(";");
         var _loc8_:Array = reDrawVo.pos.split(";");
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc5_ = new ItemView(moduleName);
            _loc4_ = _loc8_[_loc7_].split(",");
            _loc3_ = int(_loc6_[_loc7_]);
            if(!RechargeManager.getIns().getRechargeDraw(_loc3_))
            {
               _loc5_.x = _loc4_[0];
               _loc5_.y = _loc4_[1];
               this.addChild(_loc5_);
               _loc5_.setData(_loc3_);
               items.push(_loc5_);
            }
            _loc7_++;
         }
         this.tipView = new RedPacHelpView(moduleName);
         this.getBtn("btn_help").addEventListener("mouseOver",onOver);
         var _loc2_:ActivityVo = Unify.vo(reDrawVo.activityId,"Activity");
         var _loc1_:IconLoad = new IconLoad();
         _loc1_.x = 87;
         _loc1_.y = 77;
         _loc1_.load(_loc1_.getIconUrlByType("activity",_loc2_.icon));
         this.addChild(_loc1_);
         update();
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         tipView.setStr(tips);
         TipsManager.getIns().showSimpleCustom(tipView,DisplayObject(param1.target));
      }
      
      override public function updateData(param1:Object) : void
      {
         var data:Object = param1;
         this.addCover(1);
         mainPanel["tree"].gotoAndPlay("s1");
         setTimeout(function():void
         {
            var _loc1_:int = 0;
            if(data && data.rewardId)
            {
               _loc1_ = 0;
               while(_loc1_ < items.length)
               {
                  if(items[_loc1_].rewardId == data.rewardId)
                  {
                     TweenMax.to(items[_loc1_],1,{
                        "y":600,
                        "ease":Quint.easeIn
                     });
                  }
                  _loc1_++;
               }
            }
         },500);
      }
      
      override public function update() : void
      {
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:Array = RechargeManager.getIns().getDataByActivityId(reDrawVo.rechargeActivityId);
         var _loc2_:int = rechargeVo.receiveNum;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc7_];
            if(_loc5_.status == 1)
            {
               _loc6_++;
               getId = _loc5_.id;
            }
            else if(_loc5_.status == 2)
            {
               _loc8_++;
            }
            _loc7_++;
         }
         if(_loc6_ == 0)
         {
            this.buttonIsGray(btnGetReward,true);
         }
         else
         {
            this.buttonIsGray(btnGetReward,_loc8_ >= _loc2_);
         }
         var _loc1_:String = CommonConfig.dayRecharge + DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
         var _loc3_:int = 0;
         _loc5_ = RechargeManager.getIns().getDataById(_loc1_);
         if(_loc5_)
         {
            _loc3_ = int(_loc5_.ticket);
         }
         txtMoney.text = Unify.tip(787,_loc3_);
         txtNum.text = Unify.tip(1157,_loc6_);
         this.getBtn("btn_help").visible = _loc8_ < _loc2_;
      }
      
      protected function get tips() : String
      {
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:RewardVo = null;
         var _loc3_:String = "";
         var _loc6_:Array = reDrawVo.rewardId.split(";");
         var _loc2_:Array = reDrawVo.probability.split(";");
         var _loc10_:Object = RechargeManager.getIns().rechargeDrawData.draw;
         if(_loc10_)
         {
            for(var _loc8_:String in _loc10_)
            {
               _loc5_ = _loc6_.indexOf(_loc8_);
               if(_loc5_ >= 0)
               {
                  _loc6_.splice(_loc5_,1);
                  _loc2_.splice(_loc5_,1);
               }
            }
         }
         var _loc1_:int = 0;
         var _loc4_:int = int(_loc6_.length);
         _loc9_ = 0;
         while(_loc9_ < _loc4_)
         {
            _loc1_ += Number(_loc2_[_loc9_]);
            _loc9_++;
         }
         _loc9_ = 0;
         while(_loc9_ < _loc4_)
         {
            _loc7_ = Unify.vo(_loc6_[_loc9_],"Reward");
            _loc3_ += _loc7_.describe + " " + Math.round(Number(_loc2_[_loc9_]) / _loc1_ * 10000) / 100 + "%";
            if(_loc9_ < _loc4_ - 1)
            {
               _loc3_ += "\n";
            }
            _loc9_++;
         }
         return _loc3_;
      }
      
      override public function get data() : Object
      {
         return {
            "activeId":getId,
            "draw":true
         };
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;

class ItemView extends BasicView
{
   
   public var rewardId:int = 0;
   
   public function ItemView(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("rechargeDrawItem");
      propMessage = this.createPropBodyMessage(18,18);
   }
   
   public function setData(param1:int) : void
   {
      rewardId = param1;
      var _loc2_:RewardVo = Unify.vo(param1,"Reward");
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc2_.itemIds[0],_loc2_.itemNums[0]));
      this.addPropBodyEvent(propMessage);
   }
   
   override public function set visible(param1:Boolean) : void
   {
      this.mainPanel.visible = param1;
   }
   
   override public function get visible() : Boolean
   {
      return this.mainPanel.visible;
   }
}
