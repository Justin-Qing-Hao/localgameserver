package modules.oldRecordReturn.view
{
   import com.ywxgame.models.manager.OldRecordReturnManager;
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class OldView extends BasicView
   {
      
      protected var rewards:Array = [];
      
      protected var tasks:Array = [];
      
      protected var txtInput:TextField;
      
      protected var txtScore:TextField;
      
      protected var txtTips:TextField;
      
      protected var txtTime:TextField;
      
      protected var btnCodeReward:McButton;
      
      public function OldView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc5_:int = 0;
         var _loc2_:ItemReward = null;
         var _loc3_:ItemTask = null;
         mainPanel = addMovieClipAt("oldPanel");
         super.render();
         if(OldRecordReturnManager.getIns().isOldRecord == 0)
         {
            alert(0,"你可能离线不足30天");
            return;
         }
         var _loc4_:Array = OldRecordReturnManager.getIns().rewardIds;
         _loc5_ = 0;
         while(_loc5_ < 9)
         {
            _loc2_ = new ItemReward(moduleName);
            _loc2_.newAddEventListener("event-click",onClickReward);
            _loc2_.setRewardId(_loc4_[_loc5_]);
            this.addChild(_loc2_);
            rewards.push(_loc2_);
            _loc5_++;
         }
         var _loc1_:Array = Unify.vos("OldRecordTask");
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            _loc3_ = new ItemTask(moduleName);
            _loc3_.newAddEventListener("event-click",onClickTask);
            _loc3_.setConfig(_loc1_[_loc5_]);
            this.addChild(_loc3_);
            tasks.push(_loc3_);
            _loc5_++;
         }
         Unify.displayRank(rewards,3,11,6,97,248);
         Unify.displayRank(tasks,1,0,2.2,390,177);
         this.propMessage = this.createPropBodyMessage(437,111,3,3,2);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(882);
         txtTime = this.createTitleText(113,143,252,"",886,"center",18,16777215);
         txtInput = this.createInputTextField(522,86,177,22,"none",16,11169615);
         txtScore = this.createTextField(166,189,144,29,"center",21,11812877,true,16777215);
         txtTips = this.createTextField(102,224,266,22,"center",15,10965029);
         btnCodeReward = this.createMcButton("btnCodeReward");
         this.updateItem();
         this.update();
      }
      
      protected function onClickReward(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      protected function onClickTask(param1:MoonEvent) : void
      {
         this.newDispatchEvent("complete",param1.data);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("start");
      }
      
      protected function updateItem() : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc1_:Array = OldRecordReturnManager.getIns().returnVo.cdkey_subType.split(",");
         var _loc3_:Array = OldRecordReturnManager.getIns().returnVo.cdkey_count.split(",");
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc2_ = propMessage.propBodys[_loc4_];
            _loc2_.addPropByItemVo(new ItemVo(_loc1_[_loc4_],_loc3_[_loc4_]));
            _loc4_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         txtTips.text = Unify.tip(883,OldRecordReturnManager.getIns().rewardCnt);
         txtScore.text = "回归积分：" + OldRecordReturnManager.getIns().score;
         var _loc1_:Array = Unify.tip(886).split(";");
         txtTime.text = _loc1_[OldRecordReturnManager.getIns().oldRecordLoginCnt];
         _loc2_ = 0;
         while(_loc2_ < tasks.length)
         {
            tasks[_loc2_].update();
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < rewards.length)
         {
            rewards[_loc2_].update();
            _loc2_++;
         }
         if(OldRecordReturnManager.getIns().inviteRid != null)
         {
            this.removeMcBtnEvent(btnCodeReward);
            btnCodeReward.gotoStop(4);
         }
      }
      
      public function get code() : String
      {
         return txtInput.text;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.OldRecordReturnManager;
import com.ywxgame.models.manager.TaskManager;
import com.ywxgame.models.vo.TaskDataVo;
import com.ywxgame.utils.ColorConst;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.OldRecordTaskVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class ItemReward extends BasicView
{
   
   private var txtName:TextField;
   
   private var propBody:PropBody;
   
   private var light:MovieClip;
   
   private var lockGet:MovieClip;
   
   private var vo:RewardVo;
   
   public function ItemReward(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("oldReward");
      txtName = this.createTextField(10,67,64,22);
      propMessage = createPropBodyMessage(12,16,1);
      propBody = propMessage.propBodys[0];
      light = this.getMovieClip("light");
      lockGet = this.getMovieClip("lockGet");
      light.x = 13;
      light.y = 16;
      lockGet.x = 55;
      lockGet.y = 7;
      lockGet.gotoAndStop(2);
      this.setNoMouseEvent(light);
      this.setNoMouseEvent(lockGet);
   }
   
   public function setRewardId(param1:int) : void
   {
      vo = Unify.vo(param1,"Reward");
      propBody.addPropByItemVo(new ItemVo(vo.itemIds[0],vo.itemNums[0]));
      this.addPropBodyEvent(propMessage);
   }
   
   public function update() : void
   {
      var _loc2_:int = 0;
      var _loc1_:int = 0;
      if(this.contains(light))
      {
         this.removeChild(light);
      }
      if(OldRecordReturnManager.getIns().hasGetReward(vo.id))
      {
         this.addChild(lockGet);
      }
      else
      {
         _loc2_ = OldRecordReturnManager.getIns().rewardCnt;
         _loc1_ = OldRecordReturnManager.getIns().canRewardCnt;
         if(_loc2_ != _loc1_)
         {
            this.addChild(light);
         }
      }
   }
   
   override protected function onClickPropHandler(param1:PropBody) : void
   {
      if(light.parent)
      {
         this.newDispatchEvent("event-click",{"rewardId":vo.id});
      }
   }
}

class ItemTask extends BasicView
{
   
   private var vo:OldRecordTaskVo;
   
   private var txtNum:TextField;
   
   private var txtTitle:TextField;
   
   private var txtProgress:TextField;
   
   private var btnGet:McButton;
   
   private var btn_go:SimpleButton;
   
   public function ItemTask(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("oldTask");
      propMessage = createPropBodyMessage(280,7,1);
      txtNum = this.createTextField(46,19,29,29,"center",21,16777215,true,11227665);
      txtTitle = this.createTextField(106,14,118,23,"left");
      txtProgress = this.createTextField(106,40,77,23,"left",16,8403486);
      this.btnGet = this.createMcButton("btnGet");
      this.btn_go = this.addBtnEventByName("btn_go");
      this.btn_go.y = this.btnGet.buttonmc.y;
   }
   
   public function setConfig(param1:Object) : void
   {
      this.vo = param1 as OldRecordTaskVo;
      var _loc5_:RewardVo = Unify.vo(this.vo.rewardId,"Reward");
      var _loc4_:Array = _loc5_.subType.split(";");
      var _loc3_:Array = _loc5_.count.split(";");
      txtNum.text = String(_loc3_[1]);
      txtTitle.text = this.vo.describe;
      var _loc2_:PropBody = propMessage.propBodys[0];
      _loc2_.addPropByItemVo(new ItemVo(_loc4_[0],_loc3_[0]));
      this.addPropBodyEvent(propMessage);
      this.update();
   }
   
   public function update() : void
   {
      var _loc6_:Number = NaN;
      var _loc5_:TaskDataVo = TaskManager.getIns().getOldRecordTaskData(vo.id);
      if(_loc5_ == null)
      {
         return;
      }
      btnGet.gotoStop(1);
      var _loc4_:Boolean = false;
      var _loc2_:Object = _loc5_.progress;
      var _loc3_:Number = 0;
      var _loc1_:Number = Number(_loc2_[vo.targetId] || 0);
      if(this.vo.id == 920001)
      {
         _loc4_ = true;
         _loc3_ = this.vo.targetNum / 60;
         _loc6_ = DateModelManager.getIns().onlineTime;
         _loc1_ += _loc6_ / 1000;
         _loc1_ = Math.floor(_loc1_ / 60);
         _loc1_ = _loc1_ > _loc3_ ? _loc3_ : _loc1_;
      }
      else
      {
         _loc3_ = Number(this.vo.targetNum);
      }
      var _loc8_:String = "进度：" + _loc1_ + "/" + _loc3_;
      if(_loc5_.status == 3)
      {
         this.removeMcBtnEvent(btnGet);
         btnGet.gotoStop(4);
         _loc8_ = "完成";
      }
      var _loc7_:uint = _loc1_ < _loc3_ ? 6233605 : 30464;
      txtProgress.htmlText = TipsManager.selectColor(_loc8_,ColorConst.string(_loc7_));
      if(_loc4_)
      {
         this.btn_go.visible = false;
      }
      else
      {
         this.btn_go.visible = _loc1_ < _loc3_;
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(param1.currentTarget.mcname == "btnGet")
      {
         this.newDispatchEvent("event-click",{"qId":vo.id});
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      Unify.openModule(vo.openModule,vo.openModuleParam,true);
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn_go");
      super.dispose();
   }
}
