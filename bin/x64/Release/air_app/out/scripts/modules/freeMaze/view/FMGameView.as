package modules.freeMaze.view
{
   import models.vo.module.FreeMazeCommon;
   import modules.freeMaze.model.BuffDataManager;
   import modules.freeMaze.model.FMDataVo;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.utils.FMUnify;
   import modules.freeMaze.view.edit.BasicEdit;
   import modules.freeMaze.view.game.EditAndPaly;
   import modules.freeMaze.view.game.Preload;
   import modules.freeMaze.view.map.MapEditTool;
   import org.moon.event.MoonEvent;
   
   public class FMGameView extends BasicEdit
   {
      
      private var editAndPlay:EditAndPaly;
      
      private var mapEditTool:MapEditTool;
      
      private var preload:Preload;
      
      private var gamePass:GamePass;
      
      private var gameOver:GameOver;
      
      private var dataVo:FMDataVo;
      
      protected var fightNum:int = 0;
      
      public function FMGameView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mapEditTool = new MapEditTool();
         editAndPlay = new EditAndPaly();
         editAndPlay.newAddEventListener("game pass",addGamePass);
         editAndPlay.newAddEventListener("game over",addGameOver);
         gamePass = new GamePass(this.moduleName);
         gameOver = new GameOver(this.moduleName);
         gamePass.newAddEventListener("event-click",onGamePassOver);
         gameOver.newAddEventListener("event-click",onGamePassOver);
         preload = new Preload();
         preload.newAddEventListener("complete",onGameStart);
         gameOver.name = editAndPlay.name;
      }
      
      public function setData(param1:Object) : void
      {
         dataVo = param1 as FMDataVo;
         this.addChild(preload);
         preload.setData(dataVo.data);
         BuffDataManager.getIns().setInOut(dataVo);
      }
      
      protected function onGameStart(param1:MoonEvent) : void
      {
         fightNum = 0;
         FMConst.isGameTime = true;
         FMConst.mazeName = dataVo.name;
         FMConst.currState = 3;
         mapEditTool.setData(dataVo.data);
         this.addChild(editAndPlay);
         this.restart();
      }
      
      public function setReward(param1:Object) : void
      {
         gamePass.setReward(param1);
      }
      
      private function addGamePass(param1:MoonEvent) : void
      {
         FMUnify.gameOverData["fightNum"] = fightNum;
         gamePass.setData(param1.data);
         this.addChild(gamePass);
      }
      
      private function addGameOver(param1:MoonEvent) : void
      {
         gameOver.setData(param1.data);
         this.addChild(gameOver);
      }
      
      private function onGamePassOver(param1:MoonEvent) : void
      {
         gameOver.removeFromParent();
         if(param1.dataType == "RETURN_RANK")
         {
            gamePass.removeFromParent();
         }
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      public function restart() : void
      {
         var _loc2_:int = dataVo.pos;
         var _loc1_:int = int(FreeMazeCommon.countDown.split(";")[_loc2_]);
         gamePass.setCountDown(_loc1_);
         editAndPlay.setCountDown(_loc1_);
         editAndPlay.playGame();
         fightNum = fightNum + 1;
      }
      
      public function get restartParam() : Object
      {
         return {"uid":dataVo.uid};
      }
      
      override public function dispose() : void
      {
         if(editAndPlay)
         {
            editAndPlay.removeFromParent(true);
            editAndPlay = null;
            mapEditTool.removeFromParent(true);
            mapEditTool = null;
            gamePass.removeFromParent(true);
            gamePass = null;
            gameOver.removeFromParent(true);
            gameOver = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.EveryDaySetting;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.KeyboardEvent;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.GameData;
import models.vo.module.FreeMazeCommon;
import modules.basic.BasicView;
import modules.freeMaze.model.FMDataVo;
import modules.freeMaze.utils.FMUnify;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McTabBar2;
import org.moon.sun.McTabButton;

class GameOver extends BasicView
{
   
   private var txtTips:TextField;
   
   protected var data:Object;
   
   public function GameOver(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   protected function initView() : void
   {
      this.mainPanel = this.addMovieClip("gameOver");
      txtTips = this.createTextField(299,301,347,32,"center",24,16777215);
      data = {
         "type":"game over",
         "win":false
      };
   }
   
   protected function onKeyDown(param1:KeyboardEvent) : void
   {
      this.restart();
   }
   
   protected function restart() : void
   {
      this.newDispatchEvent("event-click",data,"RESTART_MAZE");
      GameData.stage.removeEventListener("keyDown",onKeyDown);
   }
   
   override protected function initialization() : void
   {
      this.initView();
      this.addBtnEventByName("btn_sumbit");
      this.addBtnEventByName("btn_return");
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      GameData.stage.removeEventListener("keyDown",onKeyDown);
      if(param1.currentTarget.name == "btn_sumbit")
      {
         this.restart();
      }
      else
      {
         this.newDispatchEvent("event-click",data,"RETURN_RANK");
      }
   }
   
   public function setData(param1:Object) : void
   {
      txtTips.text = String(param1);
      txtTips.appendText("（按任意键可再次挑战）");
      GameData.stage.addEventListener("keyDown",onKeyDown);
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn_sumbit");
      this.removeBtnEventByName("btn_return");
      super.dispose();
      txtTips = null;
   }
}

class GamePass extends GameOver
{
   
   private var tabbar:McTabBar2;
   
   private var criticism:Object = {};
   
   private var txtMoneyMy:TextField;
   
   private var txtMoneyRemain:TextField;
   
   private var txtTitle:TextField;
   
   private var txtCriticism:TextField;
   
   private var btn_sumbit:SimpleButton;
   
   private var btn_return:SimpleButton;
   
   private var countDown:int;
   
   public function GamePass(param1:String)
   {
      super(param1);
   }
   
   override protected function initView() : void
   {
      this.mainPanel = this.addMovieClip("gamePass");
      this.txtCriticism = TextManager.createTextMultiline(260,265,411,150,18,16777215);
      this.txtMoneyMy = this.createTitleText(381,409,170,"",0,"center",18,16777215);
      this.txtMoneyRemain = this.createTitleText(205,437,522,"",0,"center",18,16777215);
      this.txtTitle = this.createTitleText(285,233,370,"",0,"center",24,16776960);
      this.addChild(this.txtCriticism);
      this.btn_sumbit = this.getBtn("btn_sumbit");
      this.btn_return = this.getBtn("btn_return");
      this.btn_return.y = this.btn_sumbit.y;
      this.tabbar = this.getMcTabBar2(FreeMazeCommon.criticism.split(";"));
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      data = {
         "type":"game pass",
         "win":true
      };
      if(param1.currentTarget.name == "btn_sumbit")
      {
         data["criticism"] = criticism;
         this.newDispatchEvent("event-click",data,"SUMBIT_CRITICISM");
      }
      else
      {
         this.newDispatchEvent("event-click",data,"RETURN_RANK");
      }
   }
   
   protected function getMcTabBar2(param1:Array, param2:MovieClip = null) : McTabBar2
   {
      var _loc8_:int = 0;
      var _loc5_:MovieClip = null;
      var _loc4_:McTabButton = null;
      var _loc7_:TextField = null;
      var _loc6_:McTabBar2 = new McTabBar2();
      var _loc3_:Array = [];
      _loc8_ = 0;
      while(_loc8_ < param1.length)
      {
         _loc5_ = this.addMovieClip("gamePassItem");
         _loc4_ = new McTabButton();
         _loc7_ = this.createTitleText(0,0,270,param1[_loc8_],0,"left",20,16777113);
         _loc3_.push(_loc5_);
         _loc5_.addChild(_loc7_);
         _loc4_.buttonmc = _loc5_;
         _loc6_.addMcItem(_loc4_);
         _loc8_++;
      }
      Unify.displayRank(_loc3_,1,0,5,362,295);
      _loc6_.newAddEventListener("change",onTabbarChange);
      return _loc6_;
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      var _loc2_:int = 0;
      _loc2_ = 0;
      while(_loc2_ < tabbar.basicButtons.length)
      {
         criticism[_loc2_] = McTabButton(tabbar.basicButtons[_loc2_]).currentPage;
         _loc2_++;
      }
   }
   
   override public function setData(param1:Object) : void
   {
      if(tabbar)
      {
         tabbar.reset();
         Unify.show(tabbar.buttonmcs);
         this.txtTitle.text = Unify.tip(574);
         this.txtCriticism.text = Unify.tip(573);
         this.txtMoneyMy.text = this.txtMoneyRemain.text = "";
         this.btn_sumbit.visible = true;
         this.btn_return.visible = false;
      }
   }
   
   public function setCountDown(param1:int) : void
   {
      countDown = param1;
   }
   
   public function setReward(param1:Object) : void
   {
      var _loc7_:int = 0;
      var _loc3_:Array = null;
      var _loc12_:Object = null;
      var _loc10_:String = null;
      var _loc5_:FMDataVo = new FMDataVo();
      _loc5_.buildFromObject(param1.data);
      this.btn_sumbit.visible = false;
      this.btn_return.visible = true;
      Unify.hide(tabbar.buttonmcs);
      var _loc6_:String = int((1 - _loc5_.outCnt / _loc5_.inCnt) * 100) + "%";
      this.txtTitle.htmlText = Unify.tip(575,[_loc5_.username,_loc6_]);
      var _loc13_:Array = FreeMazeCommon.criticism.split(";");
      var _loc2_:String = "<br>";
      _loc7_ = 0;
      while(_loc7_ < _loc13_.length)
      {
         _loc2_ += _loc13_[_loc7_] + int(_loc5_.criticism[_loc7_] / _loc5_.outCnt * 100) + "% <br>";
         _loc7_++;
      }
      var _loc9_:int = int(FMUnify.gameOverData["time"]);
      _loc2_ += "通关时间：" + (int(countDown - _loc9_)) + "秒";
      this.txtCriticism.htmlText = TipsManager.align(_loc2_);
      var _loc8_:int = 0;
      var _loc11_:int = 0;
      var _loc4_:int = FreeMazeCommon.yuanbaoDayMax - EveryDaySetting.getIns().userMazeYuanbao;
      _loc4_ = _loc4_ > 0 ? _loc4_ : _loc4_;
      var _loc14_:int = FreeMazeCommon.freeMazeMoneyMax - EveryDaySetting.getIns().userMazeMoney;
      _loc14_ = _loc14_ > 0 ? _loc14_ : _loc14_;
      if(param1.hasOwnProperty("give"))
      {
         _loc3_ = param1.give;
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc12_ = _loc3_[_loc7_];
            if(_loc12_.type == "coin")
            {
               switch(_loc12_.subType)
               {
                  case "freeMazeMoney":
                     _loc11_ = int(_loc12_.count);
                     break;
                  case "yuanbao":
                     _loc8_ = int(_loc12_.count);
               }
            }
            _loc7_++;
         }
      }
      if(_loc8_ > 0 || _loc11_ > 0)
      {
         _loc10_ = _loc8_ > 0 ? _loc8_ + "元宝," : "";
         _loc10_ = _loc10_ + (_loc11_ > 0 ? " " + _loc11_ + "迷宫币" : "");
         this.txtMoneyMy.htmlText = Unify.tip(571,_loc10_);
      }
      _loc10_ = _loc4_ > 0 ? _loc4_ + "元宝," : "";
      _loc10_ = _loc10_ + (_loc14_ > 0 ? _loc14_ + "迷宫币" : "");
      this.txtMoneyRemain.htmlText = Unify.tip(572,_loc10_);
   }
}
