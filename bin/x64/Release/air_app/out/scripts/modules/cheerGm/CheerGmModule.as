package modules.cheerGm
{
   import com.ywxgame.models.manager.CheerGmManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McProgressRectBar;
   import org.moon.sun.McTabBar;
   
   public class CheerGmModule extends BasicModule
   {
      
      private var progressPerson:McProgressRectBar;
      
      private var currLikings:Array;
      
      private var tabbar:McTabBar;
      
      private var role:MovieClip;
      
      private var txtWorld:TextField;
      
      private var txtPerson:TextField;
      
      private var txtMin:TextField;
      
      private var txtMax:TextField;
      
      private var btnReward1:McButton;
      
      private var btnReward2:McButton;
      
      private var btnRewards:Array = [];
      
      private var boxs:Array = [];
      
      private var txts:Array = [];
      
      private var box1:MovieClip;
      
      public function CheerGmModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         role = this.getMc("role");
         box1 = this.getMc("box1");
         boxs.push(box1,this.getMc("box2"));
         txts.push(this.createTextField(335,526,102,23,"left",15,0),this.createTextField(705,526,102,23,"left",15,0));
         progressPerson = this.getMcProgressRect(this.getMc("progressPerson"));
         progressPerson.value = 0;
         this.createPropBody();
         txtWorld = this.createTextField(650,172,59,20,"center",16,0);
         txtPerson = this.createTextField(448,409,40,27,"center",20,16776960);
         txtMin = this.createTextField(572,439,22,22,"center",16,0);
         txtMax = this.createTextField(712,439,22,22,"center",16,0);
         var _loc1_:Array = ["btn1","btn2","btn3","btn4"];
         tabbar = this.getMcTabBar(_loc1_);
         tabbar.tabbarIndex = Math.floor(Math.random() * _loc1_.length);
         help = new BasicHelp(this.mainPanel);
         help.setHelpTipId(581);
         btnReward1 = this.createMcButton("btnReward1");
         btnReward2 = this.createMcButton("btnReward2");
         btnRewards.push(btnReward1,btnReward2);
         this.createTitleText(351,555,225,"",582,"center",16);
      }
      
      private function createPropBody() : void
      {
         this.propMessage = this.createPropBodyMessage(0,0,4);
         var _loc2_:Array = [2,2,12,0,197,487];
         var _loc1_:Array = [2,2,12,0,568,487];
         LayoutManager.displayRankPart(propMessage.array,_loc2_,_loc1_);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc3_:Object = {
            "npcIndex":tabbar.tabbarIndex,
            "i":0
         };
         if(param1.currentTarget == btnReward2)
         {
            _loc3_.i = 1;
         }
         var _loc4_:int = int(currLikings[_loc3_.i]);
         var _loc2_:int = CheerGmManager.getIns().currPersonValue;
         if(_loc2_ >= _loc4_)
         {
            btnReward1.isButtonModel = false;
            btnReward2.isButtonModel = false;
            this.newDispatchEvent("event-click",_loc3_);
         }
         else
         {
            alert(0,"好感度不足");
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         CheerGmManager.getIns().currNpc = tabbar.tabbarIndex;
         this.role.gotoAndStop(tabbar.tabbarIndex + 1);
         currLikings = CheerGmManager.getIns().currLikings;
         txtMin.text = currLikings[0];
         txtMax.text = currLikings[1];
         this.update();
      }
      
      public function update() : void
      {
         var _loc8_:int = 0;
         var _loc9_:Boolean = false;
         var _loc10_:McButton = null;
         var _loc14_:MovieClip = null;
         var _loc13_:int = 0;
         var _loc7_:TextField = null;
         var _loc11_:String = null;
         var _loc15_:String = null;
         var _loc2_:RewardVo = null;
         var _loc5_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc12_:int = CheerGmManager.getIns().currPersonValue;
         progressPerson.value = CheerGmManager.getIns().currPerson;
         txtWorld.text = "" + CheerGmManager.getIns().currWorldValue;
         txtPerson.text = "" + _loc12_;
         _loc8_ = 0;
         while(_loc8_ < btnRewards.length)
         {
            _loc9_ = CheerGmManager.getIns().hasCurrReward(_loc8_);
            _loc10_ = btnRewards[_loc8_];
            _loc10_.isButtonModel = !_loc9_;
            _loc10_.buttonmc.gotoAndStop(_loc9_ ? 4 : 1);
            _loc14_ = this.boxs[_loc8_];
            _loc14_.gotoAndStop(_loc9_ ? 2 : 1);
            _loc13_ = int(currLikings[_loc8_]);
            _loc7_ = this.txts[_loc8_];
            _loc11_ = _loc12_ >= _loc13_ ? "#008800" : "#FF0000";
            _loc15_ = _loc12_ >= _loc13_ ? "（已达到）" : "（未达到）";
            _loc7_.htmlText = "好感度达到" + _loc13_ + TipsManager.selectColor(_loc15_,_loc11_);
            _loc8_++;
         }
         var _loc1_:int = int(currLikings[0]);
         var _loc3_:int = int(currLikings[1]);
         box1.x = 509 + _loc1_ / _loc3_ * 220;
         txtMin.x = box1.x - txtMin.width / 2;
         this.removePropBodyAll(propMessage);
         var _loc16_:Array = CheerGmManager.getIns().getCurrRewardVos();
         var _loc6_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < _loc16_.length)
         {
            _loc2_ = Unify.vo(_loc16_[_loc8_],"Reward") as RewardVo;
            _loc5_ = 0;
            while(_loc5_ < _loc2_.itemIds.length)
            {
               _loc4_ = new ItemVo(_loc2_.itemIds[_loc5_],_loc2_.itemNums[_loc5_]);
               propMessage.propBodys[_loc6_++].addPropByItemVo(_loc4_);
               _loc5_++;
            }
            _loc8_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

