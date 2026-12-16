package modules.heartMedical.view
{
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.HeartMedicalManager;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.MedicalVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class MedicalView extends BasicView implements IUpdate
   {
      
      public static var index:int;
      
      private var tabbar:McTabBar;
      
      private var items:Array;
      
      private var txtDes:TextField;
      
      private var tabbarIndex:int = 0;
      
      private var containers:Array = [];
      
      public function MedicalView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("medicalPanel");
         super.render();
         txtDes = createTextField(140,134,622,29,"left",18);
         initItem();
         tabbar = getMcTabBar(["btn_1","btn_2","btn_3","btn_4","btn_5","btn_6"],mainPanel);
         tabbar.tabbarIndex = tabbarIndex;
      }
      
      public function setTabbar(param1:int) : void
      {
         this.tabbarIndex = param1;
         if(tabbar)
         {
            tabbar.tabbarIndex = tabbarIndex;
         }
      }
      
      private function initItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < 10)
         {
            _loc1_ = new Item(this,0,0,int(_loc2_ + 1));
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,5,10,15,102,185);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setData(tabbar.tabbarIndex);
            _loc3_++;
         }
         MedicalView.index = tabbar.tabbarIndex + 1;
         mainPanel.icon.gotoAndStop(MedicalView.index);
         updateDes();
      }
      
      public function updateItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.updateItem();
               _loc2_++;
            }
            updateDes();
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      private function updateDes() : void
      {
         txtDes.htmlText = HeartMedicalManager.getIns().getTotalValue(10000 + MedicalView.index);
         this.checkTabbarRed();
      }
      
      private function checkTabbarRed() : void
      {
         var i:int;
         var c:Sprite;
         var checkMedical:* = function(param1:*):void
         {
            HeartMedicalManager.getIns().setType(param1,2);
            var _loc2_:Array = Unify.vos("Medical");
            var _loc4_:Object = HeartMedicalManager.getIns().data;
            var _loc3_:int = 0;
            for each(var _loc5_:MedicalVo in _loc2_)
            {
               _loc3_ = 0;
               if(_loc4_.hasOwnProperty(_loc5_.id))
               {
                  _loc3_ = int(_loc4_[_loc5_.id]);
               }
               if(_loc3_ < _loc5_.numMax)
               {
                  if(BagModelManager.getIns().getUseItemNumById(_loc5_.id))
                  {
                     i = _loc5_.heartId - 10001;
                     c = containers[i];
                     if(c.numChildren == 0)
                     {
                        c.addChild(Unify.redSprite);
                     }
                  }
               }
            }
         };
         if(tabbar.name != "tabbar")
         {
            tabbar.name = "tabbar";
            i = 0;
            while(i < tabbar.buttonmcs.length)
            {
               c = new Sprite();
               containers.push(c);
               tabbar.buttonmcs[i].addChild(c);
               i = i + 1;
            }
         }
         i = 0;
         while(i < containers.length)
         {
            c = containers[i];
            c.removeChildren();
            i = i + 1;
         }
         checkMedical(0);
         UserModelManager.getIns().playerUserVo2 ? checkMedical(1) : null;
      }
      
      override public function dispose() : void
      {
         tabbar = null;
         items = null;
         txtDes = null;
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.BagModelManager;
import com.ywxgame.models.manager.HeartMedicalManager;
import controllers.ClickRoleHead;
import flash.display.SimpleButton;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.HeartVo;
import models.vo.module.ItemVoManager;
import models.vo.module.MedicalVo;
import models.vo.players.ItemVo;
import modules.basic.BasicListItem;
import modules.heartMedical.view.MedicalView;
import modules.utils.CreateComponent;
import modules.utils.LayoutManager;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.TipsManager;
import org.moon.basic.BasicUI;
import org.moon.event.MoonEvent;

class Item extends BasicListItem
{
   
   private var attributes:Array = ["hpMax","mpMax","atk","phyDef","reHP","reMP"];
   
   private var vos:Array = ItemVoManager.getIns().getConfigVosByKey("Medical");
   
   private var mvo:MedicalVo;
   
   private var grade:int;
   
   private var btn:SimpleButton;
   
   private var txt:TextField;
   
   public function Item(param1:Sprite, param2:Number, param3:Number, param4:int)
   {
      grade = param4;
      super(param1,param2,param3);
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "heartMedical";
      mainPanel = addMovieClip("item_medical");
      propMessage = createPropBodyMessage(0,0,3);
      LayoutManager.displayCircle(propMessage.array,43,43,35,2 * 3.141592653589793,3.141592653589793 / 2);
      var _loc1_:Array = ["","一","二","三","四","五","六","七","八","九","十"];
      this.createTitleText(53,117,40,_loc1_[grade] + "品");
      this.txt = this.createTextField(36,146,76,20,"center",14);
   }
   
   override protected function createPropBodyMessage(param1:int = 0, param2:int = 0, param3:int = 1, param4:int = 0, param5:Number = 0, param6:Number = 0, param7:int = 0) : PropMessage
   {
      var _loc8_:PropMessage = new PropMessage(this.getClass("propBg"),param3,param4,param5,param6);
      this.addChild(_loc8_);
      _loc8_.x = param1;
      _loc8_.y = param2;
      return _loc8_;
   }
   
   override public function updateItem() : void
   {
      if(mvo != null)
      {
         showProp();
      }
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc4_:int = 0;
      var _loc3_:MedicalVo = null;
      var _loc2_:String = attributes[param1];
      propMessage.visible = false;
      mainPanel["unIcon"].visible = true;
      _loc4_ = 0;
      while(_loc4_ < vos.length)
      {
         _loc3_ = vos[_loc4_];
         if(_loc3_.attributeT1 == _loc2_ && _loc3_.grade == grade)
         {
            propMessage.visible = true;
            mainPanel["unIcon"].visible = false;
            mvo = _loc3_;
            showProp();
            break;
         }
         _loc4_++;
      }
      mainPanel["txtBg"].visible = !mainPanel["unIcon"].visible;
   }
   
   private function showProp() : void
   {
      var _loc3_:PropBody = null;
      var _loc7_:int = 0;
      var _loc6_:ItemVo = null;
      var _loc5_:Sprite = null;
      var _loc4_:Sprite = null;
      removePropBodyAll(propMessage);
      _loc7_ = 0;
      while(_loc7_ < propMessage.propBodys.length)
      {
         _loc3_ = propMessage.propBodys[_loc7_];
         _loc3_.visible = false;
         if(_loc3_.icon)
         {
            _loc3_.icon.removeEventListener("click",onClick);
            _loc3_.removeIcon();
         }
         _loc7_++;
      }
      HeartMedicalManager.getIns().setType(ClickRoleHead.index,2);
      var _loc2_:Object = HeartMedicalManager.getIns().data;
      var _loc1_:int = 0;
      if(_loc2_.hasOwnProperty(mvo.id))
      {
         _loc1_ = int(_loc2_[mvo.id]);
      }
      _loc7_ = 0;
      while(_loc7_ < mvo.numMax)
      {
         _loc3_ = propMessage.propBodys[_loc7_];
         _loc3_.visible = true;
         _loc3_.data = mvo;
         if(_loc7_ < _loc1_)
         {
            _loc6_ = new ItemVo();
            _loc6_.setItemIdNum(mvo.id,0);
            _loc3_.addPropByItemVo(_loc6_);
         }
         if(_loc7_ == _loc1_)
         {
            _loc5_ = new Sprite();
            btn = getSimpleButton("btn_add");
            _loc5_.addChild(btn);
            _loc5_.addEventListener("click",onClick);
            _loc3_.addIcon(_loc5_,13,13);
            if(BagModelManager.getIns().getUseItemNumById(mvo.id) > 0)
            {
               _loc4_ = BasicUI.getCircle(3,16711680,3,3);
               _loc5_.addChild(_loc4_);
            }
         }
         _loc7_++;
      }
      addPropBodyEvent(propMessage);
      this.updateText();
   }
   
   private function updateText() : void
   {
      var _loc2_:int = 0;
      var _loc3_:int = 0;
      var _loc1_:PropBody = null;
      if(mvo)
      {
         _loc2_ = 0;
         _loc3_ = 0;
         while(_loc3_ < propMessage.propBodys.length)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            if(_loc1_.prop)
            {
               _loc2_ += int(mvo.attributeV1);
            }
            _loc3_++;
         }
         this.txt.text = mvo.describe1.substr(4,3) + _loc2_;
      }
   }
   
   override protected function addPropBodyEvent(param1:PropMessage) : void
   {
      var _loc3_:int = 0;
      var _loc2_:int = int(param1.propBodys.length);
      _loc3_ = 0;
      while(_loc3_ < _loc2_)
      {
         param1.propBodys[_loc3_].addEvent();
         param1.propBodys[_loc3_].newAddEventListener("mouseOver",onMousePropHandler);
         _loc3_++;
      }
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(param1.type == "mouseOver")
      {
         if(_loc2_.prop == null)
         {
            TipsManager.getIns().showSimple(_loc2_.data.describe,_loc2_);
         }
         else
         {
            TipsManager.getIns().showSimple(_loc2_.data.describe1,_loc2_);
         }
      }
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc2_:HeartVo = null;
      var _loc3_:int = 10000 + MedicalView.index;
      if(HeartMedicalManager.getIns().hasFullHeartOne(_loc3_))
      {
         this.newDispatchEvent("event-click",{"medicalId":mvo.id});
      }
      else
      {
         _loc2_ = ItemVoManager.getIns().getConfigVoById(_loc3_,"Heart") as HeartVo;
         CreateComponent.createAutoWarnBar(_loc2_.name + "初级心法必须达到" + mvo.heartLev + "级才可服用丹药");
      }
   }
   
   override public function dispose() : void
   {
      attributes = null;
      vos = null;
      mvo = null;
      btn = null;
      super.dispose();
   }
}
