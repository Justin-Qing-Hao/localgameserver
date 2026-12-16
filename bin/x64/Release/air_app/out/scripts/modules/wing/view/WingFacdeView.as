package modules.wing.view
{
   import models.vo.module.ItemVoManager;
   import models.vo.wing.WingFacadeVo;
   import models.vo.wing.WingVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class WingFacdeView extends BasicViewNumPage
   {
      
      protected var wingFacadeVos:Array = [];
      
      protected var items:Array = [];
      
      protected var wingVo:WingVo;
      
      public function WingFacdeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("facdePanel");
         super.render();
         this.createItem();
         updateView();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         this.onePageNum = 4;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,555,116);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,param1.dataType);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:WingFacadeVo = null;
         if(wingVo != param1)
         {
            wingVo = param1 as WingVo;
            wingFacadeVos.length = 0;
            _loc3_ = 0;
            while(_loc3_ < wingVo.facadeId.length)
            {
               _loc2_ = ItemVoManager.getIns().getConfigVoById(wingVo.facadeId[_loc3_],"WingFacade") as WingFacadeVo;
               wingFacadeVos.push(_loc2_);
               _loc3_++;
            }
            updateView();
         }
         else
         {
            update();
         }
      }
      
      public function update() : void
      {
         updateViewer(recordPage);
      }
      
      private function updateView() : void
      {
         if(mainPanel && wingFacadeVos.length > 0)
         {
            total = wingFacadeVos.length;
            this.createNumPageBar(total,690,499);
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:WingFacadeVo = null;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc5_);
            if(_loc3_ < total)
            {
               _loc4_ = wingFacadeVos[_loc3_];
               _loc2_ = items[_loc5_];
               _loc2_.setData({
                  "facade":_loc4_,
                  "wing":wingVo
               });
               _loc2_.visible = true;
            }
            _loc5_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.WingManager;
import controllers.ClickRoleHead;
import flash.display.Sprite;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import models.vo.wing.WingFacadeVo;
import models.vo.wing.WingVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView implements IData
{
   
   private var txtName:TextField;
   
   private var txtProp:TextField;
   
   private var facadeVo:WingFacadeVo;
   
   private var wingVo:WingVo;
   
   private var mcBtn:McMoreButton;
   
   private var red:Sprite;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = addMovieClip("facadeItem");
      propMessage = this.createPropBodyMessage(16,17,1);
      txtName = this.createTextField(80,20,112,25,"left",18);
      txtProp = this.createTextField(80,50,112,21,"left",14);
      mcBtn = createMcMoreButton("btn");
      red = Unify.redSprite;
      red.visible = false;
      mcBtn.buttonmc.addChild(red);
   }
   
   public function setData(param1:Object) : void
   {
      facadeVo = param1.facade;
      wingVo = param1.wing;
      removePropBodyAll(propMessage);
      var _loc2_:ItemVo = new ItemVo(facadeVo.id,0);
      propMessage.propBodys[0].addPropByItemVo(_loc2_);
      this.addPropBodyEvent(propMessage);
      txtName.text = facadeVo.name;
      if(facadeVo.consume_subType > 0)
      {
         txtProp.text = ItemVoManager.getIns().getPropName(facadeVo.consume_subType) + "x" + facadeVo.consume_count;
      }
      checkUse();
      update();
   }
   
   public function update() : void
   {
      var _loc1_:Boolean = WingManager.getIns().wingFcadeActiveById(WingManager.getIns().currWingItemVo,facadeVo.id);
      red.visible = _loc1_;
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop && param1.type == "mouseOver")
      {
         TipsManager.getIns().showSimple("点击可预览翅膀外观",_loc2_);
      }
      else if(ClickRoleHead.userVo.equipments.wardRobeWing > 0)
      {
         alert(788);
      }
      else
      {
         this.newDispatchEvent("event-click",facadeVo,{"type":-1});
      }
   }
   
   private function checkUse() : void
   {
      var _loc2_:ItemVo = WingManager.getIns().getWingItemVo(facadeVo.wingId);
      mcBtn.isButtonModel = true;
      mcBtn.currentPage = 0;
      if(_loc2_)
      {
         for(var _loc1_:String in _loc2_.facades)
         {
            if(int(_loc1_) == facadeVo.id)
            {
               txtProp.text = "";
               mcBtn.currentPage = 1;
            }
         }
         if(_loc2_.wingFacade == facadeVo.id)
         {
            this.setUse();
         }
      }
      else if(wingVo.wingFacade == facadeVo.id)
      {
         this.setUse();
      }
   }
   
   private function setUse() : void
   {
      mcBtn.isButtonModel = false;
      mcBtn.buttonmc.gotoAndStop(7);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(mcBtn.currentPage == 1)
      {
         mcBtn.isButtonModel = false;
      }
      this.newDispatchEvent("event-click",facadeVo,{"type":mcBtn.currentPage});
   }
}
