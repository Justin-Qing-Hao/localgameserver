package modules.cyclicTrial
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.FightPowerManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import localfix.LocalCyclicTrialUI;
   import models.vo.module.ActivityVo;
   import models.vo.module.CyclicTrialVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.cyclicTrial.model.CyclicTrialProxy;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class CyclicTrialModule extends BasicModule
   {
      
      private var datas:Array = [];
      
      private var items:Array = [];
      
      private var progress:MovieClip;
      
      private var icon:IconLoad;
      
      private var iconLeft:IconLoad;
      
      private var iconRight:IconLoad;
      
      private var helpVo:CyclicTrialVo;
      
      private var dungeonIds:Array;
      
      private var txtName:TextField;
      
      private var txtFight:TextField;
      
      private var txtTip:TextField;
      
      public var dungeonId:int = 0;
      
      public var playCode:String;
      
      public function CyclicTrialModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         LocalCyclicTrialUI.bootstrap();
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         helpVo = CyclicTrialProxy.help;
         dungeonIds = helpVo.dungeonId.split(";");
         datas = Unify.vos("CyclicTrialReward");
         Unify.arraySortByParam(datas,"id");
         progress = this.getMc("progress");
         progress.gotoAndStop("s0");
         icon = new IconLoad();
         mainPanel.addChildAt(icon,3);
         iconLeft = new IconLoad(this);
         iconLeft.setXY(158,227);
         iconRight = new IconLoad(this);
         iconRight.setXY(690,227);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1174);
         playCode = "rebirth_" + Unify.rid + "_suc";
         help.displayEvent("btnPlayCode",0,Unify.tip(1232,playCode));
         _loc2_ = 0;
         while(_loc2_ < datas.length)
         {
            _loc1_ = new Item(this.getMc("scoreItem" + _loc2_));
            _loc1_.setData(datas[_loc2_]);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         if(CyclicTrialProxy.help.isVoteOpen == 0)
         {
            this.getBtn("btnVote").visible = false;
         }
         createText();
         update();
         LocalCyclicTrialUI.bind(this,this.mainPanel,this.txtName,this.txtFight);
      }
      
      private function addCartoon(param1:String) : void
      {
         if(LocalCyclicTrialUI.preview(this.mainPanel,param1))
         {
            return;
         }
         var _loc2_:String = AssetsURL.getCartoonUrl(param1);
         AssetManager.getIns().loadAsset(_loc2_,"swf",onLoadComplete);
      }
      
      private function onLoadComplete(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         var _loc2_:MovieClip = _loc3_.loaderInfo.loader.content as MovieClip;
         icon.addChild(_loc2_);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function createText() : void
      {
         var _loc1_:Number = 13495543;
         this.createTimeText();
         txtName = this.createtTitleTextMultiline(631,227,27,300,"",0,20,_loc1_,true,1846356,0);
         txtFight = this.createTextField(322,420,280,23,"center",14,16711680);
         var _loc4_:int = int(ActivityManager.getIns().cyclicTrial.cur || 0);
         this.getBtn("btnPlayCode").visible = _loc4_ >= helpVo.showFloor;
         dungeonId = dungeonIds[_loc4_];
         var _loc3_:LevelConfigVO = ItemVoManager.getIns().getLevelConfigVo(dungeonId);
         addCartoon(_loc3_.icon);
         var _loc5_:Array = CyclicTrialProxy.help.icon.split(";");
         iconLeft.load(icon.getIconUrlByType("cyclicTrial",_loc5_[0]));
         iconRight.load(icon.getIconUrlByType("cyclicTrial",_loc5_[1]));
         txtName.text = _loc3_.name;
         var _loc2_:Boolean = FightPowerManager.getIns().currentFightPrower >= _loc3_.powerMin2;
         txtFight.text = _loc2_ ? "" : "需求战力：" + _loc3_.powerMin2;
         this.buttonIsGray(this.getBtn("btnFight"),!_loc2_);
      }
      
      private function createTimeText() : void
      {
         if(LocalCyclicTrialUI.isLocal())
         {
            LocalCyclicTrialUI.timeLabel(this.mainPanel);
            return;
         }
         var _loc3_:ActivityVo = Unify.vo(helpVo.activityId,"Activity");
         var _loc2_:String = _loc3_.underTime.split("-")[0];
         _loc2_ = Unify.getReplaces(_loc2_,["年","月"],"/") + "日";
         var _loc1_:String = _loc3_.showUnderTime.split("-")[0];
         _loc1_ = Unify.getReplaces(_loc1_,["年","月"],"/") + "日";
         this.createTitleText(330,497,280,Unify.tip(1176,[_loc2_,_loc1_]),0,"center",17,13495543);
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc2_:Item = null;
         _loc5_ = 0;
         while(_loc5_ < items.length)
         {
            _loc2_ = items[_loc5_];
            _loc2_.update();
            _loc5_++;
         }
         var _loc1_:Object = ActivityManager.getIns().cyclicTrialReward;
         var _loc3_:int = 0;
         for(var _loc4_:String in _loc1_)
         {
            _loc3_++;
         }
         if(_loc3_ > items.length)
         {
            _loc3_ = int(items.length);
         }
         progress.gotoAndStop("s" + _loc3_);
         LocalCyclicTrialUI.refresh();
      }
      
      public function get canFight() : Boolean
      {
         if(LocalCyclicTrialUI.isLocal())
         {
            return LocalCyclicTrialUI.canFight();
         }
         return true;
      }
      
      override public function dispose() : void
      {
         LocalCyclicTrialUI.unbind(this);
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.ActivityManager;
import flash.display.MovieClip;
import flash.display.Sprite;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class Item extends BasicView
{
   
   private var txt:TextField;
   
   private var redPoint:Sprite;
   
   private var getIcon:MovieClip;
   
   private var id:int;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      txt = this.createTextField(0,81,59,21,"center",14,16777215);
      this.addItem(txt);
      propMessage = this.createPropBodyMessage(-1,-1,1);
      propMessage.propBodys[0].getPropBg().visible = false;
      this.addItemAt(propMessage,1);
      getIcon = this.getMc("getIcon");
      redPoint = Unify.redSprite2;
      redPoint.name = "redPoint";
      this.addItem(redPoint);
   }
   
   public function setData(param1:Object) : void
   {
      id = param1.id;
      txt.text = param1.describe;
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(param1.subType,0));
      this.addPropBodyEvent(propMessage);
      this.update();
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop)
      {
         if(param1.type == "mouseOver")
         {
            if(!redPoint.visible)
            {
               showTipsManager(_loc2_);
            }
            else
            {
               TipsManager.getIns().showSimple("点击领取",_loc2_);
            }
         }
         else if(param1.type == "click")
         {
            if(redPoint.visible)
            {
               this.newDispatchEvent("event-click",{"id":id});
               TipsManager.getIns().removeTips();
            }
         }
      }
   }
   
   public function update() : void
   {
      Unify.hide(getIcon,redPoint);
      var _loc1_:Object = ActivityManager.getIns().cyclicTrialReward[id];
      if(_loc1_)
      {
         if(_loc1_ == 1)
         {
            Unify.show(redPoint);
         }
         else
         {
            Unify.show(getIcon);
         }
      }
   }
}
