package modules.growth.view
{
   import com.ywxgame.models.manager.FightPowerManager;
   import controllers.ClickRoleHead;
   import localfix.LocalStrongUI;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicViewScroll;
   import modules.utils.CreateComponent;
   import modules.utils.NumberCom;
   import org.moon.event.MoonEvent;
   
   public class GrowthStrongView extends BasicViewScroll
   {
      
      private var fightPower:NumberCom;
      
      private var items:Array = [];
      
      public function GrowthStrongView()
      {
         super();
      }
      
      override protected function render() : void
      {
         addMovieClipAt("strongPanel");
         createScroll(792,169,491,355);
         if(!LocalStrongUI.isLocal())
         {
            setData();
         }
         fightPower = CreateComponent.getFightNumber(550,100,this);
         if(LocalStrongUI.isLocal())
         {
            LocalStrongUI.load(this);
            return;
         }
         FightPowerManager.getIns().getFightPower(updateFight);
      }
      
      public function updateFight(param1:Object = null) : void
      {
         if(param1)
         {
            if(this.items)
            {
               if(this.fightPower)
               {
                  if(ClickRoleHead.index == 0)
                  {
                     fightPower.number = param1.p1;
                  }
                  else
                  {
                     fightPower.number = param1.p2;
                  }
                  if(LocalStrongUI.isLocal())
                  {
                     if(this.items.length == 0)
                     {
                        LocalStrongUI.score(this.setData,param1);
                     }
                  }
               }
            }
         }
      }
      
      private function setData() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         var _loc2_:Array = ItemVoManager.getIns().getConfigVosByKey("Stronger");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.setData(_loc2_[_loc3_]);
            _loc1_.y = (_loc1_.height + 5) * _loc3_;
            items.push(_loc1_);
            addItem(_loc1_);
            _loc3_++;
         }
         this.createMoveMask(390);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override public function dispose() : void
      {
         LocalStrongUI.detach(this);
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(scrollBar)
         {
            scrollBar.removeFromParent(true);
            scrollBar = null;
         }
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onClick);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.StrongerVo;
import modules.basic.BasicView;
import modules.changeStrong.utils.CSExpManager;
import modules.changeStrong.view.ACSBasicView;
import modules.changeStrong.view.CSFactory;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.sun.McProgressBar;

class Item extends BasicView implements IData
{
   
   private var vo:StrongerVo;
   
   private var iconLoad:IconLoad;
   
   private var btn:SimpleButton;
   
   protected var progress:McProgressBar;
   
   protected var txtProgress:TextField;
   
   protected var scoreIcon:MovieClip;
   
   protected var txtTitle:TextField;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("itemStrongPanel");
      btn = mainPanel["btn_go"];
      btn.addEventListener("click",onClick);
      iconLoad = new IconLoad();
      iconLoad.x = 6.3;
      iconLoad.y = 2.3;
      mainPanel.addChild(iconLoad);
      progress = this.getMcProgress(this.getMc("progress"));
      scoreIcon = this.getMc("scoreIcon");
      txtTitle = this.createTextField(100,9,70,23,"left");
      txtProgress = this.createTextField(220,38,35,21,"center",14);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",vo);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:ACSBasicView = null;
      vo = param1 as StrongerVo;
      var _loc3_:String = iconLoad.getIconUrl("growth/strong/" + vo.iconId);
      iconLoad.load(_loc3_);
      if(vo.type === "1")
      {
         _loc2_ = CSFactory.getIns().create(vo.name);
         txtTitle.text = vo.describe;
         CSExpManager.getIns().setTotal({
            "progress":progress,
            "txt":txtProgress,
            "scoreIcon":scoreIcon,
            "thisObj":_loc2_
         });
      }
      else
      {
         Unify.hide(scoreIcon,txtTitle,txtProgress,progress.progressmc);
      }
   }
   
   override public function dispose() : void
   {
      if(btn)
      {
         btn.removeEventListener("click",onClick);
         btn = null;
      }
   }
}
