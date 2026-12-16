package modules.whiteDragonTask.view
{
   import com.ywxgame.models.manager.TaskManager;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class WDTTaskView extends BasicView
   {
      
      private var items:Array = [];
      
      private var total:int = 8;
      
      public function WDTTaskView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("taskPanel");
         super.render();
         _loc2_ = 0;
         while(_loc2_ < total)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            this.addItem(_loc1_);
            _loc2_++;
         }
         this.update();
         Unify.displayRank(items,2,26,7,71,127);
         this.createTitleText(213,544,240,"",1114,"center",17,16770506,true,5386007);
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:Object = null;
         var _loc3_:Array = TaskManager.getIns().getWhiteDragonTaskByTabLabel(0);
         _loc4_ = 0;
         while(_loc4_ < total)
         {
            _loc2_ = items[_loc4_];
            _loc1_ = _loc3_[_loc4_];
            if(_loc1_)
            {
               _loc2_.setData(_loc1_);
            }
            _loc4_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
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
import models.managers.DateModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import models.vo.module.WhiteDragonTaskVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   private var tvo:TaskDataVo;
   
   private var vo:WhiteDragonTaskVo;
   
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
      mainPanel = addMovieClip("taskItem");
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
      iconLoad.y = 20;
      mainPanel.addChild(iconLoad);
      txt = TextManager.createTextMultiline(89,20,260,70,18);
      mainPanel.addChild(txt);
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
      tvo = param1 as TaskDataVo;
      vo = tvo.config as WhiteDragonTaskVo;
      var _loc2_:String = iconLoad.getIconUrl("whiteDragonTask/" + vo.iconId);
      iconLoad.load(_loc2_);
      update();
   }
   
   public function update() : void
   {
      var _loc8_:Number = NaN;
      var _loc5_:TaskDataVo = tvo;
      var _loc11_:Boolean = _loc5_ == null || _loc5_.status == 3;
      var _loc1_:int = int(_loc5_ == null ? 0 : _loc5_.progress[vo.targetId.split(";")[0]]);
      var _loc7_:int = int(vo.targetNum.split(";")[0]);
      if(vo.taskType == 27)
      {
         _loc8_ = DateModelManager.getIns().onlineTime;
         _loc1_ += _loc8_ / 1000;
         _loc1_ = Math.floor(_loc1_ / 60);
         _loc7_ = Math.floor(_loc7_ / 60);
      }
      var _loc6_:RewardVo = Unify.vo(vo.rewardId,"Reward") as RewardVo;
      var _loc10_:String = ItemVoManager.getIns().getPropName(_loc6_.itemIds[0]);
      var _loc3_:String = TextManager.size(vo.describe,20);
      var _loc2_:String = _loc11_ ? "完成" : "进度：" + _loc1_ + "/" + _loc7_ + "   " + _loc10_ + "+" + _loc6_.count;
      var _loc13_:String = Unify.getColor16ByNumber(6233605,"#");
      var _loc12_:String = Unify.getColor16ByNumber(6233605,"#");
      if(_loc11_ || _loc1_ >= _loc7_)
      {
         _loc12_ = Unify.getColor16ByNumber(30464,"#");
      }
      var _loc4_:Array = [_loc13_,_loc12_];
      var _loc9_:String = TipsManager.selectColors([_loc3_,_loc2_],_loc4_,true);
      txt.htmlText = TipsManager.line(_loc9_,12);
      btnGet.visible = false;
      btnGo.visible = false;
      icon.visible = false;
      if(_loc11_)
      {
         icon.visible = true;
         static = 3;
      }
      else if(_loc5_.status == 2)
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
