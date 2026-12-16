package modules.starMaze.view
{
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.MazeDeployConfigVO;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   import xingdou.MazeDungeonManager;
   
   public class StarMazeRewardView extends BasicView
   {
      
      protected var data:Object;
      
      protected var items:Array = [];
      
      protected var txtTips:TextField;
      
      protected var freeCount:int = 0;
      
      protected var vo:MazeDeployConfigVO;
      
      public function StarMazeRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rewardPanel");
         super.render();
         this.createItem();
         this.txtTips = this.createTextField(361,440,218,25,"center",18);
         this.update();
      }
      
      private function createItem() : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         vo = MazeDungeonManager.getIns().GetDeployConfigById(CommonConfig.mazeChapterMax);
         var _loc1_:Array = vo.mazeReward.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc3_ = _loc5_ + 1;
            _loc4_ = int(_loc1_[_loc5_]);
            _loc2_ = new Item(mainPanel["item" + _loc3_],_loc4_,vo);
            _loc2_.newAddEventListener("event-click",onClick);
            items.push(_loc2_);
            _loc5_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         freeCount = MazeDungeonManager.getIns().rewardNum;
         this.txtTips.text = "本周剩余免费开启次数：" + freeCount;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
   }
}

import com.ywxgame.models.manager.EveryWeekSetting;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.MazeDeployConfigVO;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;
import xingdou.MazeDungeonManager;

class Item extends BasicView
{
   
   private var mcMoreBtn:McMoreButton;
   
   private var txtCount:TextField;
   
   private var txtMoney:TextField;
   
   private var rewardId:int;
   
   private var ticket:int;
   
   private var rewardCount:int = 0;
   
   private var index:int;
   
   protected var vo:MazeDeployConfigVO;
   
   public function Item(param1:MovieClip, param2:int, param3:MazeDeployConfigVO)
   {
      super();
      this.mainPanel = param1;
      this.rewardId = param2;
      this.vo = param3;
      index = int(param1.name.substr(4));
      this.mainPanel["rewardBox"].gotoAndStop(index);
      this.mainPanel["rewardItemBg"].gotoAndStop(param2 > 0 ? 1 : 2);
      ticket = param3.rewardTicket.split(";")[index - 1];
      this.propMessage = this.createPropBodyMessage(125,10,3,3,13);
      this.txtCount = this.createTextField(88,48,15,25,"center",18,16777113,true);
      this.txtMoney = this.createTextField(380,57,59,20,"center",14);
      this.mainPanel.addChild(this.propMessage);
      this.mainPanel.addChild(this.txtCount);
      this.mainPanel.addChild(this.txtMoney);
      this.mcMoreBtn = this.createMcMoreButton("mcBtn");
      this.mainPanel["mcBtn"].visible = param2 > 0;
      this.propMessage.visible = param2 > 0;
      this.update();
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var e:MoonEvent = param1;
      var send:* = function():void
      {
         newDispatchEvent("event-click",{
            "type":type,
            "rewardId":rewardId
         });
      };
      var type:int = int(mcMoreBtn.currentPage);
      if(type == 1)
      {
         if(rewardCount > 0)
         {
            this.againSure(0,"是否花费" + ticket + "点券领取奖励?").backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  send();
               };
            })();
         }
         else
         {
            alert(0,"无奖励次数");
         }
      }
      else if(rewardCount > 0)
      {
         send();
      }
      else
      {
         alert(490 + index - 1);
      }
   }
   
   public function update() : void
   {
      var _loc1_:RewardVo = null;
      var _loc3_:int = 0;
      var _loc2_:ItemVo = null;
      if(rewardId > 0)
      {
         this.removePropBodyAll(propMessage);
         Unify.hide(propMessage.array);
         _loc1_ = ItemVoManager.getIns().getConfigVoById(rewardId,"Reward") as RewardVo;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.itemIds.length)
         {
            _loc2_ = new ItemVo(_loc1_.itemIds[_loc3_],_loc1_.itemNums[_loc3_]);
            this.propMessage.propBodys[_loc3_].addPropByItemVo(_loc2_);
            this.propMessage.propBodys[_loc3_].visible = true;
            _loc3_++;
         }
         this.addPropBodyEvent(propMessage);
         rewardCount = EveryWeekSetting.getIns().mazeReward[rewardId];
         txtCount.text = "" + rewardCount;
      }
      mcMoreBtn.currentPage = MazeDungeonManager.getIns().rewardNum > 0 ? 0 : 1;
      if(this.propMessage.visible)
      {
         txtMoney.text = mcMoreBtn.currentPage == 0 ? "" : ticket + "点券";
      }
   }
}
