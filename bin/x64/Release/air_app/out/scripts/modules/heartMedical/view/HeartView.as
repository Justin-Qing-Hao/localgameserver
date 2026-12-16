package modules.heartMedical.view
{
   import com.ywxgame.face.IMoney;
   import com.ywxgame.face.IUpdate;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   
   public class HeartView extends BasicView implements IUpdate, IMoney
   {
      
      private var items:Vector.<Item>;
      
      private var txtMoney:TextField;
      
      public var index:int;
      
      public function HeartView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("heartPanel");
         initItem();
         txtMoney = createTextField(677,522,180,25,"center",18,6233605);
         updateMoney();
         super.render();
      }
      
      private function initItem() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         items = new Vector.<Item>();
         var _loc2_:Array = ItemVoManager.getIns().getConfigVosByKey("Heart");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = new Item(this,89,118 + _loc3_ * 65);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.setData(_loc2_[_loc3_]);
            items.push(_loc1_);
            _loc3_++;
         }
      }
      
      public function updateItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.updateItem();
            _loc2_++;
         }
         updateMoney();
      }
      
      public function updateMoney() : void
      {
         txtMoney.text = "灵魂：" + UserModelManager.getIns().getCurretPlayerInfo().spirit;
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Item = param1.currentTarget as Item;
         index = items.indexOf(_loc2_);
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      private function removeItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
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
            items.length = 0;
            items = null;
         }
      }
      
      public function checkIsMaxLevel() : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:Item = null;
         var _loc2_:int = 0;
         var _loc1_:int = 5;
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc3_ = items[_loc4_];
            if(_loc3_.level == _loc1_)
            {
               _loc2_++;
            }
            _loc4_++;
         }
         return items.length == _loc2_;
      }
      
      override public function dispose() : void
      {
         removeItem();
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.HeartMedicalManager;
import controllers.ClickRoleHead;
import flash.display.Sprite;
import flash.text.TextField;
import models.vo.module.HeartLevVo;
import models.vo.module.HeartVo;
import models.vo.module.ItemVoManager;
import modules.basic.BasicListItem;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicListItem
{
   
   private var mcBtn:McMoreButton;
   
   private var txtCurr:TextField;
   
   private var txtNext:TextField;
   
   private var txtConsume:TextField;
   
   private var heartVo:HeartVo;
   
   private var heartLevVo:HeartLevVo;
   
   private const txtNull:String = "------";
   
   public var level:int;
   
   public function Item(param1:Sprite, param2:Number, param3:Number)
   {
      super(param1,param2,param3);
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "heartMedical";
      mainPanel = addMovieClip("item_heart");
      mcBtn = createMcMoreButton("btn_submit");
      txtName = createTextField(42,22,42,24,"center",18,0);
      txtLevel = createTextField(104,22,62,24,"center",18,6233605);
      txtCurr = createTextField(178,22,168,24,"center",18,6233605);
      txtNext = createTextField(352,22,168,24,"center",18,6233605);
      txtConsume = createTextField(533,22,140,24,"center",18,6233605);
   }
   
   override public function updateItem() : void
   {
      update();
   }
   
   override public function setData(param1:Object) : void
   {
      heartVo = param1 as HeartVo;
      txtName.text = heartVo.name;
      update();
   }
   
   private function update() : void
   {
      var _loc2_:int = 0;
      HeartMedicalManager.getIns().setType(ClickRoleHead.index,1);
      if(HeartMedicalManager.getIns().data.hasOwnProperty(heartVo.id))
      {
         level = HeartMedicalManager.getIns().data[heartVo.id];
      }
      else
      {
         level = 0;
      }
      txtLevel.text = level + "级";
      mainPanel.icon.gotoAndStop(heartVo.id - 10000);
      var _loc1_:String = heartVo.id + "_" + level;
      if(ItemVoManager.getIns().hasConfigVoById(_loc1_,"HeartLev"))
      {
         heartLevVo = ItemVoManager.getIns().getConfigVoById(_loc1_,"HeartLev") as HeartLevVo;
         txtCurr.text = heartVo.describe + HeartMedicalManager.getIns().getLowValue(heartVo.id);
      }
      else
      {
         txtCurr.text = "------";
      }
      _loc1_ = heartVo.id + "_" + (int(level + 1));
      if(ItemVoManager.getIns().hasConfigVoById(_loc1_,"HeartLev"))
      {
         heartLevVo = ItemVoManager.getIns().getConfigVoById(_loc1_,"HeartLev") as HeartLevVo;
         _loc2_ = HeartMedicalManager.getIns().getLowValue(heartVo.id,1);
         _loc2_ = int(_loc2_ == 0 ? heartLevVo.attributeV : _loc2_);
         txtNext.text = heartVo.describe + _loc2_;
         txtConsume.text = "灵魂" + heartLevVo.consume_count;
      }
      else
      {
         txtNext.text = "------";
         txtConsume.text = "------";
      }
      Unify.show(mcBtn.buttonmc);
      if(txtCurr.text == "------")
      {
         mcBtn.currentPage = 0;
      }
      else if(txtNext.text == "------")
      {
         mcBtn.currentPage = 2;
      }
      else
      {
         mcBtn.currentPage = 1;
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:Object = {"heartId":heartVo.id};
      _loc2_.isOpen = txtNext.text == "------" ? true : false;
      this.newDispatchEvent("event-click",_loc2_);
   }
   
   override public function dispose() : void
   {
      mcBtn.dispose();
      mcBtn = null;
      txtName = null;
      txtLevel = null;
      txtCurr = null;
      txtNext = null;
      txtConsume = null;
      heartVo = null;
      heartLevVo = null;
      super.dispose();
   }
}
