package modules.fuLuShou
{
   import localfix.LocalDailyUI;
   import models.configs.CommonConfig;
   import modules.BasicModule;
   import modules.fuLuShou.utils.FuLuShouConst;
   import org.moon.event.MoonEvent;
   
   public class FuLuShouModule extends BasicModule
   {
      
      private var items:Array = [];
      
      public function FuLuShouModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         FuLuShouConst.OPEN_NUM = CommonConfig.fulushou.split(";").length;
         FuLuShouConst.IDS = CommonConfig.fulushou.split(";");
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc1_ = new Item(mainPanel["item" + _loc2_]);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.setData({"index":_loc2_});
            items.push(_loc1_);
            _loc2_++;
         }
         LocalDailyUI.decorateNative(this,"fuLuShou");
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < 3)
            {
               _loc1_ = items[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onClick);
               _loc1_.dispose();
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import com.wdcgame.engine.model.LevelConfigVO;
import com.wdcgame.engine.model.LevelRecordVO;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import localfix.LocalDailyUI;
import models.managers.VipModelManager;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.fuLuShou.utils.FuLuShouConst;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   private var index:int;
   
   private var recordVo:LevelRecordVO;
   
   private var configVo:LevelConfigVO;
   
   private var vo:LevelConfigVO;
   
   private var txt:TextField;
   
   private var remain:int = 0;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      mainPanel.btnHelp.addEventListener("click",onClick);
      mainPanel.btnFight.addEventListener("click",onClick);
      mainPanel.btnRefight.addEventListener("click",onClick);
      mainPanel.btnSweep.addEventListener("click",onClick);
      mainPanel.btnSweep.addEventListener("mouseOver",onTip);
      mainPanel.btnRefight.y = mainPanel.btnFight.y;
      txt = createTextField(4,328,206,25,"center",18);
      mainPanel.addChild(txt);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:int = 0;
      index = param1.index;
      this.mainPanel.icon.gotoAndStop(index);
      if(index > FuLuShouConst.OPEN_NUM)
      {
         mainPanel.btnHelp.visible = mainPanel.btnRefight.visible = mainPanel.btnFight.visible = false;
         txt.text = "";
      }
      else
      {
         _loc2_ = int(FuLuShouConst.IDS[index - 1]);
         recordVo = ItemVoManager.getIns().getLevelRecordById(_loc2_);
         configVo = ItemVoManager.getIns().getLevelConfigVo(_loc2_);
         update();
      }
      this.hideShows(["btnSweep"],VipModelManager.getIns().vipVo.flsSweep > 0);
   }
   
   public function update() : void
   {
      var serverRemain:int = 0;
      if(!configVo || !recordVo)
      {
         return;
      }
      serverRemain = LocalDailyUI.nativeRemain(configVo.id);
      remain = serverRemain >= 0 ? serverRemain : VipModelManager.getIns().getCountByLevel(configVo.vipCountMax) + recordVo.dailyCountMax - recordVo.dailyCount;
      txt.text = "今日剩余挑战次数：" + remain;
      this.shows(["btnFight","btnRefight"]);
      if(remain > 0)
      {
         mainPanel.btnRefight.visible = false;
      }
      else
      {
         mainPanel.btnFight.visible = false;
         txt.text = "可花费" + configVo.consume_count + "点券再次挑战";
      }
   }
   
   private function onTip(param1:MouseEvent) : void
   {
      TipsManager.getIns().showSimpleById(1179,mainPanel.btnSweep);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var button:String = param1.currentTarget.name;
      if(button == "btnSweep" && remain <= 0)
      {
         this.againSure(0,"是否花费" + configVo.consume_count + "点券再次扫荡？").backFunction = function():void
         {
            newDispatchEvent("event-click",index,"btnSweep");
         };
      }
      else
      {
         newDispatchEvent("event-click",index,button);
      }
   }
   
   override public function dispose() : void
   {
      mainPanel.btnHelp.removeEventListener("click",onClick);
      mainPanel.btnFight.removeEventListener("click",onClick);
      mainPanel.btnRefight.removeEventListener("click",onClick);
      mainPanel.btnSweep.removeEventListener("click",onClick);
      mainPanel.btnSweep.removeEventListener("mouseOver",onTip);
   }
}
