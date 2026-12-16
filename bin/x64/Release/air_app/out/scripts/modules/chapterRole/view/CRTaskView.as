package modules.chapterRole.view
{
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.text.TextField;
   import models.vo.module.ChapterRoleTaskVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class CRTaskView extends BasicView
   {
      
      private var items:Array = [];
      
      private var vos:Array;
      
      private var onePageNum:int = 4;
      
      private var openNum:int;
      
      private var containers:Array = [];
      
      private var mcNumberBar:McNumberBar;
      
      private var datas:Array = [];
      
      private var vosData:Object = {};
      
      private var currPage:int = 0;
      
      public function CRTaskView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var len:int;
         var i:int;
         var vo:ChapterRoleTaskVo;
         var labelType:int;
         var datas:Array;
         mainPanel = addMovieClipAt("taskPanel");
         super.render();
         vos = Unify.vos("ChapterRoleTask");
         len = int(vos.length);
         i = 0;
         while(i < len)
         {
            vo = vos[i];
            labelType = vo.labelType;
            if(!vosData[labelType])
            {
               vosData[labelType] = [];
            }
            vosData[labelType].push(vo);
            i = i + 1;
         }
         i = 1;
         while(i <= 3)
         {
            datas = vosData[i];
            datas.sort(function(param1:*, param2:*):int
            {
               var _loc6_:int = 0;
               var _loc4_:int = 0;
               var _loc5_:TaskDataVo = TaskManager.getIns().getChapterData(param1.id);
               var _loc3_:TaskDataVo = TaskManager.getIns().getChapterData(param2.id);
               if(_loc5_ && _loc3_)
               {
                  _loc6_ = _loc5_.status == 2 ? 0 : _loc5_.status;
                  _loc4_ = _loc3_.status == 2 ? 0 : _loc3_.status;
                  if(_loc6_ == _loc4_)
                  {
                     return param1.order - param2.order;
                  }
                  return _loc6_ - _loc4_;
               }
               return 0;
            });
            i = i + 1;
         }
         this.createItem();
         this.createMcNumberBar();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:int = Number(param1);
         datas = vosData[_loc2_];
         mcNumberBar.setTotalPageUpdate(datas.length,onePageNum);
         mcNumberBar.reset();
      }
      
      private function createMcNumberBar() : void
      {
         onePageNum = 4;
         var _loc1_:TextField = TextManager.createInputTextField(0,0,0,0);
         mcNumberBar = new McNumberBar();
         mcNumberBar.setTotalPageUpdate(4,onePageNum);
         mcNumberBar.addMcItem(createMcButton("btnPrev",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btnNext",mainPanel),"add");
         mcNumberBar.addTextItem(_loc1_);
         mcNumberBar.newAddEventListener("change",onChange);
         mcNumberBar.reset();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,2,7,5,53,333);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         currPage = int(param1.data) - 1;
         this.updateView();
      }
      
      public function updateView() : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         var _loc3_:Object = null;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = _loc4_ + currPage * onePageNum;
            _loc1_ = items[_loc4_];
            _loc1_.visible = false;
            if(_loc2_ < datas.length)
            {
               _loc1_.visible = true;
               _loc3_ = datas[_loc2_];
               _loc1_.setData(_loc3_);
            }
            _loc4_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         this.updateView();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.TaskManager;
import com.ywxgame.models.vo.TaskDataVo;
import flash.display.Bitmap;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.ChapterRoleTaskVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   private var vo:ChapterRoleTaskVo;
   
   private var iconLoad:IconLoad;
   
   private var btnGet:SimpleButton;
   
   private var txt:TextField;
   
   private var icon:Bitmap;
   
   public var static:int;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("taskItem");
      btnGet = mainPanel["btn_get"];
      btnGet.addEventListener("click",onClick);
      icon = getBitmap("getIcon");
      this.addChild(icon);
      icon.x = btnGet.x + 11;
      icon.y = btnGet.y;
      icon.visible = false;
      iconLoad = new IconLoad();
      mainPanel.container.addChild(iconLoad);
      txt = TextManager.createTextMultiline(77,28,118,21,14);
      mainPanel.addChild(txt);
      propMessage = this.createPropBodyMessage(200,11,2,2,2);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
      var _loc3_:Object = {};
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
   
   public function setData(param1:Object) : void
   {
      var _loc4_:int = 0;
      vo = param1 as ChapterRoleTaskVo;
      var _loc3_:String = iconLoad.getIconUrl(vo.iconId);
      iconLoad.load(_loc3_);
      var _loc2_:RewardVo = Unify.vo(vo.rewardId,"Reward");
      this.removePropBodyAll(propMessage);
      Unify.hide(propMessage.array);
      _loc4_ = 0;
      while(_loc4_ < _loc2_.itemIds.length)
      {
         propMessage.propBodys[_loc4_].visible = true;
         propMessage.propBodys[_loc4_].addPropByItemVo(new ItemVo(_loc2_.itemIds[_loc4_],_loc2_.itemNums[_loc4_]));
         _loc4_++;
      }
      this.addPropBodyEvent(propMessage);
      update();
   }
   
   public function update() : void
   {
      var _loc6_:Number = NaN;
      var _loc11_:TaskDataVo = TaskManager.getIns().getChapterData(vo.id);
      var _loc8_:Boolean = _loc11_ == null || _loc11_.status == 3;
      var _loc1_:int = int(_loc11_ == null ? 0 : _loc11_.progress[vo.targetId.split(";")[0]]);
      var _loc3_:int = int(vo.targetNum.split(";")[0]);
      if(vo.taskType == 27)
      {
         _loc6_ = DateModelManager.getIns().onlineTime;
         _loc1_ += _loc6_ / 1000;
         _loc1_ = Math.floor(_loc1_ / 60);
         _loc3_ = Math.floor(_loc3_ / 60);
      }
      var _loc12_:RewardVo = Unify.vo(vo.rewardId,"Reward") as RewardVo;
      var _loc4_:String = vo.describe;
      var _loc2_:String = "";
      var _loc10_:String = Unify.getColor16ByNumber(6233605,"#");
      var _loc9_:String = Unify.getColor16ByNumber(6233605,"#");
      if(_loc8_ || _loc1_ >= _loc3_)
      {
         _loc9_ = Unify.getColor16ByNumber(30464,"#");
      }
      var _loc7_:Array = [_loc10_,_loc9_];
      var _loc5_:String = TipsManager.selectColors([_loc4_,_loc2_],_loc7_,true);
      txt.htmlText = TipsManager.line(_loc5_,12);
      btnGet.visible = false;
      icon.visible = false;
      if(_loc8_)
      {
         icon.visible = true;
         static = 3;
      }
      else if(_loc11_.status == 2)
      {
         btnGet.visible = true;
         buttonIsGray(btnGet,false);
         static = 2;
      }
      else
      {
         buttonIsGray(btnGet,true);
         btnGet.visible = true;
         static = 1;
      }
   }
   
   override public function dispose() : void
   {
      if(btnGet)
      {
         btnGet.removeEventListener("click",onClick);
         btnGet = null;
      }
   }
}
