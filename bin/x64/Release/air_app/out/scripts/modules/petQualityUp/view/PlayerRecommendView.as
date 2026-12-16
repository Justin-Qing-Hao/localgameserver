package modules.petQualityUp.view
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.InputText;
   import org.moon.event.MoonEvent;
   
   public class PlayerRecommendView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var petVos:Array = [];
      
      private var txtTime:TextField;
      
      public var txtInput:InputText;
      
      public function PlayerRecommendView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("playerRecommendPanel");
         super.render();
         this.createItem();
         txtInput = new InputText(667,483,161,23,"none",16,16777215);
         txtInput.setOrigin("此处可输入推荐码",15848382);
         this.addChild(txtInput);
         txtTime = this.createTextField(523,484,26,23);
      }
      
      private function createItem() : void
      {
         var _loc1_:Item = null;
         var _loc2_:int = 0;
         onePageNum = 12;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(getMovieClip("listItem"));
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,10,10,98,142);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         petVos.length = 0;
         if(param1 is Array)
         {
            petVos = (param1 as Array).concat();
         }
         else
         {
            petVos.push(param1);
         }
         total = petVos.length;
         updateViewer(recordPage);
         this.updateBtn();
      }
      
      public function update() : void
      {
         this.updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.update(petVos[_loc3_]);
               _loc2_.visible = true;
            }
            _loc4_++;
         }
      }
      
      public function updateBtn() : void
      {
         var btn:SimpleButton;
         var time:ITime;
         var onTime:*;
         if(txtTime)
         {
            txtTime.text = "";
            btn = this.getBtn("btn_change");
            time = TimeFactory.getIns().getContentTime("getRecommend");
            if(time && time.time > 0)
            {
               onTime = function(param1:Object):void
               {
                  txtTime.text = "" + param1.value;
                  if(param1.value == 0)
                  {
                     txtTime.text = "";
                     buttonIsGray(btn,false);
                  }
               };
               txtTime.text = "" + time.time;
               this.buttonIsGray(btn,true);
               time.setBackFunction(onTime);
               time.start();
            }
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(isActivity)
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

import com.ywxgame.models.manager.PetHorseManager;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import models.vo.module.ItemVoManager;
import models.vo.pet.PetInfoVo;
import models.vo.pet.PetItemVo;
import models.vo.pet.PetQualityUpVo;
import modules.petQualityUp.controller.SelectPetCmd;
import modules.petQualityUp.view.PetItem;
import modules.utils.CreateComponent;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class Item extends PetItem
{
   
   public var cond:Object;
   
   public var password:String;
   
   public var data:Object;
   
   public function Item(param1:MovieClip)
   {
      super(param1);
      icon.gotoAndStop(1);
   }
   
   public function update(param1:Object) : void
   {
      this.data = param1;
      var _loc3_:PetInfoVo = PetHorseManager.getIns().getPetInfoVoByData(param1.pet);
      setData(_loc3_);
      cond = param1.cond;
      password = cond.password;
      btn.currentPage = 1;
      btn.buttonIsEnabled(true);
      var _loc2_:PetItemVo = SelectPetCmd.myPetInfoVo.petItemVo;
      if(cond.physical > _loc2_.physical)
      {
         btn.buttonIsEnabled(false);
      }
      else if(cond.bone > _loc2_.bone)
      {
         btn.buttonIsEnabled(false);
      }
      else if(cond.capacity > _loc2_.capacity)
      {
         btn.buttonIsEnabled(false);
      }
      else if(cond.hpQualification > _loc2_.hpQualification)
      {
         btn.buttonIsEnabled(false);
      }
      else if(cond.reHpQualification > _loc2_.reHpQualification)
      {
         btn.buttonIsEnabled(false);
      }
      else if(cond.atkQualification > _loc2_.atkQualification)
      {
         btn.buttonIsEnabled(false);
      }
      else if(cond.defQualification > _loc2_.defQualification)
      {
         btn.buttonIsEnabled(false);
      }
      setBut();
   }
   
   private function setBut() : void
   {
      var _loc2_:PetInfoVo = SelectPetCmd.p1Vo == null ? SelectPetCmd.p2Vo : SelectPetCmd.p1Vo;
      var _loc1_:String = Unify.getIdValue(_loc2_.petItemVo.id,petItemVo.id);
      var _loc3_:Boolean = ItemVoManager.getIns().hasConfigVoById(_loc1_,"PetQualityUp");
      if(_loc3_)
      {
         petup = ItemVoManager.getIns().getConfigVoById(_loc1_,"PetQualityUp") as PetQualityUpVo;
      }
      btn.buttonIsEnabled(_loc3_);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(password == "")
      {
         this.sendMessage();
      }
      else
      {
         this.inputPassword();
      }
   }
   
   private function inputPassword() : void
   {
      CreateComponent.createPassword("与该灵宠配对转生需输入密码 ?").backFunction = (function():*
      {
         var back:Function;
         return back = function(param1:String):void
         {
            if(password == param1)
            {
               sendMessage();
            }
            else
            {
               alert(0,"密码错误");
            }
         };
      })();
   }
   
   override protected function onOver(param1:MouseEvent) : void
   {
      TipsManager.getIns().showPetTwoTips(petInfoVo,SelectPetCmd.myPetInfoVo,cond,container);
   }
   
   private function sendMessage() : void
   {
      SelectPetCmd.playerRid = data.pet.rid;
      this.newDispatchEvent("event-click",petInfoVo);
   }
}
