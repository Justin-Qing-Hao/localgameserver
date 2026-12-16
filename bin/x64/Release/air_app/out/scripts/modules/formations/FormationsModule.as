package modules.formations
{
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.FormationsManager;
   import flash.display.MovieClip;
   import models.vo.module.FormationVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicHelp;
   import modules.utils.CreateComponent;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class FormationsModule extends BasicModule
   {
      
      private var tabbarFormation:McTabBar;
      
      private var tabbarLabel:McTabBar;
      
      private var items:Array = [];
      
      private var tm:TextAttrManager;
      
      protected var fightPower:NumberCom;
      
      public function FormationsModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(740);
         this.createTitleText(125,82,337,"",739,"center",18,16777011,true,5439488);
         fightPower = CreateComponent.getFightNumber(125,364,this);
         tabbarLabel = this.getMcTabBar(["btn1","btn2","btn3"]);
         tabbarLabel.tabbarIndex = 0;
         tm = new TextAttrManager(mainPanel);
         tm.formation();
         this.setData();
         this.updateText();
      }
      
      private function setData() : void
      {
         var _loc7_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc6_:FormationVo = null;
         var _loc4_:Item = null;
         var _loc5_:Array = FormationsManager.getIns().configVos;
         var _loc3_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc2_ = this.getMc("item" + (int(_loc7_ + 1)));
            _loc6_ = _loc5_[_loc7_];
            _loc4_ = new Item(_loc2_);
            _loc4_.setData(_loc5_[_loc7_]);
            items.push(_loc4_);
            if(_loc6_.isOpen && Unify.roleLevel(_loc6_.roleLevel))
            {
               _loc3_.push(_loc2_);
            }
            _loc7_++;
         }
         tabbarFormation = this.getMcTabBar(_loc3_);
         var _loc1_:int = _loc3_.length - 1;
         tabbarFormation.tabbarIndex = _loc1_ >= 0 ? _loc1_ : 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:Item = null;
         if(param1.currentTarget == tabbarFormation)
         {
            _loc2_ = items[tabbarFormation.tabbarIndex];
            if(_loc2_)
            {
               this.newDispatchEvent("event-click",_loc2_.vo);
            }
         }
         else
         {
            this.newDispatchEvent("change",tabbarLabel.tabbarIndex);
         }
      }
      
      protected function getFightPower(param1:ItemVo) : int
      {
         return FightPowerManager.getIns().getFightPowerByItemVo(param1);
      }
      
      public function updateText() : void
      {
         var _loc1_:ItemVo = FormationsManager.getIns().allItemVo;
         tm.hpMax.text = String(_loc1_.hpMax);
         tm.atk.text = String(_loc1_.atk);
         tm.reHP.text = String(_loc1_.reHP);
         tm.hit.text = String(_loc1_.hit);
         tm.critical.text = String(_loc1_.critical);
         tm.lucky.text = String(_loc1_.lucky);
         tm.mpMax.text = String(_loc1_.mpMax);
         tm.phyDef.text = String(_loc1_.phyDef);
         tm.reMP.text = String(_loc1_.reMP);
         tm.dodge.text = String(_loc1_.dodge);
         tm.toughness.text = String(_loc1_.toughness);
         tm.guardian.text = String(_loc1_.guardian);
         fightPower.number = this.getFightPower(_loc1_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.display.MovieClip;
import models.vo.module.FormationVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;

class Item extends BasicView implements IData
{
   
   protected var iconLoad:IconLoad;
   
   public var vo:FormationVo;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      iconLoad = new IconLoad();
      this.mainPanel.container.addChild(iconLoad);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as FormationVo;
      iconLoad.load(iconLoad.getIconUrlByType("formation",vo.icon));
   }
}
