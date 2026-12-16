package modules.task.view
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.ywxgame.face.IData;
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.module.TaskVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class TaskContentView extends BasicView implements IData, IUpdate
   {
      
      private var mcBtn:McMoreButton;
      
      private var txtTitle:TextField;
      
      private var txtDes:TextField;
      
      private var txtTarget:TextField;
      
      private var txtGet:TextField;
      
      private var txtProp:TextField;
      
      private var taskVo:TaskVo;
      
      private var taskDataVo:TaskDataVo;
      
      private var onePageNum:int = 5;
      
      public function TaskContentView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         txtTitle = createTextField(511,135,173,28,"center",20,0);
         txtDes = TextManager.createTextMultiline(391,170,417,91,16,6233605);
         txtTarget = TextManager.createTextMultiline(391,291,417,68,16,6233605);
         txtGet = TextManager.createTextMultiline(391,388,417,60,16,6233605);
         txtProp = TextManager.createTextMultiline(442,414,360,75,16,6233605);
         this.addChild(txtDes);
         this.addChild(txtTarget);
         this.addChild(txtGet);
         this.addChild(txtProp);
         propMessage = createPropBodyMessage(442,411,onePageNum,onePageNum,5);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("taskContent");
         this.addChildAt(mainPanel,0);
         super.render();
         mcBtn = createMcMoreButton("btn_jsrw");
         setBtn();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",{"type":mcBtn.currentPage});
      }
      
      public function clear() : void
      {
         txtTitle.text = txtDes.text = txtTarget.text = txtGet.text = "";
         hideProp();
         if(mcBtn)
         {
            mcBtn.buttonmc.visible = false;
            getBtn("btn_fqrw").visible = false;
            getBtn("btn_zdqw").visible = false;
         }
      }
      
      public function updateItem() : void
      {
         setBtn();
         updateTask();
      }
      
      private function updateTask() : void
      {
         if(taskVo && taskVo.taskType == 4)
         {
            txtTarget.text = "地点：善见城\n目标：" + taskContent;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:String = null;
         taskDataVo = param1 as TaskDataVo;
         taskVo = ItemVoManager.getIns().getConfigVoById(taskDataVo.id,"TaskType") as TaskVo;
         var _loc3_:RewardVo = ItemVoManager.getIns().getConfigVoById(taskVo.rewardId,"Reward") as RewardVo;
         var _loc5_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(taskVo.dungeonId);
         txtTitle.text = taskVo.name;
         txtDes.text = taskVo.describe;
         if(taskVo.showTargetDungeon != "-1")
         {
            _loc2_ = taskVo.showTargetDungeon;
         }
         else if(_loc5_)
         {
            _loc2_ = _loc5_.name;
         }
         else if(taskVo.taskType == 4)
         {
            _loc2_ = "善见城";
         }
         txtTarget.text = "地点：" + _loc2_ + "\n目标：" + taskContent;
         var _loc4_:Array = String(_loc3_.counts[0]).split(",");
         txtGet.text = "灵魂：" + _loc4_[1] + "                 经验：" + _loc4_[0] + "\n物品：";
         setBtn();
         setProp(_loc3_);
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
               _loc1_ = "通关" + taskVo.targetDescribe + progress;
               break;
            case 1:
               _loc1_ = "战胜boss" + taskVo.targetDescribe + progress;
               break;
            case 2:
               _loc1_ = "收集道具" + taskVo.targetDescribe + progress;
               break;
            case 3:
               _loc1_ = "达到等级" + taskVo.targetNum + progress;
               break;
            case 4:
               _loc1_ = taskVo.targetDescribe + progress;
         }
         return _loc1_;
      }
      
      private function hideProp() : void
      {
         var _loc1_:int = 0;
         removePropBodyAll(propMessage);
         _loc1_ = 0;
         while(_loc1_ < onePageNum)
         {
            propMessage.propBodys[_loc1_].visible = false;
            _loc1_++;
         }
      }
      
      private function setProp(param1:RewardVo) : void
      {
         var _loc4_:Array = null;
         var _loc6_:Array = null;
         var _loc9_:int = 0;
         var _loc8_:String = null;
         var _loc7_:Array = null;
         var _loc3_:Array = null;
         var _loc2_:PropBody = null;
         var _loc5_:ItemVo = null;
         hideProp();
         if(param1.describe1 == "-1")
         {
            _loc4_ = [];
            _loc6_ = [];
            _loc9_ = 0;
            while(_loc9_ < param1.types.length)
            {
               _loc8_ = param1.types[_loc9_];
               if(_loc8_ == "item" || _loc8_ == "equipment")
               {
                  _loc7_ = String(param1.subTypes[_loc9_]).split(",");
                  _loc4_ = _loc4_.concat(_loc7_);
                  _loc3_ = String(param1.counts[_loc9_]).split(",");
                  _loc6_ = _loc6_.concat(_loc3_);
               }
               _loc9_++;
            }
            _loc9_ = 0;
            while(_loc9_ < _loc4_.length)
            {
               _loc2_ = propMessage.propBodys[_loc9_];
               _loc5_ = new ItemVo();
               _loc5_.setItemIdNum(_loc4_[_loc9_],_loc6_[_loc9_]);
               propMessage.propBodys[_loc9_].visible = true;
               propMessage.propBodys[_loc9_].addPropByItemVo(_loc5_);
               _loc9_++;
            }
            txtProp.text = "";
         }
         else
         {
            txtProp.text = param1.describe1;
         }
         addPropBodyEvent(propMessage);
      }
      
      private function setBtn() : void
      {
         if(mcBtn && taskDataVo)
         {
            mcBtn.buttonmc.visible = true;
            switch(taskDataVo.status)
            {
               case 0:
                  mcBtn.currentPage = 0;
                  setTaskButton(false);
                  break;
               case 1:
                  mcBtn.currentPage = 1;
                  setTaskButton(true);
                  break;
               case 2:
                  mcBtn.currentPage = 2;
                  setTaskButton(false);
            }
            if(taskDataVo.taskClass == 0)
            {
               if(mainPanel)
               {
                  setTaskButton(false);
               }
            }
         }
         else if(mcBtn)
         {
            Unify.hide(mcBtn.buttonmc);
            setTaskButton(false);
         }
      }
      
      private function setTaskButton(param1:Boolean) : void
      {
         var _loc2_:LevelConfigVO = null;
         if(param1)
         {
            Unify.show(getBtn("btn_fqrw"),getBtn("btn_zdqw"));
            if(taskVo)
            {
               _loc2_ = ItemVoManager.getIns().getLevelConfigVo(taskVo.dungeonId);
               if(_loc2_ && _loc2_.difficult != 1 && _loc2_.difficult != 2)
               {
                  Unify.hide(getBtn("btn_zdqw"));
               }
            }
         }
         else
         {
            Unify.hide(getBtn("btn_fqrw"),getBtn("btn_zdqw"));
         }
         Unify.hide(getBtn("btn_zdqw"));
      }
      
      private function get progress() : String
      {
         var _loc3_:String = "（";
         var _loc2_:int = int(taskDataVo.progress[taskVo.targetId.split(";")[0]]);
         var _loc1_:int = int(taskVo.targetNum.split(";")[0]);
         _loc3_ += _loc2_;
         return _loc3_ + ("/" + _loc1_ + "）");
      }
      
      public function get taskData() : TaskVo
      {
         return taskVo;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

