package modules.garden.view
{
   import modules.basic.BasicViewNumPageArrow;
   import modules.union.view.utils.UnionSeekView;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class GardenListView extends BasicViewNumPageArrow
   {
      
      private var seekView:UnionSeekView;
      
      private var seekMans:Array;
      
      private var totalMans:Array;
      
      public function GardenListView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("listPanel");
         super.render();
         onePageNum = 8;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,2,2,348,95);
         Unify.hide(items);
         createMcNumberBar(382,499);
         seekView = new UnionSeekView(mainPanel["seekPanel"]);
         seekView.newAddEventListener("event-click",onSeek);
      }
      
      private function onSeek(param1:MoonEvent) : void
      {
         var _loc2_:Array = null;
         if(param1.dataType == "SHOW_ONE_LIST")
         {
            _loc2_ = seekView.seek(String(param1.data),totalMans);
            if(_loc2_.length <= 0)
            {
               alert(0,"找不到该人员");
               return;
            }
            lists = _loc2_;
         }
         else
         {
            if(lists == totalMans)
            {
               alert(0,"已经显示全部了");
               return;
            }
            lists = totalMans;
         }
         showList();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         TipsManager.getIns().removeTips();
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         totalMans = param1.data;
         _loc3_ = 0;
         while(_loc3_ < totalMans.length)
         {
            _loc2_ = totalMans[_loc3_];
            _loc2_["sort"] = _loc2_.plant.length;
            _loc3_++;
         }
         Unify.arraySortByParam(totalMans,"sort",true);
         lists = totalMans;
         showList();
      }
      
      private function showList() : void
      {
         total = lists.length;
         var _loc1_:int = Math.ceil(total / onePageNum);
         mcNumberBar.totalPage = _loc1_ == 0 ? 1 : _loc1_;
         mcNumberBar.reset();
      }
      
      public function get hasData() : Boolean
      {
         return totalMans != null;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.GardenPlantVo;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.ManHead;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.basic.BasicUI;

class Item extends BasicView implements IData
{
   
   private var txt:TextField;
   
   private var btnGo:SimpleButton;
   
   private var head:ManHead;
   
   private var data:Object;
   
   private var plant:Array;
   
   private var plantIcon:MovieClip;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClipAt("listItem");
      txt = createTextField(55,13,113,23,"left",16);
      btnGo = getBtn("btnGo");
      plantIcon = mainPanel["plantIcon"];
      setNoMouseEvent(plantIcon);
      createHead();
      btnGo.addEventListener("click",onClick);
      btnGo.addEventListener("mouseOver",onOver);
   }
   
   protected function onOver(param1:MouseEvent) : void
   {
      var _loc5_:int = 0;
      var _loc8_:int = 0;
      var _loc10_:int = 0;
      var _loc12_:int = 0;
      var _loc6_:GardenPlantVo = null;
      var _loc9_:int = 0;
      var _loc3_:String = null;
      var _loc7_:int = 347;
      if(plantIcon.visible)
      {
         _loc7_ = 348;
      }
      var _loc13_:String = ItemVoManager.getIns().getTipsContentById(_loc7_);
      var _loc2_:int = 4;
      var _loc11_:Array = ["种子期","成长期","成长期","成长期","成熟期"];
      var _loc4_:Array = ["#949494","#5774A5","#5774A5","#5774A5","#3170C5"];
      var _loc14_:Array = this.data.times;
      _loc5_ = 0;
      while(_loc5_ < plant.length)
      {
         _loc8_ = int(plant[_loc5_]);
         _loc10_ = Unify.getRemainTime(_loc14_[_loc5_][0]);
         _loc12_ = int(_loc14_[_loc5_][1]);
         _loc6_ = ItemVoManager.getIns().getConfigVoById(_loc8_,"GardenPlant") as GardenPlantVo;
         _loc9_ = Math.floor(_loc2_ - _loc10_ / _loc12_ * _loc2_);
         _loc9_ = _loc9_ < 0 ? 0 : _loc9_;
         _loc3_ = TipsManager.selectColor("（" + _loc11_[_loc9_] + "）",_loc4_[_loc9_]);
         _loc13_ += "\n" + _loc6_.name + _loc3_;
         _loc5_++;
      }
      TipsManager.getIns().showSimple(_loc13_,btnGo);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"uid":data.uid});
   }
   
   private function createHead() : void
   {
      head = new ManHead();
      head.size = 36;
      head.x = 15;
      head.y = 6;
      head.scaleX = head.scaleY = 0.6;
      mask = BasicUI.getCircle(18,0,head.x + 18,head.y + 18);
      this.addChild(mask);
      this.addChild(head);
      head.mask = mask;
      setNoMouseEvent(head);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:String = null;
      var _loc2_:int = 0;
      this.data = param1;
      plant = param1.plant || [];
      txt.text = Unify.getSimpleString(param1.name == "" ? Unify.noName : param1.name);
      plantIcon.visible = param1.soil > 0;
      if(param1.charId)
      {
         CreateComponent.getRoleHead(head,param1.charId);
      }
      else
      {
         _loc3_ = String(param1.uid);
         _loc2_ = Number(_loc3_.substr(_loc3_.length - 1,1)) % 6;
         CreateComponent.getRoleHead(head,2001 + _loc2_);
      }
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
