package modules.refineEquip.view
{
   import com.ywxgame.models.manager.JudgmentManager;
   import com.ywxgame.models.manager.RefineEquipManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.vo.GameDataSystemData;
   import models.vo.module.ComposeVo;
   import models.vo.players.ItemVo;
   import modules.systemSet.model.SystemVo;
   import modules.utils.AttributeValue;
   import modules.utils.CreateComponent;
   import modules.utils.LayoutManager;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.ListBar;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;

   public class REMakeView extends REAbcView
   {

      private var txtConsume:TextField;

      private var txtMoney:TextField;

      private var textItem:TextItem;

      private var listBar:ListBar;

      private var index:int = 0;

      private var btnmc:MovieClip;

      private var names:Array = [];

      private var array:Array;

      private var tabbar:McTabBar;

      private var targetIdNums:Object = {};

      private var comVo:ComposeVo;

      private var txtAttr:TextField;

      private var targetId:Number;

      private var redContainer:Sprite = new Sprite();

      protected var mcBtn:McMoreButton;

      public var hasItem:Boolean;

      public function REMakeView()
      {
         super();
      }

      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         mainPanel = addMovieClip("makePanel");
         super.render();
         mainPanel.addChild(redContainer);
         redContainer.x = mainPanel.container.x;
         redContainer.y = mainPanel.container.y;
         txtConsume = this.createTextField(521,470,118,21,"center",14);
         txtMoney = this.createTextField(666,504,135,23,"center",16);
         txtAttr = this.createtTitleTextMultiline(540,252,286,110,"");
         textItem = new TextItem();
         textItem.x = 433;
         textItem.y = 252;
         this.addChild(textItem);
         onePageNum = 4;
         propMessage = createPropBodyMessage(0,0,onePageNum,onePageNum);
         LayoutManager.displayRankPart(propMessage.array,[1,1,1,1,555,112],[3,3,10,10,484,370]);
         var _loc2_:Array = ["装备","道具","道具","道具"];
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            _loc1_.addEquipName(_loc2_[_loc3_]);
            _loc3_++;
         }
         this.createListBar();
         this.createBtnCheck();
      }

      private function createBtnCheck() : void
      {
         this.createTitleText(180,510,173,"",1302,"left",15);
         mcBtn = this.createMcMoreButton("btn_gx");
         mcBtn.currentPage = 1 - GameDataSystemData.systemData.readSo().hideMakeRed;
      }

      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         mcBtn.currentPage = 1 - mcBtn.currentPage;
         var _loc2_:SystemVo = GameDataSystemData.systemData.readSo();
         _loc2_.setHideMakeRed(GameDataSystemData.systemData.readSo().hideMakeRed);
         GameDataSystemData.systemData.writeSo(_loc2_);
         Unify.sendNotification("UPDATE_RED");
         updateRed();
      }

      private function createListBar() : void
      {
         var _loc1_:int = 0;
         btnmc = MaterialManager.getIns().getMovieClip("btn_list");
         this.addChild(btnmc);
         array = RefineEquipManager.getIns().getComposeByLabelType(6);
         _loc1_ = 0;
         while(_loc1_ < array.length)
         {
            names.push(array[_loc1_].name);
            _loc1_++;
         }
         listBar = CreateComponent.createListBar(listBar,names,onListBar,btnmc,165,92);
         this.addChild(listBar);
         changeList();
      }

      private function onListBar(param1:MoonEvent) : void
      {
         index = int(param1.data);
         changeList();
      }

      private function changeList() : void
      {
         var _loc7_:int = 0;
         var _loc1_:Object = null;
         var _loc2_:MovieClip = null;
         var _loc6_:TextField = null;
         var _loc5_:Array = array[index].list;
         var _loc3_:Array = [];
         var _loc4_:MovieClip = mainPanel.container;
         _loc4_.removeChildren();
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc1_ = _loc5_[_loc7_];
            _loc2_ = this.getMovieClip("makeItem");
            _loc6_ = this.createTextField(4,4,120,23);
            _loc6_.text = _loc1_.labelName;
            _loc2_.addChild(_loc6_);
            _loc2_.id = _loc1_.id;
            _loc4_.addChild(_loc2_);
            _loc3_.push(_loc2_);
            _loc7_++;
         }
         _loc4_.mcs = _loc3_;
         Unify.displayRank(_loc3_,1,0,5,0,0);
         if(tabbar)
         {
            tabbar.dispose();
            tabbar = null;
         }
         tabbar = this.getMcTabBar(_loc3_);
         tabbar.tabbarIndex = 0;
         updateRed();
      }

      protected function updateRed() : void
      {
         var _loc5_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:Sprite = null;
         var _loc4_:MovieClip = mainPanel.container;
         var _loc3_:Array = _loc4_.mcs;
         redContainer.removeChildren();
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc5_];
            if(JudgmentManager.getIns().equipIsMake_1(_loc2_.id))
            {
               _loc1_ = Unify.redSprite;
               _loc1_.x = _loc2_.x + 3;
               _loc1_.y = _loc2_.y + 3;
               redContainer.addChild(_loc1_);
            }
            _loc5_++;
         }
      }

      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.removePropBodyAll(propMessage);
         var _loc2_:MovieClip = tabbar.getMcButtonByIndex(tabbar.tabbarIndex).buttonmc;
         targetId = _loc2_.id;
         updateProp();
      }

      protected function updateProp() : void
      {
         var _loc12_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:ItemVo = null;
         var _loc4_:ConsumeVo = null;
         var _loc10_:int = 0;
         var _loc5_:SimpleButton = null;
         var _loc1_:String = null;
         var _loc11_:Object = null;
         var _loc9_:int = 0;
         var _loc8_:Object = null;
         var _loc6_:Object = RefineEquipManager.getIns().getMakeData(targetId);
         comVo = Unify.vo(targetId,"Compose");
         hasItem = true;
         _loc12_ = 0;
         while(_loc12_ < _loc6_.ids.length)
         {
            _loc2_ = int(_loc6_.ids[_loc12_]);
            _loc3_ = int(_loc6_.nums[_loc12_]);
            _loc7_ = new ItemVo(_loc2_,_loc3_);
            propMessage.propBodys[_loc12_].icon.visible = false;
            propMessage.propBodys[_loc12_].addPropByItemVo(_loc7_);
            if(_loc12_ > 0)
            {
               _loc4_ = Unify.getConsumeVo(_loc2_,_loc3_);
               propMessage.propBodys[_loc12_].addFenShu(_loc4_.numFormat,_loc4_.colorItem);
               _loc10_ = _loc4_.num - _loc4_.ownNum;
               targetIdNums[_loc12_] = {
                  "num":_loc10_,
                  "id":_loc2_
               };
               if(!_loc4_.hasItem)
               {
                  hasItem = false;
               }
               _loc5_ = mainPanel["btnGoGet" + _loc12_];
               _loc5_.visible = true;
               _loc5_.visible = Unify.vo(_loc2_,"PropExchange");
               if(_loc5_.visible && _loc10_ <= 0)
               {
                  _loc5_.visible = false;
               }
            }
            else
            {
               _loc1_ = "";
               _loc11_ = AttributeValue.getNameValuesRange(_loc7_);
               _loc9_ = 0;
               while(_loc9_ < _loc11_.length)
               {
                  _loc8_ = _loc11_[_loc9_];
                  _loc1_ += _loc8_.name + _loc8_.sign + _loc8_.num + "\n";
                  _loc9_++;
               }
               txtAttr.htmlText = TipsManager.align(_loc1_,"left");
            }
            _loc12_++;
         }
         this.addPropBodyEvent(propMessage);
         this.updateTxt();
      }

      private function addItemText(param1:ItemVo) : void
      {
         textItem.setData(param1);
      }

      override protected function removePropBodyAll(param1:PropMessage) : void
      {
         super.removePropBodyAll(param1);
         Unify.show(param1.array);
      }

      override protected function showProp() : void
      {
         updateProp();
      }

      override public function updateView() : void
      {
         updateProp();
         updateRed();
      }

      override public function get targetIdNum() : Object
      {
         return targetIdNums;
      }

      override public function get param() : Object
      {
         return {"composeId":comVo.id};
      }

      protected function updateTxt() : void
      {
      }

      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.abc.AttrManager;
