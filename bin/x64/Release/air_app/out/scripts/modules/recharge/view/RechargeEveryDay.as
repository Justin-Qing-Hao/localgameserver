package modules.recharge.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.players.ItemVo;
   import modules.recharge.iface.IRecharge;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class RechargeEveryDay extends RechargeBasic implements IRecharge
   {
      
      private var rechargeIds:Array;
      
      private var txtDay:TextField;
      
      private var progress:MovieClip;
      
      private var tabbar:McTabBar;
      
      private var mcLight:MovieClip;
      
      private var getIcons:Array = [];
      
      private var ylqIcon:MovieClip;
      
      public function RechargeEveryDay()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         mainPanel = addMovieClip("everyDay");
         super.render();
         rechargeIds = CommonConfig.singleRechargeDay.split(";");
         this.createTitleText(298,388,341,"",1029);
         this.createTitleText(860,530,5,"",1030,"right");
         txtDay = this.createTextField(419,342,90,30,"center",22,16239017,true);
         progress = this.getMc("progress");
         ylqIcon = this.getMc("ylqIcon");
         createPropBody();
         initView();
         mcLight = mainPanel["mcLight"];
         setNoMouseEvent(mcLight);
         var _loc1_:int = 5;
         var _loc3_:Array = [];
         _loc5_ = 1;
         while(_loc5_ <= _loc1_)
         {
            _loc3_.push("btn" + _loc5_);
            _loc5_++;
         }
         tabbar = this.getMcTabBar(_loc3_);
         var _loc2_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < rechargeIds.length)
         {
            _loc4_ = RechargeManager.getIns().getDataById(rechargeIds[_loc5_]);
            if(_loc4_ && _loc4_.status == 2)
            {
               _loc2_++;
            }
            _loc5_++;
         }
         _loc2_ = _loc2_ >= _loc1_ ? _loc1_ - 1 : _loc2_;
         tabbar.tabbarIndex = _loc2_;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         rechargeId = rechargeIds[tabbar.tabbarIndex];
         setConfigVo();
         update();
      }
      
      protected function createPropBody() : void
      {
         propMessage = createPropBodyMessage(394,432,2,2,5,5);
      }
      
      override public function update() : void
      {
         var _loc8_:int = 0;
         var _loc6_:ItemVo = null;
         var _loc1_:String = null;
         var _loc2_:MovieClip = null;
         var _loc7_:Bitmap = null;
         var _loc4_:Array = ["第一天","第二天","第三天","第四天","第五天"];
         txtDay.text = _loc4_[tabbar.tabbarIndex];
         this.removePropBodyAll(propMessage);
         _loc8_ = 0;
         while(_loc8_ < 2)
         {
            _loc6_ = new ItemVo();
            _loc6_.setItemIdNum(rewardVo.itemIds[_loc8_],rewardVo.itemNums[_loc8_]);
            propMessage.propBodys[_loc8_].addPropByItemVo(_loc6_);
            _loc8_++;
         }
         addPropBodyEvent(propMessage);
         var _loc5_:Object = RechargeManager.getIns().getDataById(rechargeId);
         Unify.hide(btnGetReward,ylqIcon);
         if(_loc5_)
         {
            if(_loc5_.status == 1)
            {
               Unify.hide(btnRecharge);
               Unify.show(btnGetReward);
            }
            else if(_loc5_.status == 2)
            {
               Unify.hide(btnRecharge);
               Unify.hide(btnGetReward);
               Unify.show(ylqIcon);
            }
            else if(_loc5_.status == 0)
            {
               Unify.show(btnRecharge);
            }
         }
         else
         {
            Unify.hide(btnGetReward,ylqIcon);
            Unify.show(btnRecharge);
         }
         mcLight.visible = btnRecharge.visible;
         _loc8_ = 0;
         while(_loc8_ < getIcons.length)
         {
            this.removeChild(getIcons[_loc8_]);
            _loc8_++;
         }
         getIcons.length = 0;
         var _loc3_:int = 1;
         _loc8_ = 0;
         while(_loc8_ < rechargeIds.length)
         {
            _loc1_ = rechargeIds[_loc8_];
            _loc5_ = RechargeManager.getIns().getDataById(_loc1_);
            if(_loc5_)
            {
               if(_loc5_.status >= 1)
               {
                  _loc3_++;
               }
               if(_loc5_.status == 2)
               {
                  _loc2_ = tabbar.buttonmcs[_loc8_];
                  _loc7_ = this.getBitmap("getIcon");
                  _loc7_.x = _loc2_.x - 6;
                  _loc7_.y = _loc2_.y + 14;
                  this.addChild(_loc7_);
                  getIcons.push(_loc7_);
               }
            }
            _loc8_++;
         }
         progress.gotoAndStop(_loc3_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

