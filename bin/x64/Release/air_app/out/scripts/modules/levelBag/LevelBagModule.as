package modules.levelBag
{
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.GiftBagManager;
   import flash.text.TextField;
   import localfix.LocalLevelBagUI;
   import models.vo.module.LevelBagVo;
   import modules.BasicModule;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class LevelBagModule extends BasicModule
   {
      
      private var txtFight:TextField;
      
      private var iconLoad:IconLoad;
      
      private var level:int;
      
      private var vos:Array;
      
      private var items:Array = [];
      
      public function LevelBagModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:LevelBagVo = null;
         mainPanel = addMovieClip("mainPanel");
         super.render();
         iconLoad = new IconLoad();
         iconLoad.x = 430;
         iconLoad.y = 86;
         this.addChild(iconLoad);
         vos = Unify.vos("LevelBag");
         _loc2_ = 0;
         while(_loc2_ < vos.length)
         {
            _loc1_ = vos[_loc2_];
            _loc1_.order = 0;
            if(GiftBagManager.getIns().hasGiftById("lvbag_" + _loc1_.id))
            {
               _loc1_.order = _loc1_.id;
            }
            _loc2_++;
         }
         Unify.arraySortByParams(vos,["order","id"]);
         level = userVo.level;
         this.createtTitleTextMultiline(171,83,260,50,"",1009,16);
         this.txtFight = this.createTextField(195,134,178,25,"left",18);
         this.createItem();
         this.update();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 4;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,4,164,184);
         createNumPageBar(vos.length,460,498);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = items[_loc4_];
            _loc2_.visible = false;
            _loc3_ = param1 * onePageNum + _loc4_;
            if(_loc3_ < vos.length)
            {
               _loc2_.visible = true;
               _loc2_.setData(vos[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      public function updateView() : void
      {
         this.updateViewer(recordPage);
         this.update();
      }
      
      private function update() : void
      {
         var vo:LevelBagVo;
         var icons:Array;
         if(LocalLevelBagUI.isLocal())
         {
            LocalLevelBagUI.update(this,this.txtFight,this.iconLoad,this.vos);
            return;
         }
         FightPowerManager.getIns().getFightPower(function(param1:*):void
         {
            txtFight.text = "当前战力：" + FightPowerManager.getIns().bestHeightFight;
         });
         vo = vos[0];
         icons = vo.icon.split(";");
         iconLoad.load(iconLoad.getIconUrlByType("activity",level < 60 ? icons[0] : icons[1]));
      }
      
      override public function dispose() : void
      {
         LocalLevelBagUI.detach(this);
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.GiftBagManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import localfix.LocalLevelBagUI;
import models.vo.module.LevelBagVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;

class Item extends BasicView
{
   
   private var icon:MovieClip;
   
   private var btn:SimpleButton;
   
   private var txtLevel:TextField;
   
   private var txtFight:TextField;
   
   private var vo:LevelBagVo;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = this.addMovieClip("item");
      icon = this.getMc("icon");
      btn = this.getBtn("btn");
      icon.visible = false;
      icon.y = btn.y;
      txtLevel = this.createTextField(20,23,138,25,"left",18);
      txtFight = this.createTextField(475,9,138,23,"left");
      propMessage = this.createPropBodyMessage(170,6,4,4,17);
      btn.addEventListener("click",onClick);
   }
   
   public function setData(param1:LevelBagVo) : void
   {
      var _loc7_:int = 0;
      this.vo = param1;
      txtLevel.text = "等级达到：" + param1.id + "级";
      txtFight.text = "战力达到：" + param1.rolePower;
      this.removePropBodyAll(propMessage);
      var _loc2_:Array = Unify.getItemIdByString(param1.subType);
      var _loc5_:Array = Unify.getItemIdByString(param1.count);
      _loc7_ = 0;
      while(_loc7_ < _loc2_.length)
      {
         propMessage.propBodys[_loc7_].addPropByItemVo(new ItemVo(_loc2_[_loc7_],_loc5_[_loc7_]));
         _loc7_++;
      }
      this.addPropBodyEvent(propMessage);
      var _loc4_:Boolean = GiftBagManager.getIns().hasGiftById("lvbag_" + param1.id);
      icon.visible = _loc4_;
      btn.visible = !_loc4_;
      var _loc6_:Number = LocalLevelBagUI.isLocal() ? LocalLevelBagUI.power() : Unify.playerPower;
      var _loc3_:Number = LocalLevelBagUI.isLocal() ? LocalLevelBagUI.level() : Unify.playerLevel;
      if(_loc6_ < param1.rolePower || _loc3_ < param1.id)
      {
         this.buttonIsGray(btn,true);
      }
      else
      {
         this.buttonIsGray(btn,false);
      }
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"id":vo.id});
   }
   
   override public function dispose() : void
   {
      btn.removeEventListener("click",onClick);
      super.dispose();
   }
}