import modules.basic.BasicView;
import org.moon.TextManager;

class TextItem extends BasicView
{

   private var values:Array = [];

   public function TextItem()
   {
      super();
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
         _loc2_++;
      }
      values.length = 0;
   }

   public function setData(param1:ItemVo) : void
   {
      var _loc5_:String = null;
      var _loc6_:Number = NaN;
      var _loc3_:Number = NaN;
      var _loc8_:TextField = null;
      var _loc7_:TextField = null;
      if(param1 == null)
      {
         removeTxt();
         return;
      }
      var _loc4_:IIterator = AttrManager.iterator;
      _loc4_.reset();
      var _loc10_:int = 0;
      var _loc9_:int = 22;
      removeTxt();
      var _loc2_:int = param1.id;
      while(_loc4_.hasNext())
      {
         _loc5_ = String(_loc4_.next());
         _loc6_ = Math.round(param1[_loc5_]);
         _loc3_ = param1.getLevelAdd(_loc5_);
         if(_loc6_ != 0 || _loc3_ != 0)
         {
            _loc8_ = TextManager.createTextField(0,30 + _loc10_++ * _loc9_,140,_loc9_,"left",14,6233605,false);
            _loc7_ = TextManager.createTextField(0,30,140,_loc9_,"left",14,16724736,false);
            _loc8_.text = AttrManager.attributeToName(_loc5_) + ": " + _loc6_;
            _loc7_.text = "+" + _loc3_;
            _loc7_.x = _loc8_.width;
            _loc7_.y = _loc8_.y;
            this.addChild(_loc8_);
            this.addChild(_loc7_);
            values.push(_loc8_);
         }
      }
   }

   public function getText(param1:Number) : TextField
   {
      return TextManager.createTextField(0,param1,290,22,"center",14,6233605,false);
   }
}
