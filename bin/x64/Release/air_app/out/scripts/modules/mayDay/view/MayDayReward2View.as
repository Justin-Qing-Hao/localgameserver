package modules.mayDay.view
{
   import com.ywxgame.models.manager.MayDayManager;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.WorkersRewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.mayDay.model.MayDayProxy;
   import modules.utils.ArrayManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class MayDayReward2View extends BasicView
   {
      
      private var mcBtn:McButton;
      
      protected var txtTip:TextField;
      
      protected var txtPre:TextField;
      
      protected var vos:Array;
      
      public function MayDayReward2View()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("reward2Panel");
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(791);
         mcBtn = this.createMcButton("btn_get");
         propMessage = this.createPropBodyMessage(461,305);
         txtTip = this.createTextField(337,182,306,32,"center",24,16776960,true,6034432);
         txtTip.text = Unify.tip(794,MayDayManager.getIns().totalScore);
         txtPre = this.createTextField(246,223,494,32,"center",24,16776147,true,6034432);
         vos = Unify.vos("WorkersReward");
         vos = ArrayManager.getIns().getVosByParam(vos,["rewardType"],[2]);
         Unify.arraySortByParam(vos,"id");
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:WorkersRewardVo = null;
         var _loc8_:int = 0;
         var _loc7_:WorkersRewardVo = null;
         var _loc6_:Number = param1.all + 1;
         var _loc4_:Number = Number(param1.cur);
         _loc4_ = _loc4_ > _loc6_ ? _loc6_ : _loc4_;
         var _loc3_:Number = (1 - _loc4_ / _loc6_) * 1000;
         var _loc2_:String = (String(_loc3_ / 10)).substr(0,4);
         txtPre.text = Unify.tip(793,_loc2_);
         _loc8_ = 0;
         while(_loc8_ < vos.length)
         {
            _loc7_ = vos[_loc8_];
            if(_loc3_ < _loc7_.beyondPercent)
            {
               _loc5_ = _loc7_;
               break;
            }
            _loc8_++;
         }
         if(_loc5_ && _loc5_.count == 0)
         {
            mcBtn.buttonIsEnabled(false);
         }
         else
         {
            mcBtn.buttonIsEnabled(true);
            this.update();
         }
         removePropBodyAll(propMessage);
         propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc5_.subType,_loc5_.count));
         addPropBodyEvent(propMessage);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(DateModelManager.getIns().isTimeWithinByActivityId(MayDayProxy.workerDayVo.rankRewardActivityId))
         {
            this.newDispatchEvent("event-click");
         }
         else
         {
            alert(792);
         }
      }
      
      public function update() : void
      {
         if(MayDayManager.getIns().hasRankReward())
         {
            if(mcBtn)
            {
               mcBtn.gotoStop(4,true);
            }
         }
      }
   }
}

