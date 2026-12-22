package modules.refineEquip.view
{
   import com.ywxgame.models.manager.RefineEquipManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.EquipmentVo;
   import models.vo.module.SpiritCoreVo;
   import models.vo.players.ItemVo;
   import models.vo.refine.EquAdvanceVo;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;

   public class RECoreStarView extends REAbcView
   {

      protected var textItems:Vector.<TextItem> = new Vector.<TextItem>();

      protected var tabbar:McTabBar;

      protected var txtTips:TextField;

      public var index:int = 0;

      public var hasItem:Boolean;

      public function RECoreStarView()
      {
         super();
      }

      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc3_:TextItem = null;
         var _loc1_:PropBody = null;
         mainPanel = addMovieClip("coreStarPanel");
         super.render();
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            _loc3_ = new TextItem(moduleName);
            _loc3_.x = 260 + 305 * _loc4_;
            _loc3_.y = 254;
            this.addChild(_loc3_);
            textItems.push(_loc3_);
            _loc4_++;
         }
         onePageNum = 2;
         propMessage = createPropBodyMessage(0,0,onePageNum,onePageNum);
         LayoutManager.displayRankPart(propMessage.array,[1,1,0,0,442,189],[1,1,10,0,442,388]);
         var _loc2_:Array = ["装备",""];
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            _loc1_.addEquipName(_loc2_[_loc4_]);
            _loc4_++;
         }
         txtTips = this.createTextField(382,411,182,23);
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
      }

      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.index = tabbar.tabbarIndex;
         if(itemVo)
         {
            this.addItemText(itemVo);
         }
      }

      private function addItemText(param1:ItemVo) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TextItem = null;
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc2_ = textItems[_loc3_];
            _loc2_.index = index;
            _loc2_.setData(param1,_loc3_);
            _loc3_++;
         }
         this.updateProp();
      }

      private function clearText() : void
      {
         addItemText(null);
      }

      public function setData(param1:Object) : void
      {
         itemVo = param1.itemVo;
         removePropBodyAll(propMessage);
         clearText();
         if(itemVo == null)
         {
            return;
         }
         var _loc2_:PropBody = propMessage.propBodys[0];
         _loc2_.addPropByItemVo(itemVo);
         _loc2_.icon.visible = false;
         addItemText(itemVo);
         addPropBodyEvent(propMessage);
      }

      override protected function showTipsManager(param1:PropBody) : void
      {
         if(param1 != propMessage.propBodys[0])
         {
            TipsManager.getIns().ShowPropTips(param1.prop,param1,tipType);
         }
      }

      override public function updateView() : void
      {
         itemVo = Unify.player.p1.equipments.core;
         if(RefineEquipManager.getIns().index == 1)
         {
            itemVo = Unify.player.p2.equipments.core;
         }
         addItemText(itemVo);
      }

      override public function get targetPropId() : int
      {
         return propMessage.propBodys[1].prop.ID;
      }

      protected function backBuyFun() : void
      {
         this.showProp();
      }

      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.newDispatchEvent("over");
      }

      public function get isMaxLevel() : Boolean
      {
         return false;
      }

      override public function get param() : Object
      {
         return {"entityId":itemVo.entityId};
      }

      protected function updateProp() : void
      {
         var _loc2_:String = null;
         var _loc1_:SpiritCoreVo = null;
         var _loc7_:EquAdvanceVo = null;
         var _loc8_:ConsumeVo = null;
         var _loc3_:PropBody = propMessage.propBodys[1];
         this.removePBEvent(_loc3_);
         var _loc5_:EquipmentVo = Unify.vo(itemVo.id,"Equipment");
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         if(index == 0)
         {
            _loc2_ = _loc5_.series + "_" + (itemVo.injectLevel + 1);
            _loc1_ = Unify.vo(_loc2_,"SpiritCore");
            if(_loc1_)
            {
               _loc6_ = _loc1_.subType;
               _loc4_ = _loc1_.count;
            }
         }
         else
         {
            _loc7_ = Unify.vo(itemVo.id,"EquAdvance");
            if(_loc7_)
            {
               _loc6_ = Number(_loc7_.consume_subType);
               _loc4_ = Number(_loc7_.consume_count);
            }
         }
         _loc3_.visible = _loc6_ > 0;
         this.getBtn("btn_submit").visible = _loc6_ > 0;
         if(_loc6_ > 0)
         {
            _loc8_ = Unify.getConsumeVo(_loc6_,_loc4_);
            _loc3_.addPropByItemVo(new ItemVo(_loc6_,0));
            _loc3_.addFenShu(_loc8_.numFormat,_loc8_.colorItem);
            this.addPBEvent(_loc3_);
            hasItem = _loc8_.hasItem;
         }
         else if(index == 0)
         {
            txtTips.text = "目前已经满星";
         }
         else
         {
            txtTips.text = "目前已经进阶到最大";
         }
      }

      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import com.ywxgame.models.manager.RefineEquipManager;
