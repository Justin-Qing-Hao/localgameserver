package modules.maxYearTogether.view
{
   import com.ywxgame.models.manager.MaxYearManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.vo.module.MaxYearTaskVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class MaxYTYutuView extends BasicViewNumPage
   {
      
      protected var progress1:McProgressBar;
      
      protected var progress2:McProgressBar;
      
      protected var txtExp:TextField;
      
      protected var txtNum:TextField;
      
      protected var taskLast:MaxYearTaskVo;
      
      protected var items:Array;
      
      protected var datas:Array;
      
      protected var taskDataVo:TaskDataVo;
      
      protected var currValue:int = 0;
      
      public function MaxYTYutuView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("yutuPanel");
         super.render();
         progress1 = this.getMcProgress(this.getMc("progress1"));
         progress2 = this.getMcProgress(this.getMc("progress2"));
         txtExp = this.createTextField(402,270,90,23,"center",16,16777215);
         txtNum = this.createTextField(724,241,90,23,"center",16,16776960,true,5380886);
         txtNum.text = txtExp.text = "100";
         this.createtTitleTextMultiline(256,114,535,50,MaxYearManager.getIns().helpVo.tips5,0,16,16776960,true,5380886);
         this.createTitleText(564,491,294,MaxYearManager.getIns().helpVo.tips6,0,"right",14);
         this.createItems();
         help = new BasicHelp(mainPanel);
         help.tip.addDisplayEvent("btnCoin",0,MaxYearManager.getIns().helpVo.tips3);
      }
      
      protected function createItems() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemView = null;
         onePageNum = 4;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new ItemView(this.moduleName);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,2,16,10,250,307);
         this.datas = MaxYearManager.getIns().taskConfigs;
         this.createNumPageBar(datas.length,500,487);
         this.taskLast = MaxYearManager.getIns().taskLast;
         this.taskDataVo = TaskManager.getIns().getMaxYearYutuTask(taskLast.id);
         this.update();
      }
      
      public function update() : void
      {
         this.updateViewer(recordPage);
         var _loc3_:SimpleButton = this.getBtn("btnCoin");
         var _loc2_:int = int(this.taskLast.targetNum);
         if(taskDataVo)
         {
            _loc2_ = int(taskDataVo.progress["quxiefu"] || 0);
            this.redPointUpdate(_loc3_,taskDataVo.isCanGetReward,10,10);
         }
         var _loc1_:int = int(this.taskLast.targetNum);
         txtNum.text = "驱邪符：" + Unify.player.quxiefu;
         txtExp.text = String(_loc1_ - _loc2_) + "/" + _loc1_;
         progress2.value = _loc2_ / _loc1_;
         if(currValue == 0)
         {
            progress1.value = _loc2_ / _loc1_;
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:ItemView = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.setData(datas[_loc3_]);
               _loc2_.visible = true;
               _loc2_.newAddEventListener("event-click",onClick);
            }
            _loc4_++;
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("complete",param1.data);
      }
      
      protected function playNextFrame(param1:int) : void
      {
         var frame:int;
         var mc1:MovieClip;
         var count:int = param1;
         var nextFrame:* = function():void
         {
            if(progress1)
            {
               if(mc1.currentFrame < frame)
               {
                  mc1.nextFrame();
                  setTimeout(nextFrame,50);
               }
            }
         };
         var curr:int = currValue + count;
         var total:int = int(this.taskLast.targetNum);
         if(curr > total)
         {
            return;
         }
         frame = Math.round(curr / total * 100);
         mc1 = progress1.progressmc;
         nextFrame();
      }
      
      public function get progressParam() : Object
      {
         currValue = int(taskDataVo.progress["quxiefu"] || 0);
         var _loc1_:int = Unify.player.quxiefu;
         playNextFrame(_loc1_);
         return {
            "taskId":taskDataVo.id,
            "count":_loc1_
         };
      }
      
      public function get coinParam() : Object
      {
         return {"qId":taskDataVo.id};
      }
      
      override public function dispose() : void
      {
         if(progress1)
         {
            progress1.dispose();
            progress1 = null;
         }
         if(progress2)
         {
            progress2.dispose();
            progress2 = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.TaskManager;
import com.ywxgame.models.vo.TaskDataVo;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.MaxYearTaskVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;
import org.moon.sun.McMoreButton;

class ItemView extends BasicView
{
   
   private var btnGet:McMoreButton;
   
   private var txtTitle:TextField;
   
   private var txtExp:TextField;
   
   private var total:int = 3;
   
   private var vo:MaxYearTaskVo;
   
   private var taskDataVo:TaskDataVo;
   
   public function ItemView(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("yutuItem");
      btnGet = this.createMcMoreButton("btnGet");
      this.txtTitle = this.createTextField(9,3,175,20,"left",14);
      this.txtExp = this.createTextField(196,3,87,20,"right",14);
      this.propMessage = this.createPropBodyMessage(12,22,total,total,5);
      this.propMessage.scaleX = this.propMessage.scaleY = 0.95;
   }
   
   override protected function addMcBtnEvent(param1:McButton) : void
   {
      param1.addEvent();
      param1.isButtonModel = true;
      param1.newAddEventListener("event-up",onMoonHandler);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(taskDataVo.status == 2)
      {
         btnGet.isButtonModel = false;
      }
      var _loc2_:Object = {};
      if(taskDataVo.isCanGetReward)
      {
         _loc2_ = {"id":vo.id};
      }
      else
      {
         _loc2_ = {
            "open":vo.openModule,
            "param":vo.openModuleParam
         };
      }
      this.newDispatchEvent("event-click",_loc2_);
   }
   
   public function setData(param1:MaxYearTaskVo) : void
   {
      var _loc6_:int = 0;
      var _loc2_:PropBody = null;
      var _loc3_:String = null;
      this.vo = param1;
      this.txtTitle.text = vo.name;
      this.removePropBodyAll(propMessage);
      var _loc4_:RewardVo = ItemVoManager.getIns().getConfigVoById(vo.rewardId,"Reward") as RewardVo;
      _loc6_ = 0;
      while(_loc6_ < total)
      {
         _loc2_ = this.propMessage.propBodys[_loc6_];
         if(_loc6_ < _loc4_.itemIds.length)
         {
            _loc2_.addPropByItemVo(new ItemVo(_loc4_.itemIds[_loc6_],_loc4_.itemNums[_loc6_]));
         }
         _loc6_++;
      }
      this.addPropBodyEvent(propMessage);
      taskDataVo = TaskManager.getIns().getMaxYearYutuTask(vo.id);
      var _loc5_:String = this.vo.targetNum;
      if(taskDataVo)
      {
         _loc5_ = taskDataVo.progress[vo.targetId] || "0";
      }
      this.txtExp.text = "进度：" + _loc5_ + "/" + this.vo.targetNum;
      if(taskDataVo == null || taskDataVo.status == 3)
      {
         btnGet.isButtonModel = false;
         btnGet.buttonmc.gotoAndStop(btnGet.buttonmc.totalFrames);
      }
      else
      {
         btnGet.isButtonModel = true;
         btnGet.currentPage = taskDataVo.status == 1 ? 0 : 1;
         _loc3_ = btnGet.currentPage == 1 ? "#006600" : "#5F1E05";
         this.txtTitle.htmlText = TipsManager.selectColor(this.txtTitle.text,_loc3_);
      }
   }
}
