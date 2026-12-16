package modules.mayDay.view
{
   import com.ywxgame.models.manager.MayDayManager;
   import flash.text.TextField;
   import models.vo.module.WorkersRewardVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.ArrayManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class MayDayRewardView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var vos:Array;
      
      protected var txtTip:TextField;
      
      public function MayDayRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("reward1Panel");
         super.render();
         onePageNum = 3;
         this.createItem();
         this.initData();
         txtTip = this.createTextField(347,183,306,32,"center",24,16776960,true,6034432);
         txtTip.text = Unify.tip(794,MayDayManager.getIns().totalScore);
      }
      
      private function initData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:WorkersRewardVo = null;
         vos = Unify.vos("WorkersReward");
         vos = ArrayManager.getIns().getVosByParam(vos,["rewardType"],[1]);
         _loc2_ = 0;
         while(_loc2_ < vos.length)
         {
            _loc1_ = vos[_loc2_];
            _loc1_.hasReward = 0;
            if(MayDayManager.getIns().getRewardById(_loc1_.id))
            {
               _loc1_.hasReward = 1;
            }
            _loc2_++;
         }
         Unify.arraySortByParams(vos,["hasReward","id"]);
         this.total = vos.length;
         this.createNumPageBar(total,490,465);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 1;
         while(_loc2_ <= onePageNum)
         {
            _loc1_ = new Item(this.getMc("item" + _loc2_));
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,273,220);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function update() : void
      {
         updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc5_);
            if(_loc3_ < total)
            {
               _loc4_ = vos[_loc3_];
               _loc2_ = items[_loc5_];
               _loc2_.setData(_loc4_);
               _loc2_.visible = true;
            }
            _loc5_++;
         }
      }
   }
}

import com.ywxgame.models.manager.MayDayManager;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.WorkersRewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView
{
   
   private var txtTip:TextField;
   
   private var vo:WorkersRewardVo;
   
   private var mcBtn:McButton;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      param1.x = param1.y = 0;
      this.addChild(mainPanel);
      txtTip = this.createTextField(12,26,232,25,"left",18,16711632,true,6034432);
      propMessage = this.createPropBodyMessage(280,8);
      mcBtn = this.createMcButton("btn");
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as WorkersRewardVo;
      this.txtTip.text = "累计获得粮食：" + vo.workersMoney;
      removePropBodyAll(propMessage);
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(vo.subType,vo.count));
      addPropBodyEvent(propMessage);
      var _loc2_:int = MayDayManager.getIns().totalScore;
      mcBtn.gotoStop(1);
      if(_loc2_ >= vo.workersMoney)
      {
         mcBtn.buttonIsEnabled(true);
         if(MayDayManager.getIns().getRewardById(vo.id))
         {
            mcBtn.gotoStop(4,true);
         }
      }
      else
      {
         mcBtn.buttonIsEnabled(false);
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",{"id":vo.id});
   }
   
   override public function dispose() : void
   {
      if(txtTip)
      {
         txtTip = null;
         vo = null;
         mcBtn.dispose();
         mcBtn = null;
      }
      super.dispose();
   }
}
