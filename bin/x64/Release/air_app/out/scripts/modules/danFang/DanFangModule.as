package modules.danFang
{
   import com.ywxgame.models.manager.DanFangManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.StoveHelperVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class DanFangModule extends BasicModule
   {
      
      private var items:Array = [];
      
      private var vos:Array = [];
      
      private var danItems:Array = [];
      
      private var miniFire:MovieClip;
      
      private var numItem:int = 4;
      
      private var helpVo:StoveHelperVo;
      
      private var txtLevel:TextField;
      
      private var txtFire:TextField;
      
      private var txtTime:TextField;
      
      private var txtLeft:TextField;
      
      private var show:ShowItem;
      
      public function DanFangModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc5_:int = 0;
         var _loc2_:Item = null;
         var _loc4_:Object = null;
         var _loc1_:MovieClip = null;
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         show = new ShowItem(this.moduleName);
         this.createTitleText(75,147,387,"放入不同数量的材料，可炼制出不同的丹方",1019,"center",16);
         this.createTitleText(224,558,309,"可以去群中讨论",1023,"right",16,0);
         this.createTitleText(680,558,309,"活动时间：5月11日",1024,"center",16,0);
         this.txtLevel = this.createTextField(207,116,51,23,"left");
         this.txtFire = this.createTextField(348,116,51,23,"left");
         this.txtTime = this.createTextField(109,490,281,23,"center");
         this.txtLeft = this.createtTitleTextMultiline(31,114,22,600,"",0,18,6233605,false,0,1);
         Unify.setTextYLayout(this.txtLeft,1025);
         helpVo = DanFangManager.getIns().helpVo;
         _loc5_ = 0;
         while(_loc5_ < numItem)
         {
            _loc2_ = new Item(this.moduleName);
            this.addChild(_loc2_);
            items.push(_loc2_);
            _loc5_++;
         }
         Unify.displayRank(items,4,12,0,72,171);
         vos = Unify.vos("Stove");
         Unify.arraySortByParam(vos,"id");
         var _loc3_:int = int(vos.length);
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = vos[_loc5_];
            _loc1_ = this.addMovieClip("danItem");
            _loc1_.id = _loc4_.id;
            _loc1_.name = _loc4_.name;
            _loc1_.gotoAndStop(_loc4_.stoveLevel);
            _loc1_.buttonMode = true;
            _loc1_.addEventListener("click",onClick);
            _loc1_.addEventListener("mouseOver",onOver);
            danItems.push(_loc1_);
            _loc5_++;
         }
         Unify.displayRank(danItems,_loc3_,18,0,75,75);
         miniFire = this.getMc("miniFire");
         miniFire.gotoAndStop(DanFangManager.getIns().fire + 1);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1022);
         this.update();
      }
      
      public function update() : void
      {
         var _loc6_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc2_:Object = null;
         var _loc3_:Item = null;
         _loc6_ = 0;
         while(_loc6_ < danItems.length)
         {
            _loc4_ = danItems[_loc6_];
            _loc2_ = DanFangManager.getIns().getCheckStoveById(_loc4_.id);
            if(_loc2_)
            {
               _loc4_.danMask.visible = false;
            }
            else
            {
               _loc4_.danMask.visible = true;
            }
            _loc6_++;
         }
         var _loc1_:Array = helpVo.propId.split(",");
         _loc6_ = 0;
         while(_loc6_ < numItem)
         {
            _loc3_ = items[_loc6_];
            _loc3_.setData(_loc1_[_loc6_]);
            _loc6_++;
         }
         this.txtLevel.text = String(DanFangManager.getIns().level);
         this.txtFire.text = helpVo.fireName.split(";")[DanFangManager.getIns().fire];
         var _loc5_:Number = DanFangManager.getIns().openTime;
         this.getBtn("btnMake").visible = false;
         this.getBtn("btnMakeTicket").visible = false;
         this.getBtn("btnUpgrade").visible = false;
         this.getBtn("btnCd").visible = false;
         if(_loc5_ > 0)
         {
            if(DanFangManager.getIns().helpVo.isOpenCD)
            {
               this.getBtn("btnCd").visible = true;
            }
            this.txtTime.text = Unify.tip(1020,DateModelManager.getIns().getFullDateTimeHz(_loc5_).split("年")[1]);
         }
         else
         {
            this.txtTime.text = "";
            this.getBtn("btnMake").visible = true;
            this.getBtn("btnMakeTicket").visible = true;
            if(DanFangManager.getIns().canUpgrade)
            {
               this.getBtn("btnUpgrade").visible = true;
            }
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(param1.currentTarget.id);
         this.newDispatchEvent("event-click",_loc2_);
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         var _loc2_:String = param1.currentTarget.name;
         TipsManager.getIns().showSimple(_loc2_,param1.currentTarget as DisplayObject);
      }
      
      public function get can() : Boolean
      {
         var _loc5_:int = 0;
         var _loc4_:Array = param.items;
         var _loc3_:int = 0;
         var _loc2_:int = Number(helpVo.inputPropMaxNum.split(";")[DanFangManager.getIns().level - 1]);
         _loc5_ = 0;
         while(_loc5_ < numItem)
         {
            _loc3_ += _loc4_[_loc5_];
            _loc5_++;
         }
         var _loc1_:Boolean = _loc3_ <= _loc2_;
         if(!_loc1_)
         {
            this.alert(0,Unify.tip(1021,_loc2_));
         }
         return _loc1_;
      }
      
      public function get param() : Object
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < numItem)
         {
            _loc2_ = items[_loc3_];
            _loc1_.push(_loc2_.itemNum);
            _loc3_++;
         }
         return {"items":_loc1_};
      }
      
      public function showItem(param1:*) : void
      {
         show.setData(param1);
         this.addChild(show);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         if(vos)
         {
            _loc2_ = int(vos.length);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc1_ = danItems[_loc3_];
               _loc1_.removeEventListener("click",onClick);
               _loc1_.removeEventListener("mouseOver",onOver);
               _loc3_++;
            }
            vos = null;
            danItems.length = 0;
            danItems = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.BagModelManager;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import flash.utils.clearTimeout;
import flash.utils.setTimeout;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.prop.PropBody;
import org.moon.TextManager;
import org.moon.sun.McNumberBar;

class Item extends BasicView
{
   
   private var mcNumberBar:McNumberBar;
   
   private var propBody:PropBody;
   
   private var num:int = -1;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("yaoItem");
      this.propMessage = this.createPropBodyMessage(15,0);
      this.createMcNumberBar();
   }
   
   private function createMcNumberBar() : void
   {
      mcNumberBar = new McNumberBar();
      var _loc2_:TextField = TextManager.createInputTextField(29,1,28,23,"none",16,6233605);
      var _loc1_:MovieClip = mainPanel["numMc"];
      _loc1_.addChild(_loc2_);
      mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
      mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
      mcNumberBar.addTextItem(_loc2_);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:Number = Number(param1);
      var _loc2_:Number = BagModelManager.getIns().commonItems.getItemNumById(_loc3_);
      if(!propBody)
      {
         propBody = this.propMessage.propBodys[0];
         propBody.addPropByItemVo(new ItemVo(_loc3_));
         this.addPropBodyEvent(propMessage);
      }
      propBody.addFenShu(String(_loc2_));
      mcNumberBar.minValue = _loc2_ > 0 ? 1 : 0;
      mcNumberBar.totalPage = _loc2_;
      mcNumberBar.reset();
      if(num > 0)
      {
         mcNumberBar.currentPage = num;
         mcNumberBar.updatePage();
      }
   }
   
   public function get itemNum() : int
   {
      num = mcNumberBar.currentPage;
      return num;
   }
}

class ShowItem extends BasicView
{
   
   private var mcNumberBar:McNumberBar;
   
   private var propBody:PropBody;
   
   private var txtName:TextField;
   
   private var clearTime:Number;
   
   public function ShowItem(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("showItem");
      this.mainPanel.stop();
      this.propMessage = this.createPropBodyMessage(440,344);
      this.txtName = this.createTextField(437,323,68,23,"center",16);
      this.addEventListener("click",onClick);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      this.remove();
   }
   
   public function setData(param1:Object) : void
   {
      this.propMessage.propBodys[0].addPropByItemVo(new ItemVo(param1.give[0].id));
      if(param1.success)
      {
         this.mainPanel.gotoAndStop(1);
      }
      else
      {
         this.mainPanel.gotoAndStop(2);
      }
      this.txtName.text = this.propMessage.propBodys[0].prop.Name;
      clearTime = setTimeout(remove,3000);
   }
   
   private function remove() : void
   {
      clearTimeout(clearTime);
      if(this.parent)
      {
         this.removeFromParent();
      }
   }
   
   override public function dispose() : void
   {
      this.removeEventListener("click",onClick);
      super.dispose();
   }
}
