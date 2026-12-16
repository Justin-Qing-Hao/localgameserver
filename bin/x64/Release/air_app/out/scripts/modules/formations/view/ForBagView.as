package modules.formations.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.FormationsManager;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.FormationVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class ForBagView extends BasicView
   {
      
      protected var bag:Bag;
      
      protected var txtNum:TextField;
      
      protected var txtName:TextField;
      
      protected var vo:FormationVo;
      
      protected var iconLoad:IconLoad;
      
      protected var btnGx:McMoreButton;
      
      public function ForBagView()
      {
         super();
      }
      
      override protected function render() : void
      {
         addMainPanel();
         super.render();
         this.createBag();
         this.createTxt();
         this.createBtn();
         iconLoad = new IconLoad();
         iconLoad.setXY(661,134);
         this.addChild(iconLoad);
         this.createProp();
      }
      
      protected function createBtn() : void
      {
         this.addBtnEventByName("btn");
         this.btnGx = this.createMcMoreButton("btn_gx");
         btnGx.currentPage = 1;
      }
      
      protected function createBag() : void
      {
         bag = new Bag();
         bag.newAddEventListener("event-click",onClick);
         bag.newAddEventListener("BAG_EXTEND",onBagExtend);
         this.addChild(bag);
      }
      
      protected function createTxt() : void
      {
         this.txtName = this.createTextField(686,246,104,22);
         this.txtNum = this.createTextField(594,523,121,12,"left");
         this.updateMoney();
      }
      
      protected function addMainPanel() : void
      {
         mainPanel = addMovieClipAt("bagPanel");
      }
      
      protected function createProp() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         this.propMessage = this.createPropBodyMessage(587,129,4,2,185,40);
         this.createCirclePropBody(this.propMessage,85,50);
         this.createCirclePropBody(this.propMessage,159,50);
         var _loc2_:Array = ["血魄","智魄","力魄","骨魄","阴","阳"];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = this.propMessage.propBodys[_loc3_];
            _loc1_.addEquipName(_loc2_[_loc3_]);
            if(_loc3_ >= 4)
            {
               _loc1_.data["isYan"] = true;
               _loc1_.removeIcon();
               _loc1_.addIcon(getYYText(_loc2_[_loc3_]),13,13);
            }
            _loc3_++;
         }
      }
      
      protected function getYYText(param1:String) : TextField
      {
         return this.createTitleText(0,0,30,param1,0,"center",27,16764067);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         _loc2_["fid"] = vo.id;
         this.newDispatchEvent(param1.type,_loc2_);
      }
      
      protected function onBagExtend(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update(param1:Object) : void
      {
         vo = param1 as FormationVo;
         bag.setConfigVo(vo);
         iconLoad.load(iconLoad.getIconUrlByType("formation",vo.icon1));
         this.updateFlag();
         bag.updateProp(btnGx.currentPage);
      }
      
      public function updateFlag() : void
      {
         var _loc1_:Object = null;
         var _loc4_:Number = NaN;
         var _loc2_:ItemVo = null;
         if(propMessage)
         {
            this.removePropBodyAll(propMessage);
            propMessage.propBodyIconVisible(true);
            _loc1_ = FormationsManager.getIns().getDataById(vo.id);
            if(_loc1_)
            {
               for(var _loc3_:String in _loc1_)
               {
                  _loc4_ = Number(_loc3_.substr(0,1)) - 1;
                  _loc2_ = _loc1_[_loc3_] as ItemVo;
                  propMessage.propBodys[_loc4_].addPropByItemVo(_loc2_);
                  propMessage.propBodys[_loc4_].icon.visible = false;
               }
               this.addPropBodyEvent(propMessage);
            }
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         btnGx.currentPage = 1 - btnGx.currentPage;
         bag.updateProp(btnGx.currentPage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc4_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:PropBody = param1.currentTarget as PropBody;
         if(_loc3_.prop && param1.type == "mouseOver")
         {
            showTipsManager(_loc3_);
         }
         else
         {
            _loc4_ = _loc3_.prop.formationFlagVo.pos;
            _loc2_ = vo.id;
            this.newDispatchEvent("event-click",{
               "type":"2",
               "pos":_loc4_,
               "fid":_loc2_
            });
         }
      }
      
      public function updateBag() : void
      {
         if(bag)
         {
            bag.updateItem();
            this.updateMoney();
         }
      }
      
      public function updateMoney() : void
      {
         var _loc1_:int = BagModelManager.getIns().getUseItemNumById(101026004);
         this.txtNum.text = "魄心   " + _loc1_;
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.newDispatchEvent("event-click",{"type":"3"});
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btn");
         super.dispose();
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import com.ywxgame.models.manager.FormationsManager;
import models.configs.CommonConfig;
import models.vo.module.FormationVo;
import models.vo.players.BagVO;
import models.vo.players.ItemVo;
import modules.utils.MenuManager;
import modules.utils.NumPageArrow;
import modules.utils.Unify;
import modules.utils.prop.Prop;
import modules.utils.prop.PropBody;
import modules.wing.view.WingFeatherView;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class Bag extends WingFeatherView
{
   
   protected var numPageArrow:NumPageArrow;
   
   protected var vo:FormationVo;
   
   protected var bagVo:BagVO;
   
   protected var bagType:int = 0;
   
   public function Bag()
   {
      super();
   }
   
   override protected function render() : void
   {
      types = ["formationFlag"];
      typeNames = ["背包"];
      this.onePageNum = 10;
      this.propMessage = this.createPropBodyMessage(580,336,onePageNum,5,5,5);
   }
   
   public function setConfigVo(param1:FormationVo) : void
   {
      this.vo = param1;
      this.updateProp(0);
   }
   
   public function updateProp(param1:int = 0) : void
   {
      this.bagType = param1;
      this.updateBagType();
      this.createBarNum();
   }
   
   protected function updateBagType() : void
   {
      var _loc2_:IIterator = null;
      var _loc1_:ItemVo = null;
      bagVo = new BagVO();
      bagVo.itemMax = bm.formationFlags.itemMax;
      if(bagType == 0)
      {
         _loc2_ = bm.formationFlags.iterator;
         _loc2_.reset();
         while(_loc2_.hasNext())
         {
            _loc1_ = _loc2_.next() as ItemVo;
            if(getSameType(_loc1_.part))
            {
               bagVo.addItem(_loc1_);
            }
         }
      }
      else
      {
         bagVo = bm.formationFlags;
      }
   }
   
   override protected function createBarNum() : void
   {
      bm.setCurrentBag(bagVo);
      var _loc1_:int = bm.itemMax + CommonConfig.formationFlagPackageNum;
      _loc1_ = _loc1_ > CommonConfig.formationFlagMaxNum ? CommonConfig.formationFlagMaxNum : _loc1_;
      if(numPageArrow == null)
      {
         numPageArrow = new NumPageArrow();
         numPageArrow.createMcNumberBar(765,475);
         numPageArrow.newAddEventListener("change",onChange);
         numPageArrow.hideStartEndBtn();
         this.addChild(numPageArrow);
      }
      numPageArrow.totalPage = Math.ceil(_loc1_ / onePageNum);
      updateItem();
   }
   
   protected function onChange(param1:MoonEvent) : void
   {
      recordPage = int(param1.data);
      updateItem();
   }
   
   override protected function getIndexData(param1:String) : String
   {
      return 9 + param1;
   }
   
   override protected function setBmType() : void
   {
      this.updateBagType();
      bm.setCurrentBag(bagVo);
   }
   
   override public function updateItem() : void
   {
      updateViewer(recordPage);
   }
   
   override protected function menuBackFunction(param1:String) : void
   {
      var data:Object;
      var target:PropBody;
      var str:String = param1;
      var send:* = function():void
      {
         newDispatchEvent("event-click",{
            "type":str,
            "pos":pos,
            "entityId":entityId
         });
      };
      var prop:Prop = clickPropBody.prop;
      var pos:Number = prop.formationFlagVo.pos;
      var entityId:String = prop.itemVo.entityId;
      if(str == "1")
      {
         if(getSameType(prop.itemVo.part))
         {
            send();
         }
         else
         {
            alert(755);
         }
      }
      else
      {
         if(str == "22" || str == "23")
         {
            target = clickPropBody;
            Unify.lock({
               "entityId":prop.itemVo.entityId,
               "type":prop.itemVo.type
            },function(param1:Object):void
            {
               var _loc2_:Object = param1.equip;
               var _loc3_:ItemVo = bm.formationFlags.getItemByEntityId(_loc2_.entityId,false);
               _loc3_.lock = _loc2_.lock;
               target.removeProp();
               target.addPropByItemVo(_loc3_);
            });
            return;
         }
         if(prop.formationFlagVo.isSureResolve == 1)
         {
            againSure(0,"确定分解" + prop.formationFlagVo.name + "?").backFunction = send;
         }
         else
         {
            send();
         }
      }
   }
   
   override protected function createMenu() : void
   {
      MenuManager.getIns().backpackMenu(clickPropBody,clickPropBody.prop);
      MenuManager.getIns().backFunction = menuBackFunction;
      TipsManager.getIns().removeTips();
   }
   
   override protected function showTipsManager(param1:PropBody) : void
   {
      var _loc3_:ItemVo = null;
      var _loc2_:ItemVo = null;
      var _loc5_:Number = param1.prop.formationFlagVo.pos;
      var _loc4_:Object = FormationsManager.getIns().getDataById(vo.id);
      for(var _loc6_:String in _loc4_)
      {
         _loc2_ = _loc4_[_loc6_];
         if(Number(_loc2_.part) == _loc5_)
         {
            _loc3_ = _loc2_;
            break;
         }
      }
      TipsManager.getIns().ShowPropTwoTips(param1.prop,param1,_loc3_);
   }
   
   public function getSameType(param1:String) : Boolean
   {
      return int(param1.substr(1)) == vo.id;
   }
   
   public function get hasEmpty() : Boolean
   {
      return bm.hasEmptyNum > 0;
   }
   
   override public function dispose() : void
   {
      super.dispose();
   }
}
