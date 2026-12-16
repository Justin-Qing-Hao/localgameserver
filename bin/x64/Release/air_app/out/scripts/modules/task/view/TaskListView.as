package modules.task.view
{
   import com.ywxgame.face.IData;
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.TaskManager;
   import flash.text.TextField;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityCommon;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McNextPrevNumBar;
   
   public class TaskListView extends BasicViewNumPage implements IData, IUpdate
   {
      
      private var items:Vector.<Item>;
      
      private var tasks:Array = [];
      
      private var txtTitle:TextField;
      
      private var titles:Array;
      
      private var curr:Item;
      
      private var type:int;
      
      protected var numberBar:McNextPrevNumBar;
      
      protected var mcBtn:McMoreButton;
      
      public function TaskListView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         this.moduleName = "task";
         mainPanel = addMovieClip("taskList");
         onePageNum = 6;
         items = new Vector.<Item>();
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this,117,155 + _loc2_ * 56);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         titles = ["完成主线任务，获得高额奖励","支线任务","日常任务可接次数：","悬赏任务","限时任务"];
         txtTitle = createTextField(126,128,280,24,"left",16,15553536);
         mcBtn = this.createMcMoreButton("btn_gx");
         if(ActivityManager.getIns().getDataOtherState(ActivityCommon.dayTaskRedPoint))
         {
            mcBtn.currentPage = 1;
         }
         else
         {
            mcBtn.currentPage = 0;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         mcBtn.currentPage = 1 - mcBtn.currentPage;
         var _loc2_:int = ActivityCommon.dayTaskRedPoint;
         var _loc4_:int = mcBtn.currentPage;
         var _loc3_:RequestProxy = new RequestProxy();
         _loc3_.sendMessage("scene.activityHandler.setActivityClose",null,{
            "id":_loc2_,
            "state":_loc4_
         });
         ActivityManager.getIns().updateDataOtherState(_loc2_,_loc4_);
         Unify.sendNotification("UPDATE_DAY_RED");
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         var _loc3_:Item = param1.currentTarget as Item;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = items[_loc4_];
            if(_loc3_ == _loc2_)
            {
               _loc2_.select();
               curr = _loc2_;
            }
            else
            {
               _loc2_.noselect();
            }
            _loc4_++;
         }
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function updateItem() : void
      {
         curr.updateItem();
      }
      
      public function setData(param1:Object) : void
      {
         type = int(param1);
         if(type == 0)
         {
            tasks = TaskManager.getIns().showMain();
         }
         else
         {
            TaskManager.getIns().type = type;
            tasks = TaskManager.getIns().current;
         }
         if(type == 1)
         {
            tasks = TaskManager.getIns().checkNextTask(tasks);
         }
         updateTitle();
         TaskManager.getIns().sortTask(tasks);
         this.createNumPageBarNew(tasks.length,260,493);
         mcBtn.buttonmc.visible = type == 2;
      }
      
      public function updateTitle() : void
      {
         txtTitle.text = titles[type];
         if(type == 2)
         {
            txtTitle.text += TaskManager.getIns().dayTaskNum;
         }
      }
      
      protected function createNumPageBarNew(param1:*, param2:int, param3:int) : void
      {
         if(numberBar)
         {
            numberBar.removeFromParent(true);
            numberBar.newRemoveEventListener("change",onNumberBarChange);
            numberBar = null;
         }
         numberBar = new McNextPrevNumBar();
         numberBar.newAddEventListener("change",onNumberBarChange);
         numberBar.setPageNum(5);
         numberBar.setData(Math.ceil(param1 / onePageNum));
         numberBar.createPageBar(param2,param3);
         this.addChild(numberBar);
      }
      
      protected function onNumberBarChange(param1:MoonEvent) : void
      {
         recordPage = int(param1.data) - 1;
         this.updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Item = null;
         var _loc2_:int = 0;
         if(items == null)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = items[_loc4_];
            _loc3_.visible = false;
            _loc4_++;
         }
         if(tasks.length == 0)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = _loc4_ + param1 * onePageNum;
            if(_loc2_ < tasks.length)
            {
               _loc3_ = items[_loc4_];
               _loc3_.visible = true;
               _loc3_.setData(tasks[_loc2_]);
            }
            _loc4_++;
         }
         items[0].onSendMessage();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.vo.TaskDataVo;
import flash.display.Sprite;
import flash.text.TextField;
import flash.utils.setTimeout;
import models.vo.module.ItemVoManager;
import models.vo.module.TaskVo;
import modules.basic.BasicListItem;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicListItem
{
   
   private var taskDataVo:TaskDataVo;
   
   private var mcBtn:McButton;
   
   private var text:TextField;
   
   public function Item(param1:Sprite, param2:Number, param3:Number)
   {
      super(param1,param2,param3);
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "task";
      mainPanel = addMovieClip("item_list");
      mcBtn = createMcButton("btn");
      text = createTextField(44,14,160,25,"left",18,6233605);
      mainPanel.addChildAt(text,1);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      onSendMessage();
   }
   
   public function noselect() : void
   {
      mcBtn.isButtonModel = true;
      mcBtn.buttonmc.gotoAndStop(1);
   }
   
   public function select() : void
   {
      mcBtn.isButtonModel = false;
      mcBtn.buttonmc.gotoAndStop(3);
      setTimeout((function():*
      {
         var delay:Function;
         return delay = function():void
         {
            mcBtn.buttonmc.gotoAndStop(3);
         };
      })(),50);
   }
   
   public function onSendMessage() : void
   {
      this.newDispatchEvent("event-click",taskDataVo);
   }
   
   override public function updateItem() : void
   {
      if(taskDataVo.status == 0)
      {
         mainPanel.iconStatus.visible = false;
      }
      else
      {
         mainPanel.iconStatus.visible = true;
         mainPanel.iconStatus.gotoAndStop(taskDataVo.status);
      }
      this.setNoMouseEvent(mainPanel.iconStatus);
      this.setNoMouseEvent(mainPanel.iconClass);
   }
   
   override public function setData(param1:Object) : void
   {
      taskDataVo = param1 as TaskDataVo;
      mainPanel.iconClass.gotoAndStop(taskDataVo.taskClass + 1);
      updateItem();
      text.text = (ItemVoManager.getIns().getConfigVoById(taskDataVo.id,"TaskType") as TaskVo).name;
   }
}
