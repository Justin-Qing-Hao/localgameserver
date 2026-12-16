package modules.timeBoat.view
{
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TimeEnergyVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import modules.utils.prop.PropItem;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class TimeEnergyView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var datas:Array = [];
      
      private var txtExp:TextField;
      
      private var mcProgress:McProgressBar;
      
      private var propPanel:PropItem;
      
      public function TimeEnergyView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("timeEnergyPanel");
         super.render();
         onePageNum = 5;
         createItem();
         initData();
         updateMoney();
         propPanel = new PropItem(422,1027);
         propPanel.newAddEventListener("event-click",onClick);
      }
      
      public function addPropPanel() : void
      {
         this.addChild(propPanel);
         propPanel.update();
      }
      
      public function updateMoney() : void
      {
         if(txtExp)
         {
            txtExp.text = Unify.energy + "/" + CommonConfig.timeEnergyMax;
            mcProgress.value = Unify.energy / CommonConfig.timeEnergyMax;
         }
      }
      
      public function update() : void
      {
         updateMoney();
         updateViewer(recordPage);
      }
      
      public function updatePropPanel() : void
      {
         update();
         propPanel.update();
      }
      
      private function initData() : void
      {
         var _loc4_:int = 0;
         var _loc3_:TimeEnergyVo = null;
         var _loc1_:Array = ItemVoManager.getIns().getConfigVosByKey("TimeEnergy");
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc4_];
            if(_loc3_.showDungeonId == -1 || ItemVoManager.getIns().isPassLevel(_loc3_.showDungeonId))
            {
               if(userVo.level >= _loc3_.showLevel)
               {
                  datas.push(_loc3_);
               }
            }
            _loc4_++;
         }
         Unify.arraySortByParam(datas,"order");
         createNumPageBar(datas.length,480,510);
         mcProgress = getMcProgress(mainPanel["mcProgress"]);
         txtExp = createTextField(344,108,55,22,"center",14);
         createTextField(300,83).text = "时光能量";
         var _loc2_:TextField = TextManager.createTextMultiline(526,86,198,50,16);
         _loc2_.text = ItemVoManager.getIns().getTipsContentById(329);
         this.addChild(_loc2_);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,1,1,185,154);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = _loc4_ + param1 * onePageNum;
            if(_loc3_ < datas.length)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(datas[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         trace(param1.data.name);
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.wdcgame.engine.model.LevelRecordVO;
import com.ywxgame.face.IData;
import com.ywxgame.models.manager.DTManager;
import com.ywxgame.models.manager.EveryDaySetting;
import com.ywxgame.models.manager.EveryWeekSetting;
import com.ywxgame.models.manager.ShareCountManager;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.configs.CommonConfig;
import models.vo.module.DungeonTreasureShareVo;
import models.vo.module.ItemVoManager;
import models.vo.module.TimeEnergyVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;

class Item extends BasicView implements IData
{
   
   private var btnBuy:SimpleButton;
   
   private var btnGo:SimpleButton;
   
   private var vo:TimeEnergyVo;
   
   private var txtRemain:TextField;
   
   private var txtFight:TextField;
   
   private var iconLoad:IconLoad;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("energyItem");
      btnBuy = getBtn("btnBuy");
      btnGo = getBtn("btnGo");
      btnBuy.addEventListener("click",onClick);
      btnGo.addEventListener("click",onClick);
      txtRemain = createTextField(338,42,85,20,"left",14);
      txtFight = createTextField(447,42,85,20,"left",14);
      iconLoad = new IconLoad();
      iconLoad.x = 8;
      iconLoad.y = 2;
      this.addChild(iconLoad);
   }
   
   public function setData(param1:Object) : void
   {
      this.vo = param1 as TimeEnergyVo;
      iconLoad.load(iconLoad.getIconUrlByType("timeEnergy",vo.iconId));
      updateNum();
   }
   
   public function updateNum() : void
   {
      var _loc1_:Array = null;
      var _loc3_:int = 0;
      var _loc5_:LevelRecordVO = null;
      var _loc8_:int = 0;
      var _loc9_:int = 0;
      var _loc2_:DungeonTreasureShareVo = null;
      var _loc4_:int = int(EveryWeekSetting.getIns().timeEnergy[vo.id] || 0);
      var _loc7_:int = vo.weekChangeNum - _loc4_;
      txtRemain.text = "剩余次数：" + _loc7_;
      if(vo.dungeonId != "-1")
      {
         _loc1_ = vo.dungeonId.split(";");
         _loc3_ = ItemVoManager.getIns().getLevelConfigVo(_loc1_[0]).dailyCountMax;
         _loc5_ = ItemVoManager.getIns().getLevelRecordById(_loc1_[0]);
         _loc8_ = 0;
         _loc9_ = 0;
         while(_loc9_ < _loc1_.length)
         {
            _loc8_ += ItemVoManager.getIns().getLevelRecordById(_loc1_[_loc9_]).dailyCount;
            _loc9_++;
         }
         switch(vo.id)
         {
            case 1:
            case 8:
            case 9:
               _loc3_ += _loc5_.vipDailyCountMax;
         }
      }
      else if(vo.type == 1)
      {
         _loc3_ = CommonConfig.cardChallengeMaxNum;
         _loc8_ = EveryDaySetting.getIns().landformChallengeCnt;
      }
      else if(vo.type == 2)
      {
         _loc3_ = CommonConfig.demonTowerChallengeNumMax;
         _loc8_ = _loc3_ - DTManager.getIns().count;
      }
      else if(vo.type == 4)
      {
         _loc2_ = Unify.vo(vo.dungeonTreasureShareId,"DungeonTreasureShare");
         _loc3_ = _loc2_.challengeNumMax;
         _loc8_ = ShareCountManager.box2;
         _loc8_ = _loc3_ - _loc8_;
      }
      var _loc6_:int = _loc3_ - _loc8_;
      _loc6_ = _loc6_ > 0 ? _loc6_ : 0;
      txtFight.text = "挑战次数：" + _loc6_ + "/" + _loc3_;
      if(_loc6_ == 0)
      {
         buttonIsGray(btnGo,true);
      }
      else
      {
         buttonIsGray(btnGo,false);
      }
      if(Unify.energy >= vo.consume_count)
      {
         if(_loc8_ <= 0)
         {
            buttonIsGray(btnBuy,true);
         }
         else
         {
            buttonIsGray(btnBuy,false);
         }
         if(_loc7_ == 0)
         {
            buttonIsGray(btnBuy,true);
         }
      }
      else
      {
         buttonIsGray(btnBuy,true);
      }
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:int = 0;
      if(param1.currentTarget == btnBuy)
      {
         _loc2_ = 1;
      }
      else
      {
         _loc2_ = 2;
      }
      this.newDispatchEvent("event-click",{
         "type":_loc2_,
         "vo":vo
      });
   }
}
