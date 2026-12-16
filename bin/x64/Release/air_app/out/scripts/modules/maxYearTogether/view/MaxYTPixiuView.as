package modules.maxYearTogether.view
{
   import com.ywxgame.models.manager.MaxYearManager;
   import com.ywxgame.models.manager.ShareCountManager;
   import flash.text.TextField;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class MaxYTPixiuView extends BasicView
   {
      
      private var items:Array;
      
      protected var dungeonHelperId:int;
      
      protected var txtNum:TextField;
      
      protected var vo:ActivityVo;
      
      protected var index:int = 0;
      
      public function MaxYTPixiuView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemView = null;
         mainPanel = addMovieClipAt("piXiuPanel");
         super.render();
         items = [];
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = new ItemView(this.getMc("item" + _loc2_));
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         txtNum = createTextField(453,497,188,25,"center",16,16774879,true,4264963);
         this.setConfigVo();
      }
      
      protected function setConfigVo() : void
      {
         var _loc4_:int = 0;
         var _loc2_:ItemView = null;
         vo = Unify.vo(MaxYearManager.getIns().getChildId(3),"Activity");
         var _loc3_:Object = remainDungeonIdData;
         txtNum.text = "今日剩余挑战次数：" + _loc3_.remain;
         if(_loc3_.remain == 0)
         {
            txtNum.text = "花费" + ItemVoManager.getIns().getLevelConfigVo(_loc3_.id).consume_count + "点券可以再次挑战";
         }
         var _loc1_:Array = vo.itemId.split(",");
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            _loc2_ = items[_loc4_];
            _loc2_.updateProp(_loc1_[_loc4_].split(";"));
            _loc2_.updateBtn(_loc3_.remain);
            _loc4_++;
         }
      }
      
      protected function get remainDungeonIdData() : Object
      {
         var _loc1_:int = getDungeonId(index);
         var _loc2_:int = ShareCountManager.boxById(MaxYearManager.getIns().helpVo.dungeonTreasureShareId);
         return {
            "remain":_loc2_,
            "id":_loc1_
         };
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         index = int(param1.data);
         if(index == 1 && param1.currentTarget.isFight == false)
         {
            Unify.alert(0,MaxYearManager.getIns().helpVo.tips4);
            return;
         }
         var _loc2_:Object = remainDungeonIdData;
         this.newDispatchEvent("event-click",_loc2_);
      }
      
      protected function getDungeonId(param1:int) : int
      {
         return int(vo.dungeonId.split(";")[param1]);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemView = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.dispose();
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.ActivityManager;
import com.ywxgame.models.manager.MaxYearManager;
import com.ywxgame.models.manager.PetHorseManager;
import flash.display.MovieClip;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.pet.PetInfoVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.maxYearTogether.view.PetBagView;
import modules.utils.CreateComponent;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class ItemView extends BasicView
{
   
   private var txtDes:TextField;
   
   private var index:int = 0;
   
   private var addPet:MovieClip;
   
   private var btnFight:McMoreButton;
   
   private var petBagView:PetBagView;
   
   private var petIcon:Sprite;
   
   public var isFight:Boolean = false;
   
   public function ItemView(param1:MovieClip)
   {
      var _loc2_:String = null;
      var _loc3_:PetInfoVo = null;
      super();
      this.mainPanel = param1;
      this.index = Number(param1.name.split("item")[1]);
      this.getMc("lock").visible = this.index == 0;
      txtDes = this.createtTitleTextMultiline(72,128,178,44,"",0,15);
      this.addItem(txtDes);
      txtDes.text = this.index == 0 ? MaxYearManager.getIns().helpVo.tips1 : MaxYearManager.getIns().helpVo.tips2;
      addPet = this.getMc("addPet");
      addPet.gotoAndStop(this.index + 1);
      petIcon = new Sprite();
      petIcon.x = petIcon.y = 6;
      addPet.addChild(petIcon);
      if(this.index == 1)
      {
         addPet.buttonMode = true;
         addPet.addEventListener("click",onClick);
         petBagView = new PetBagView("maxYearTogether");
         petBagView.newAddEventListener("event-click",onChangePet);
         _loc2_ = ActivityManager.getIns().getDataOtherStateString(MaxYearManager.getIns().helpVo.activityId);
         _loc3_ = PetHorseManager.getIns().getPetInfoVoByEntityId(_loc2_);
         updatePet(_loc3_);
      }
      else
      {
         CreateComponent.getPetHeadByResourceId(petIcon,MaxYearManager.getIns().helpVo.resourceId);
      }
      btnFight = this.createMcMoreButton("btnFight");
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      this.mainPanel.parent.parent.parent.parent.addChild(petBagView);
   }
   
   private function updatePet(param1:PetInfoVo) : void
   {
      if(param1)
      {
         CreateComponent.getPetHeadByResourceId(petIcon,param1.resourceId);
         isFight = true;
      }
   }
   
   public function onChangePet(param1:MoonEvent) : void
   {
      var _loc2_:PetInfoVo = param1.data as PetInfoVo;
      updatePet(_loc2_);
      petBagView.removeFromParent();
      MaxYearManager.getIns().setPetFight(_loc2_.petItemVo.entityId);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",this.index);
   }
   
   public function updateProp(param1:Array) : void
   {
      var _loc3_:int = 0;
      var _loc2_:ItemVo = null;
      propMessage = this.createPropBodyMessage(75,25,param1.length,param1.length);
      this.addItem(propMessage);
      _loc3_ = 0;
      while(_loc3_ < param1.length)
      {
         _loc2_ = new ItemVo(param1[_loc3_],0);
         propMessage.propBodys[_loc3_].addPropByItemVo(_loc2_);
         _loc3_++;
      }
      addPropBodyEvent(propMessage);
   }
   
   public function updateBtn(param1:int) : void
   {
      btnFight.currentPage = param1 > 0 ? 0 : 1;
   }
   
   override public function dispose() : void
   {
      if(propMessage)
      {
         propMessage.removeFromParent(true);
         propMessage = null;
      }
      if(petBagView)
      {
         petBagView.removeFromParent(true);
         petBagView = null;
      }
      if(btnFight)
      {
         btnFight.dispose();
         btnFight = null;
      }
      super.dispose();
   }
}
