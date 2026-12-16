package modules.jobRank.view
{
   import com.ywxgame.models.manager.RedPointManager;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   
   public class JobNewRewardView extends BasicView
   {
      
      private var viewAll:RewardShowAll;
      
      private var viewMy:RewardShowMy;
      
      public function JobNewRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         viewAll = new RewardShowAll(this.moduleName,"rewardAllPanel");
         viewMy = new RewardShowMy(this.moduleName,"rewardMyPanel");
         viewAll.newAddEventListener("event-click",onClick);
         viewMy.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         viewAll.removeFromParent();
         viewMy.removeFromParent();
         if(RedPointManager.jobRank)
         {
            this.addChild(viewMy);
            viewMy.setData(param1);
         }
         else
         {
            this.addChild(viewAll);
            viewAll.setData(param1);
         }
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.WhiteDragonRewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.basic.BasicViewNumPage;
import modules.utils.Unify;

class BasicReward extends BasicViewNumPage
{
   
   protected var txtTip:TextField;
   
   protected var vos:Array;
   
   public function BasicReward(param1:String, param2:String)
   {
      super();
      this.moduleName = param1;
      vos = Unify.vos("WhiteDragonReward");
      Unify.arraySortByParam(vos,"id");
      this.createMainPanel(param2);
      this.createOther();
   }
   
   protected function createMainPanel(param1:*) : void
   {
      mainPanel = this.addMovieClip(param1);
      this.addBtnEventByName("btn_close");
      this.addBtnEventByName("btn_getReward");
   }
   
   protected function createOther() : void
   {
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",param1.currentTarget.name);
   }
   
   public function setData(param1:Object) : void
   {
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn_close");
      this.removeBtnEventByName("btn_getReward");
      super.dispose();
   }
}

class RewardShowAll extends BasicReward
{
   
   protected var items:Array = [];
   
   public function RewardShowAll(param1:String, param2:String)
   {
      super(param1,param2);
   }
   
   override protected function createOther() : void
   {
      var _loc2_:int = 0;
      var _loc1_:NewItem = null;
      this.createTitleText(400,487,332,"",1172);
      this.onePageNum = 4;
      _loc2_ = 0;
      while(_loc2_ < this.onePageNum)
      {
         _loc1_ = new NewItem(this.moduleName);
         this.addChild(_loc1_);
         items.push(_loc1_);
         _loc2_++;
      }
      Unify.displayRank(items,1,8,8,208,142);
      total = vos.length;
      createNumPageBar(total,326,484);
   }
   
   override protected function updateViewer(param1:int) : void
   {
      var _loc4_:int = 0;
      var _loc3_:int = 0;
      var _loc2_:NewItem = null;
      Unify.hide(items);
      _loc4_ = 0;
      while(_loc4_ < onePageNum)
      {
         _loc3_ = int(getArrayIndex(_loc4_));
         if(_loc3_ < total)
         {
            _loc2_ = items[_loc4_];
            _loc2_.visible = true;
            _loc2_.setData(vos[_loc3_]);
         }
         _loc4_++;
      }
   }
}

class NewItem extends BasicView
{
   
   protected var rankIcon:MovieClip;
   
   protected var txtRank:TextField;
   
   public function NewItem(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = this.addMovieClip("rewardAllItem");
      rankIcon = this.getMc("rankIcon");
      txtRank = this.createTextField(111,22,44,30,"center",22);
      propMessage = this.createPropBodyMessage(289,7,3,3,15);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc4_:int = 0;
      var _loc5_:WhiteDragonRewardVo = param1 as WhiteDragonRewardVo;
      rankIcon.gotoAndStop(4);
      txtRank.text = "";
      if(_loc5_.id <= 3)
      {
         rankIcon.gotoAndStop(_loc5_.id);
      }
      else
      {
         txtRank.text = _loc5_.rank;
      }
      this.removePropBodyAll(propMessage);
      var _loc3_:Array = _loc5_.subType.split(",");
      var _loc2_:Array = _loc5_.count.split(",");
      _loc4_ = 0;
      while(_loc4_ < _loc3_.length)
      {
         propMessage.propBodys[_loc4_].addPropByItemVo(new ItemVo(_loc3_[_loc4_],_loc2_[_loc4_]));
         _loc4_++;
      }
      this.addPropBodyEvent(propMessage);
   }
}

class RewardShowMy extends BasicReward
{
   
   public function RewardShowMy(param1:String, param2:String)
   {
      super(param1,param2);
   }
   
   override protected function createOther() : void
   {
      txtTip = this.createTextField(256,165,444,25,"center",18);
      propMessage = this.createPropBodyMessage(359,259,3,3,35);
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc7_:WhiteDragonRewardVo = null;
      var _loc6_:int = 0;
      var _loc2_:Array = null;
      var _loc3_:int = param1.p1.rank + 1;
      txtTip.text = Unify.tip(1173,_loc3_);
      _loc6_ = 0;
      while(_loc6_ < vos.length)
      {
         _loc2_ = vos[_loc6_].rank.split("-");
         if(_loc2_.length == 1)
         {
            if(_loc3_ == _loc2_[0])
            {
               _loc7_ = vos[_loc6_];
            }
         }
         else if(_loc3_ >= _loc2_[0] && _loc3_ <= _loc2_[1])
         {
            _loc7_ = vos[_loc6_];
         }
         _loc6_++;
      }
      this.removePropBodyAll(propMessage);
      var _loc5_:Array = _loc7_.subType.split(",");
      var _loc4_:Array = _loc7_.count.split(",");
      _loc6_ = 0;
      while(_loc6_ < _loc5_.length)
      {
         propMessage.propBodys[_loc6_].addPropByItemVo(new ItemVo(_loc5_[_loc6_],_loc4_[_loc6_]));
         _loc6_++;
      }
      this.addPropBodyEvent(propMessage);
   }
}
