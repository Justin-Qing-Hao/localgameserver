package modules.wing.view.item
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.manager.WingManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class WingControl extends BasicView
   {
      
      private var btnUpdown:McMoreButton;
      
      private var btnUpgrade:McMoreButton;
      
      private var btnWash:SimpleButton;
      
      private var arrowBg:MovieClip;
      
      private var maxLevel:MovieClip;
      
      private var txtConsume:TextField;
      
      private var txtAdd:TextField;
      
      private var prev:Item;
      
      private var next:Item;
      
      private var wingVo:WingVo;
      
      private var wItemVo:ItemVo;
      
      private var consume_count:int;
      
      private var consume_id:int;
      
      private var taskId:int;
      
      public function WingControl(param1:MovieClip)
      {
         this.mainPanel = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         maxLevel = mainPanel["maxLevel"];
         maxLevel.visible = false;
         btnUpdown = createMcMoreButton("btnUpdown");
         btnUpgrade = createMcMoreButton("btnUpgrade");
         btnWash = getBtn("btnWash");
         btnWash.addEventListener("click",onClick);
         arrowBg = mainPanel["arrowBg"];
         txtConsume = this.createTextField(332,388,70,23);
         txtAdd = this.createTextField(313,303,121,25,"center",18,15553536);
         mainPanel.addChild(txtConsume);
         mainPanel.addChild(txtAdd);
         prev = new Item();
         next = new Item();
         prev.y = next.y = 356;
         prev.x = 201;
         next.x = 408;
         mainPanel.addChild(prev);
         mainPanel.addChild(next);
         propMessage = this.createPropBodyMessage(335,413,1);
         mainPanel.addChild(propMessage);
      }
      
      public function update(param1:WingVo) : void
      {
         this.wingVo = param1;
         consume_count = int(param1.consume_count);
         consume_id = int(param1.consume_subType);
         taskId = param1.taskId;
         wItemVo = WingManager.getIns().getWingItemVo(param1.originalWingId);
         var _loc3_:Array = [arrowBg,btnWash,btnUpdown.buttonmc,prev,next];
         if(wItemVo)
         {
            Unify.show(_loc3_);
            btnUpdown.currentPage = wItemVo.pos > 0 ? 1 : 0;
         }
         else
         {
            Unify.hide(_loc3_);
            btnUpdown.currentPage = 0;
         }
         var _loc2_:Boolean = wItemVo == null;
         btnUpgrade.currentPage = _loc2_ ? 0 : 1;
         txtConsume.text = _loc2_ ? "激活消耗" : "进阶消耗";
         imageIsGray(txtAdd,_loc2_);
         updateNext();
         updateProp();
      }
      
      private function updateNext() : void
      {
         var _loc1_:WingVo = null;
         var _loc2_:Array = null;
         btnUpgrade.buttonIsEnabled(true);
         if(wItemVo)
         {
            _loc1_ = WingManager.getIns().getWingVo(wItemVo.id,wItemVo.level + 1);
            _loc2_ = [arrowBg,prev,next,txtConsume,propMessage.propBodys[0]];
            if(_loc1_)
            {
               consume_count = int(_loc1_.consume_count);
               consume_id = int(_loc1_.consume_subType);
               taskId = _loc1_.taskId;
               Unify.show(_loc2_);
               prev.setData(wingVo);
               next.setData(_loc1_);
            }
            else
            {
               Unify.hide(_loc2_);
               btnUpgrade.buttonIsEnabled(false);
            }
            maxLevel.visible = _loc1_ == null;
         }
         else
         {
            Unify.show(txtConsume,btnUpgrade.buttonmc,propMessage.propBodys[0]);
            maxLevel.visible = false;
         }
      }
      
      protected function updateProp() : void
      {
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.setItemIdNum(consume_id,consume_count);
         removePropBodyAll(propMessage);
         propMessage.propBodys[0].addPropByItemVo(_loc2_);
         addPropBodyEvent(propMessage);
         var _loc1_:ConsumeVo = ConsumeManager.getIns().getConsumeVoById(consume_id,consume_count);
         propMessage.propBodys[0].addFenShu(_loc1_.numFormat,_loc1_.colorItem);
         this.txtAdd.text = "角色" + WingManager.getIns().getOneWingValue(wingVo);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc4_:String = null;
         var _loc3_:ConsumeVo = null;
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         if(_loc2_ == btnUpgrade)
         {
            if(TaskManager.getIns().taskIsCompleteById(taskId) == false)
            {
               _loc4_ = ItemVoManager.getIns().getTaskName(taskId);
               alert(0,ItemVoManager.getIns().getTipIdAndReplace(327,"num",_loc4_));
               return;
            }
            _loc3_ = ConsumeManager.getIns().getConsumeVoById(consume_id,consume_count);
            if(_loc3_.hasItem == false)
            {
               alert(0,"道具不足");
               return;
            }
            this.newDispatchEvent("event-click",{"wingId":wingVo.originalWingId},1);
         }
         else if(_loc2_.currentPage == 0)
         {
            this.newDispatchEvent("event-click",{"itemVo":wItemVo},2);
         }
         else
         {
            this.newDispatchEvent("event-click",{"itemVo":wItemVo},3);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(wItemVo.inlayInfo.length > 0)
         {
            this.newDispatchEvent("event-click",{"itemVo":wItemVo},5);
         }
         else
         {
            alert(322,"需要镶嵌羽毛才可洗炼");
         }
      }
      
      public function updateYuZhi() : void
      {
         this.updateProp();
      }
   }
}

import com.ywxgame.models.manager.WingManager;
import com.ywxgame.utils.ColorConst;
import flash.text.TextField;
import models.vo.wing.WingVo;
import modules.basic.BasicView;
import org.moon.TextManager;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtValue:TextField;
   
   public function Item()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      txtName = this.createTextField(0,0,119,23,"center",16,0);
      txtValue = TextManager.createTextMultiline(0,27,119,60);
      this.addChild(txtValue);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:WingVo = param1 as WingVo;
      txtName.text = _loc2_.name;
      var _loc4_:Array = ColorConst.strings();
      var _loc3_:Array = [WingManager.getIns().getOneWingValue(_loc2_),"可装羽毛：" + _loc2_.hole];
      txtValue.htmlText = TipsManager.align(TipsManager.selectColors(_loc3_,_loc4_,true),"center");
   }
}
