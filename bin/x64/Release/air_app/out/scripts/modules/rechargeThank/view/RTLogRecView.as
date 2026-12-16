package modules.rechargeThank.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class RTLogRecView extends BasicView
   {
      
      private var vos:Array;
      
      private var btnGet:McButton;
      
      private var txtNum:TextField;
      
      public function RTLogRecView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("loginRewardPanel");
         super.render();
         vos = Unify.vos("RechargeLandingRewardUser");
         propMessage = this.createPropBodyMessage(265,331,2,2,304);
         btnGet = this.createMcButton("btnGet");
         txtNum = this.createTextField(760,526,124,27,"left",16);
         this.update();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click");
      }
      
      public function update() : void
      {
         var _loc11_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Object = null;
         var _loc6_:Number = Number(RechargeManager.getIns().landingReward.lastGetTime || 0);
         var _loc4_:Number = GameData.serverTime;
         var _loc8_:String = DateModelManager.getIns().getFullDateTime(_loc6_);
         var _loc2_:String = DateModelManager.getIns().getFullDateTime(_loc4_);
         var _loc5_:int = int(RechargeManager.getIns().landingReward.day || 0);
         if(_loc8_ == _loc2_ || _loc5_ == vos.length)
         {
            btnGet.gotoStop(4,true);
            _loc5_--;
         }
         var _loc3_:int = vos.length - 1;
         var _loc1_:Boolean = _loc5_ >= _loc3_;
         var _loc7_:int = _loc1_ ? 1 : 2;
         this.removePropBodyAll(propMessage);
         _loc11_ = 0;
         while(_loc11_ < _loc7_)
         {
            _loc9_ = _loc11_ + _loc5_;
            _loc9_ = _loc1_ ? _loc3_ : _loc9_;
            _loc10_ = vos[_loc9_];
            propMessage.propBodys[_loc11_].addPropByItemVo(new ItemVo(101000026,_loc10_.count));
            _loc11_++;
         }
         if(_loc1_)
         {
            this.getMc("item1").x = 358;
            this.getMc("item2").visible = false;
            this.btnGet.buttonmc.x = 441;
            propMessage.x = 0;
            propMessage.propBodys[0].x = 453;
            propMessage.propBodys[1].visible = false;
         }
         this.addPropBodyEvent(propMessage);
         _loc5_ = int(RechargeManager.getIns().landingReward.day || 0);
         txtNum.text = "已领取次数：" + _loc5_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

