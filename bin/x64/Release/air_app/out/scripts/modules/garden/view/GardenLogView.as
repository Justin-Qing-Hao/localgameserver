package modules.garden.view
{
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class GardenLogView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var datas:Array;
      
      public function GardenLogView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("logPanel");
         super.render();
         onePageNum = 10;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,155,103);
         Unify.hide(items);
         createTitleText(157,505,178,"保留最近50条药园日志",0,"left",16,9724240);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         datas = param1.log;
         total = datas.length;
         createNumPageBar(total,470,490);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < datas.length)
            {
               _loc2_ = items[_loc4_];
               _loc2_.setData(datas[_loc3_]);
               _loc2_.visible = true;
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.GameData;
import models.managers.DateModelManager;
import models.vo.module.GardenPlantVo;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   private var txt:TextField;
   
   private var btnGo:SimpleButton;
   
   private var uid:String;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClipAt("logItem");
      txt = createTextField(9,7,541,25,"left",16);
      btnGo = getBtn("btnGo");
      btnGo.addEventListener("click",onClick);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"uid":uid});
   }
   
   public function setData(param1:Object) : void
   {
      var _loc6_:String = null;
      var _loc8_:Array = param1.split(" ");
      var _loc4_:String = DateModelManager.getIns().getFullDateTimeHz(_loc8_[0]);
      _loc4_ = _loc4_.split("年")[1];
      uid = _loc8_[1];
      var _loc5_:String = _loc8_[2];
      var _loc7_:int = int(_loc8_[3]);
      var _loc3_:String = _loc8_[4];
      var _loc2_:GardenPlantVo = ItemVoManager.getIns().getConfigVoById(_loc3_,"GardenPlant") as GardenPlantVo;
      if(Number(uid) == GameData.uid)
      {
         _loc5_ = "我";
         if(_loc7_ == 1)
         {
            _loc7_ = 10;
         }
      }
      _loc5_ = Unify.getSimpleString(_loc5_) + " ";
      _loc5_ = TipsManager.black(_loc5_);
      if(_loc2_)
      {
         switch(_loc7_)
         {
            case 0:
               _loc6_ = _loc5_ + _loc2_.logHisWater;
               break;
            case 1:
               _loc6_ = _loc5_ + _loc2_.logHisFerti;
               break;
            case 2:
               _loc6_ = _loc5_ + _loc2_.logMyReap;
               break;
            case 10:
               _loc6_ = _loc5_ + _loc2_.logMyFerti;
         }
      }
      txt.htmlText = _loc4_ + " " + _loc6_;
      btnGo.visible = Number(uid) != GameData.uid;
   }
   
   override public function dispose() : void
   {
      if(btnGo)
      {
         btnGo.removeEventListener("click",onClick);
         btnGo = null;
      }
   }
}
