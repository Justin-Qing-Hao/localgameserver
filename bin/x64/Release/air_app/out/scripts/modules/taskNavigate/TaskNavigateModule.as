package modules.taskNavigate
{
   import com.ywxgame.face.IClear;
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.TaskManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import modules.BasicModule;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.ScrollBar;
   import org.moon.utils.Scale9Image;
   
   public class TaskNavigateModule extends BasicModule implements IUpdate, IClear
   {
      
      private var items:Array = [];
      
      private var main:MovieClip;
      
      private var scale9:Scale9Image;
      
      private var scrollBar:ScrollBar;
      
      private var container:Sprite;
      
      public function TaskNavigateModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         super.render();
         var _loc2_:int = 45;
         main = mainPanel["main"];
         mainPanel["btn"].y = 270 + _loc2_;
         main.y = 310 + _loc2_;
         var _loc4_:int = main.width / 3;
         var _loc3_:int = main.height / 3;
         var _loc1_:Rectangle = new Rectangle(32,40,100,20);
         scale9 = new Scale9Image(main,"auto",true,_loc1_);
         scale9.height = 150;
         main.removeChildren();
         main.addChild(scale9);
         createScroll(main.width - 15,2,main.width - 15,main.height - 4);
      }
      
      protected function createScroll(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         container = new Sprite();
         container.graphics.drawRect(0,0,param3,param4);
         container.graphics.beginFill(0,0);
         main.addChild(container);
         scrollBar = CreateComponent.createScroll(container,param1,param2,param3,param4);
         main.addChild(scrollBar);
      }
      
      public function updateItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         clearData();
         var _loc3_:Array = TaskManager.getIns().showNavigate();
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.setData(_loc3_[_loc2_]);
            items.push(_loc1_);
            container.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,2,0,2);
      }
      
      public function clearData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.wdcgame.frame.ApplicationFacade;
import com.ywxgame.face.IData;
import com.ywxgame.models.vo.TaskDataVo;
import flash.events.TextEvent;
import flash.text.TextField;
import models.GameData;
import models.constants.Const;
import models.vo.module.ItemVoManager;
import models.vo.module.TaskVo;
import modules.abc.TextName;
import modules.basic.BasicView;
import modules.task.utils.TaskConst;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   public var title:TextField;
   
   public var content:TextName;
   
   public var taskDataVo:TaskDataVo;
   
   public var taskVo:TaskVo;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      addMovieClip("icon",2,2);
      title = createTextField(28,0,150,23,"left",16,16777011,true);
      content = new TextName(5,25,150,23,14,"left",16777215,true);
      content.number = 15;
      content.min = 13;
      this.addChild(content);
   }
   
   public function setData(param1:Object) : void
   {
      taskDataVo = param1 as TaskDataVo;
      taskVo = ItemVoManager.getIns().getConfigVoById(taskDataVo.id,"TaskType") as TaskVo;
      title.text = TaskConst.TASKTYPES[taskDataVo.taskClass] + " " + taskVo.name;
      content.htmlText = TipsManager.link(taskContent,taskVo.dungeonId);
      content.textField.mouseEnabled = true;
      content.textField.addEventListener("link",onLinkEventHandler);
   }
   
   private function onLinkEventHandler(param1:TextEvent) : void
   {
      var _loc2_:int = int(param1.text);
      if(GameData.playerPos != "battle")
      {
         if(taskVo.taskType == 25)
         {
            Unify.sendNotification("CLOSE_MODULE");
            Unify.sendNotification("CMD_CREATE_MODULE",null,"starMaze");
            return;
         }
         if(taskVo.openModule == "teamThree")
         {
            Unify.sendNotification("CLOSE_MODULE");
            Unify.sendNotification("CMD_CREATE_MODULE",null,"teamThree");
            return;
         }
         ApplicationFacade.getInstance().sendNotification(Const.CMD_GO_FIGHT,_loc2_);
      }
   }
   
   private function get taskContent() : String
   {
      var _loc1_:String = "";
      if(taskVo.specialTarget != "-1")
      {
         return taskVo.specialTarget;
      }
      switch(taskVo.taskType)
      {
         case 0:
         case 7:
         case 58:
         case 50:
            _loc1_ = TipsManager.white("通关" + taskVo.targetDescribe) + progress;
            break;
         case 1:
            _loc1_ = TipsManager.white("战胜boss" + taskVo.targetDescribe) + progress;
            break;
         case 2:
            _loc1_ = TipsManager.white("收集道具" + taskVo.targetDescribe) + progress;
            break;
         case 3:
            _loc1_ = TipsManager.white("达到等级" + taskVo.targetNum) + progress;
            break;
         case 4:
            _loc1_ = taskVo.targetDescribe + progress;
      }
      return _loc1_;
   }
   
   private function get progress() : String
   {
      var _loc3_:String = " [";
      var _loc2_:int = int(taskDataVo.progress[taskVo.targetId.split(";")[0]]);
      var _loc1_:int = int(taskVo.targetNum.split(";")[0]);
      _loc3_ += _loc2_;
      _loc3_ += "/" + _loc1_ + "]";
      if(_loc2_ >= _loc1_)
      {
         _loc3_ = TipsManager.green(_loc3_);
      }
      else
      {
         _loc3_ = TipsManager.red(_loc3_);
      }
      return _loc3_;
   }
}
