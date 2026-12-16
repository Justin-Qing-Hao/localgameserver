package modules.freeMaze.view.game
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.FreeMazeCommon;
   import models.vo.module.ItemVoManager;
   import modules.freeMaze.utils.FMUnify;
   import modules.freeMaze.view.edit.BasicEdit;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McRadioGroup;
   
   public class Recommend extends BasicEdit
   {
      
      protected var btnSure:SimpleButton;
      
      protected var btnClose:SimpleButton;
      
      protected var txtTips:TextField;
      
      protected var datas:Object = {};
      
      protected var mcRadioGroup:McRadioGroup;
      
      protected var param:Object;
      
      protected var money:int;
      
      public function Recommend()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClip("recommendPanel");
         createTxt();
      }
      
      override protected function render() : void
      {
         createBtn();
         createRadioGroup();
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Number = NaN;
         if(Unify.objLength(datas) > 0)
         {
            _loc2_ = int(datas[param.i].day);
            _loc1_ = _loc2_ * 24 * 3600 * 1000;
            txtTips.text = FMUnify.getRecommendTime(2,_loc1_);
         }
      }
      
      private function createRadioGroup() : void
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:MovieClip = null;
         var _loc2_:String = null;
         var _loc8_:Array = Unify.getItemIdByString(FreeMazeCommon.ticketRecommend);
         var _loc1_:int = _loc8_.length / 3;
         _loc7_ = 0;
         while(_loc7_ < _loc1_)
         {
            _loc5_ = _loc7_ * 3;
            _loc6_ = _loc5_ + 1;
            datas[_loc7_] = {
               "day":_loc8_[_loc5_],
               "vo":ItemVoManager.getIns().getConfigVoById(_loc8_[_loc6_],"ConsumeConfig")
            };
            _loc7_++;
         }
         mcRadioGroup = new McRadioGroup();
         _loc7_ = 0;
         while(_loc7_ < _loc1_)
         {
            _loc4_ = datas[_loc7_];
            _loc3_ = MaterialManager.getIns().getMovieClip("check_box");
            _loc2_ = _loc4_.day + "天" + "（花费" + _loc4_.vo.consume_count + "点券）";
            mcRadioGroup.addMcCheckBox(getMcCheckBox(_loc3_,_loc2_));
            _loc7_++;
         }
         mcRadioGroup.gad = 10;
         mcRadioGroup.newAddEventListener("change",onChange);
         mcRadioGroup.x = 365;
         mcRadioGroup.y = 218;
         mcRadioGroup.barIndex = 0;
         this.addChild(mcRadioGroup);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data);
         param = {"i":_loc2_};
         var _loc3_:Object = datas[_loc2_];
         money = _loc3_.vo.consume_count;
         this.update();
      }
      
      protected function createBtn() : void
      {
         btnSure = mainPanel["btnSure"];
         btnClose = mainPanel["btnClose"];
         btnSure.addEventListener("click",onClick);
         btnClose.addEventListener("click",onClick);
      }
      
      protected function createTxt() : void
      {
         txtTips = this.createTextField(357,391,221,25,"center",18,0);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         if(e.currentTarget == btnSure)
         {
            againSure(0,"确定花费" + money + "点券上推荐吗？").backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  sendMessage();
               };
            })();
         }
         else
         {
            this.removeFromParent();
         }
      }
      
      protected function sendMessage() : void
      {
         this.removeFromParent();
         this.newDispatchEvent("event-click",param);
      }
      
      override public function dispose() : void
      {
         if(btnSure)
         {
            btnSure.removeEventListener("click",onClick);
            btnSure = null;
         }
         if(btnClose)
         {
            btnClose.removeEventListener("click",onClick);
            btnClose = null;
         }
         if(txtTips)
         {
            txtTips = null;
         }
         if(mcRadioGroup)
         {
            mcRadioGroup.removeFromParent(true);
            mcRadioGroup = null;
         }
         super.dispose();
      }
   }
}