import flash.text.TextField;
import models.vo.module.EquipmentVo;
import models.vo.module.SpiritCoreVo;
import models.vo.players.ItemVo;
import models.vo.refine.EquAdvanceVo;
import modules.abc.AttrManager;
import modules.basic.BasicView;
import modules.refineEquip.view.REAStart;
import modules.utils.Unify;
import org.moon.TextManager;

class TextItem extends BasicView
{

   public var levelName:TextField;

   private var values:Array = [];

   private var valueAdds:Array = [];

   protected var star:REAStart;

   public var index:int = 0;

   public function TextItem(param1:String)
   {
      super();
      levelName = TextManager.createTextField(5,5,110,24,"center",16,6233605,false);
      this.addChild(levelName);
      star = new REAStart(param1);
      star.setXY(100,5);
      this.addChild(star);
   }

   private function removeTxt() : void
   {
      var _loc2_:int = 0;
      var _loc1_:TextField = null;
      _loc2_ = 0;
      while(_loc2_ < values.length)
      {
         _loc1_ = values[_loc2_];
         this.removeChild(_loc1_);
         _loc1_ = valueAdds[_loc2_];
         this.removeChild(_loc1_);
         _loc2_++;
      }
      values.length = valueAdds.length = 0;
      levelName.text = "";
   }

   public function setData(param1:ItemVo, param2:int) : void
   {
      var _loc7_:EquipmentVo = null;
      var _loc3_:SpiritCoreVo = null;
      var _loc15_:EquAdvanceVo = null;
      var _loc5_:String = null;
      var _loc13_:Number = NaN;
      var _loc11_:Number = NaN;
      var _loc9_:TextField = null;
      var _loc8_:TextField = null;
      removeTxt();
      if(param1 == null)
      {
         return;
      }
      var _loc6_:ItemVo = new ItemVo();
      _loc6_.buildFromObject(param1.orgData);
      var _loc10_:int = 0;
      var _loc16_:int = 22;
      var _loc14_:int = _loc6_.injectLevel;
      if(index == 0)
      {
         if(param2 == 1)
         {
            _loc14_++;
            _loc7_ = Unify.vo(_loc6_.id,"Equipment");
            _loc3_ = Unify.vo(_loc7_.series + "_" + _loc14_,"SpiritCore");
            if(_loc3_)
            {
               _loc6_.injectLevel = _loc14_;
            }
            else
            {
               _loc14_--;
            }
         }
      }
      else if(index == 1)
      {
         if(param2 == 1)
         {
            _loc15_ = Unify.vo(_loc6_.id,"EquAdvance");
            if(_loc15_)
            {
               _loc6_.id = _loc15_.targetId;
               _loc6_.name = Unify.vo(_loc6_.id,"Equipment").name;
            }
         }
      }
      levelName.text = _loc6_.name;
      star.value = _loc14_;
      var _loc12_:Object = RefineEquipManager.getIns().calcCoreAttribute2(_loc6_);
      var _loc4_:IIterator = AttrManager.iterator;
      _loc4_.reset();
      while(_loc4_.hasNext())
      {
         _loc5_ = String(_loc4_.next());
         _loc13_ = Math.round(_loc12_[_loc5_]);
         _loc11_ = Math.round(_loc12_[_loc5_ + "Add"]);
         if(!isNaN(_loc13_))
         {
            if(!isNaN(_loc11_))
            {
               _loc9_ = TextManager.createTextField(0,30 + _loc10_++ * _loc16_,140,_loc16_,"left",14,6233605,false);
               _loc8_ = TextManager.createTextField(0,30,140,_loc16_,"left",14,16724736,false);
               _loc9_.text = AttrManager.attributeToName(_loc5_) + ": " + _loc13_;
               _loc8_.text = "+" + _loc11_;
               _loc8_.x = _loc9_.width;
               _loc8_.y = _loc9_.y;
               this.addChild(_loc9_);
               this.addChild(_loc8_);
               values.push(_loc9_);
               valueAdds.push(_loc8_);
            }
         }
      }
   }
}
