package modules.growthChallenge.view.child
{
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class HW2View extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var vos:Array = [];
      
      private var tasks:Array = [];
      
      public function HW2View()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:TaskDataVo = null;
         mainPanel = addMovieClipAt("hw2Panel");
         super.render();
         vos = Unify.vos("GrowthChallengeTask");
         _loc3_ = 0;
         while(_loc3_ < vos.length)
         {
            _loc2_ = vos[_loc3_];
            if(_loc2_.tabLabel == 1)
            {
               _loc1_ = TaskManager.getIns().getGrowthCollectTask(_loc2_.id);
               if(_loc1_)
               {
                  tasks.push(_loc1_);
                  _loc1_.config = _loc2_;
               }
            }
            _loc3_++;
         }
         Unify.arraySortByParam(tasks,"order");
         this.createItem();
         createNumPageBar(tasks.length,550,535);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 5;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,8,8,256,134);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         this.updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc2_:Item = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = _loc4_ + param1 * onePageNum;
            _loc2_ = items[_loc4_];
            _loc2_.visible = false;
            if(_loc3_ < tasks.length)
            {
               _loc2_.visible = true;
               _loc2_.setData(tasks[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.vo.TaskDataVo;
import flash.display.Bitmap;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.GrowthChallengeTaskVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TextManager;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   private var vo:GrowthChallengeTaskVo;
   
   private var taskDataVo:TaskDataVo;
   
   private var iconLoad:IconLoad;
   
   private var btnGet:SimpleButton;
   
   private var btnGo:SimpleButton;
   
   private var txt:TextField;
   
   private var icon:Bitmap;
   
   public var static:int;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("hw2Item");
      btnGet = mainPanel["btn_get"];
      btnGo = mainPanel["btn_go"];
      btnGet.y = mainPanel["btn_go"].y;
      btnGet.addEventListener("click",onClick);
      btnGo.addEventListener("click",onClick);
      icon = getBitmap("getIcon");
      this.addChild(icon);
      icon.x = btnGet.x + 11;
      icon.y = btnGet.y;
      icon.visible = false;
      iconLoad = new IconLoad();
      iconLoad.x = 9;
      iconLoad.y = 7;
      mainPanel.addChild(iconLoad);
      txt = TextManager.createTextMultiline(89,10,260,60,16);
      mainPanel.addChild(txt);
      propMessage = this.createPropBodyMessage(392,4,1);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:SimpleButton = null;
      var _loc3_:Object = null;
      if(vo)
      {
         _loc2_ = param1.currentTarget as SimpleButton;
         _loc3_ = {};
         if(_loc2_ == btnGet)
         {
            _loc3_["id"] = vo.id;
         }
         else
         {
            _loc3_["open"] = vo.openModule;
            _loc3_["param"] = Unify.getJsonByString(vo.openModuleParam);
         }
         this.newDispatchEvent("event-click",_loc3_);
      }
   }
   
   public function setData(param1:Object) : void
   {
      taskDataVo = param1 as TaskDataVo;
      vo = taskDataVo.config as GrowthChallengeTaskVo;
      var _loc2_:String = iconLoad.getIconUrl("holidayWelfare/" + vo.iconId);
      iconLoad.load(_loc2_);
      update();
   }
   
   public function update() : void
   {
      var _loc6_:Object = null;
      var _loc12_:Boolean = taskDataVo == null || taskDataVo.status == 3;
      var _loc1_:int = int(taskDataVo == null ? 0 : taskDataVo.progress[vo.targetId.split(";")[0]]);
      var _loc9_:int = int(vo.targetNum.split(";")[0]);
      var _loc7_:RewardVo = Unify.vo(vo.rewardId,"Reward") as RewardVo;
      var _loc3_:String = vo.describe;
      var _loc2_:String = _loc12_ ? "完成" : "进度：" + _loc1_ + "/" + _loc9_ + " \t积分+" + _loc7_.counts[0].split(",")[0];
      var _loc14_:String = Unify.getColor16ByNumber(6233605,"#");
      var _loc13_:String = Unify.getColor16ByNumber(6233605,"#");
      if(_loc12_ || _loc1_ >= _loc9_)
      {
         _loc13_ = Unify.getColor16ByNumber(30464,"#");
      }
      var _loc5_:Array = [_loc14_,_loc13_];
      var _loc11_:String = TipsManager.selectColors([_loc3_,_loc2_],_loc5_,true);
      txt.htmlText = TipsManager.line(_loc11_,12);
      var _loc8_:* = _loc7_.subTypes[1];
      var _loc4_:* = _loc7_.counts[1];
      if(_loc7_.subTypes[0].split(",")[1] == "haloMoney")
      {
         _loc6_ = Unify.vo(63,"ObjectType");
         _loc8_ = _loc6_.propId;
         _loc4_ = _loc7_.counts[0].split(",")[1];
      }
      this.removePropBodyAll(propMessage);
      var _loc10_:PropBody = propMessage.propBodys[0];
      _loc10_.addPropByItemVo(new ItemVo(_loc8_,_loc4_));
      this.addPropBodyEvent(propMessage);
      btnGet.visible = false;
      btnGo.visible = false;
      icon.visible = false;
      if(_loc12_)
      {
         icon.visible = true;
         static = 3;
      }
      else if(taskDataVo.status == 2)
      {
         btnGet.visible = true;
         buttonIsGray(btnGet,false);
         static = 2;
      }
      else
      {
         btnGo.visible = vo.openModule == "-1" ? false : true;
         btnGet.visible = !btnGo.visible;
         static = 1;
      }
   }
   
   override public function dispose() : void
   {
      if(btnGet)
      {
         btnGet.removeEventListener("click",onClick);
         btnGo.removeEventListener("click",onClick);
         btnGet = null;
         btnGo = null;
      }
   }
}
