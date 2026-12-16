package modules.petQualityUp
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetItemVo;
   import models.vo.pet.PetQualityUpVo;
   import models.vo.pet.PetRecommendVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.petQualityUp.controller.SelectPetCmd;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class PetQualityUpModule extends BasicModule
   {
      
      private var btnHelp:SimpleButton;
      
      private var items:Array = [];
      
      private var txtTips:TextField;
      
      private var tipStr:String;
      
      private var pos:Array = [510,557];
      
      public function PetQualityUpModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         txtTips = this.createTextField(374,462,446,23);
         this.createItem();
         this.createProp();
         btnHelp = getBtn("btn_help");
         btnHelp.addEventListener("mouseOver",onOver);
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimple(ItemVoManager.getIns().getTipsContentById(373),btnHelp);
      }
      
      private function createProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         propMessage = this.createPropBodyMessage(pos[1],365,2,2,35);
         _loc2_ = 0;
         while(_loc2_ < propMessage.propBodys.length)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            _loc1_.addBg(getMovieClip("propbg"),-14,-14);
            _loc2_++;
         }
         propMessage.propBodys[1].visible = false;
         mainPanel.addChild(propMessage);
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:Array = [mainPanel["item_1"],mainPanel["item_2"]];
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = new Item(_loc1_[_loc3_]);
            _loc2_.newAddEventListener("event-click",onClick);
            items.push(_loc2_);
            _loc3_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         removePropBodyAll(propMessage);
         this.newDispatchEvent("event-click");
         this.checkNum();
      }
      
      private function checkNum() : void
      {
         var _loc1_:String = null;
         if(hasTwoPet)
         {
            _loc1_ = SelectPetCmd.p1Vo.petItemVo.userName == SelectPetCmd.p2Vo.petItemVo.userName ? "x2" : "x1";
            this.txtTips.text = tipStr + _loc1_;
         }
         else
         {
            this.txtTips.text = "";
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc6_:PetQualityUpVo = null;
         var _loc5_:Item = items[0];
         if(_loc5_.petVo == null)
         {
            _loc5_.setData(param1);
         }
         else
         {
            _loc5_ = items[1];
            if(_loc5_.petVo == null)
            {
               _loc5_.setData(param1);
            }
         }
         var _loc4_:int = int(items[0].petVo ? items[0].petVo.configVo.id : 0);
         var _loc3_:int = int(items[1].petVo ? items[1].petVo.configVo.id : 0);
         if(hasTwoPet)
         {
            _loc2_ = Unify.getIdValue(_loc4_,_loc3_);
            _loc6_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"PetQualityUp") as PetQualityUpVo;
            tipStr = _loc6_.describe;
            addProp(_loc6_);
         }
      }
      
      private function addProp(param1:PetQualityUpVo) : void
      {
         var _loc3_:PropBody = propMessage.propBodys[0];
         var _loc2_:int = param1.consume_subType;
         var _loc4_:int = param1.consume_count;
         if(SelectPetCmd.p1Pos == "FROM_MYSELF")
         {
            if(SelectPetCmd.p2Pos == "FROM_MYSELF")
            {
               _loc4_ *= 2;
               propMessage.x = pos[1];
               propMessage.propBodys[1].visible = false;
            }
            else if(SelectPetCmd.p2Pos == "FROM_SYSTEM")
            {
               propMessage.x = pos[0];
               propMessage.propBodys[1].visible = true;
               addSystemProp(items[1].petVo.petItemVo);
            }
            else if(SelectPetCmd.p2Pos == "FROM_PLAYER")
            {
               propMessage.x = pos[1];
               propMessage.propBodys[1].visible = false;
            }
         }
         else if(SelectPetCmd.p2Pos == "FROM_MYSELF")
         {
            if(SelectPetCmd.p1Pos == "FROM_MYSELF")
            {
               _loc4_ *= 2;
               propMessage.x = pos[1];
               propMessage.propBodys[1].visible = false;
            }
            else if(SelectPetCmd.p1Pos == "FROM_SYSTEM")
            {
               propMessage.x = pos[0];
               propMessage.propBodys[1].visible = true;
               addSystemProp(items[0].petVo.petItemVo);
            }
            else if(SelectPetCmd.p1Pos == "FROM_PLAYER")
            {
               propMessage.x = pos[1];
               propMessage.propBodys[1].visible = false;
            }
         }
         var _loc6_:ItemVo = new ItemVo();
         var _loc5_:ConsumeVo = ConsumeManager.getIns().getConsumeVoById(_loc2_,_loc4_);
         _loc6_.setItemIdNum(_loc2_,0);
         _loc3_.addPropByItemVo(_loc6_);
         _loc3_.addFenShu(_loc5_.numFormat,_loc5_.colorItem);
         addPropBodyEvent(propMessage);
         this.checkNum();
      }
      
      private function addSystemProp(param1:PetItemVo) : void
      {
         var _loc3_:PropBody = propMessage.propBodys[1];
         var _loc7_:String = param1.data.recommendId;
         var _loc8_:PetRecommendVo = ItemVoManager.getIns().getConfigVoById(_loc7_,"PetRecommend") as PetRecommendVo;
         var _loc2_:int = _loc8_.consume_subType;
         var _loc4_:int = _loc8_.consume_count;
         var _loc6_:ItemVo = new ItemVo();
         var _loc5_:ConsumeVo = ConsumeManager.getIns().getConsumeVoById(_loc2_,_loc4_);
         _loc6_.setItemIdNum(_loc2_,0);
         _loc3_.addPropByItemVo(_loc6_);
         _loc3_.addFenShu(_loc5_.numFormat,_loc5_.colorItem);
      }
      
      private function removePet(param1:Item) : void
      {
         param1.removePet();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(SelectPetCmd.p1Pos == "FROM_SYSTEM")
         {
            removePet(items[0]);
         }
         else if(SelectPetCmd.p2Pos == "FROM_SYSTEM")
         {
            removePet(items[1]);
         }
         if(SelectPetCmd.p1Pos == "FROM_PLAYER")
         {
            removePet(items[0]);
         }
         else if(SelectPetCmd.p2Pos == "FROM_PLAYER")
         {
            removePet(items[1]);
         }
         _loc1_ = 0;
         while(_loc1_ < items.length)
         {
            items[_loc1_].update();
            _loc1_++;
         }
         removePropBodyAll(propMessage);
      }
      
      public function get recommendSystemId() : String
      {
         var _loc1_:PetItemVo = recommendPlayerPetInfoVo.petItemVo;
         return _loc1_.id + "_" + _loc1_.sex + "_" + _loc1_.quality;
      }
      
      public function get petId() : int
      {
         var _loc1_:PetItemVo = recommendPlayerPetInfoVo.petItemVo;
         return _loc1_.id;
      }
      
      public function get recommendPlayerId() : String
      {
         var _loc1_:PetItemVo = recommendPlayerPetInfoVo.petItemVo;
         return _loc1_.id + "_" + (int(3 - _loc1_.sex)) + "_" + _loc1_.quality;
      }
      
      public function get recommendPlayerPetInfoVo() : PetInfoVo
      {
         var _loc1_:PetInfoVo = items[0].petVo;
         if(_loc1_ == null)
         {
            _loc1_ = items[1].petVo;
         }
         return _loc1_;
      }
      
      public function get hasTwoPet() : Boolean
      {
         return SelectPetCmd.p1Vo && SelectPetCmd.p2Vo;
      }
      
      public function get andSystemData() : Object
      {
         var _loc2_:String = null;
         var _loc1_:String = null;
         if(SelectPetCmd.p1Pos == "FROM_MYSELF")
         {
            _loc2_ = items[0].petVo.petItemVo.entityId;
            _loc1_ = items[1].petVo.petItemVo.data.recommendId;
         }
         else
         {
            _loc2_ = items[1].petVo.petItemVo.entityId;
            _loc1_ = items[0].petVo.petItemVo.data.recommendId;
         }
         return {
            "petEntityId":_loc2_,
            "recommendId":_loc1_
         };
      }
      
      public function get andMySelfData() : Object
      {
         var _loc2_:String = items[0].petVo.petItemVo.entityId;
         var _loc1_:String = items[1].petVo.petItemVo.entityId;
         return {
            "pet1EntityId":_loc2_,
            "pet2EntityId":_loc1_
         };
      }
      
      public function get andPlayerData() : Object
      {
         var _loc3_:Number = NaN;
         var _loc4_:String = null;
         var _loc5_:String = SelectPetCmd.playerRid;
         var _loc2_:PetItemVo = items[0].petVo.petItemVo;
         var _loc1_:PetItemVo = items[1].petVo.petItemVo;
         if(SelectPetCmd.p1Pos == "FROM_PLAYER")
         {
            _loc3_ = _loc2_.id;
            _loc4_ = _loc1_.entityId;
         }
         else if(SelectPetCmd.p2Pos == "FROM_PLAYER")
         {
            _loc3_ = _loc1_.id;
            _loc4_ = _loc2_.entityId;
         }
         return {
            "targetId":_loc5_,
            "targetPetId":_loc3_,
            "petEntityId":_loc4_
         };
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(isActivity)
         {
            btnHelp.removeEventListener("mouseOver",onOver);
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

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import models.vo.pet.PetInfoVo;
import modules.basic.BasicListItem;
import modules.petQualityUp.controller.SelectPetCmd;
import modules.utils.PetDisplay;
import org.moon.TipsManager;

class Item extends BasicListItem
{
   
   protected var bgIcon:MovieClip;
   
   protected var container:MovieClip;
   
   protected var sex:MovieClip;
   
   protected var star:MovieClip;
   
   protected var btn:SimpleButton;
   
   protected var petInfoVo:PetInfoVo;
   
   private var petDisplay:PetDisplay;
   
   private var petTip:MovieClip;
   
   private var isRight:Boolean;
   
   public function Item(param1:MovieClip)
   {
      super(null,0,0,null);
      this.mainPanel = param1;
      this.isRight = param1.name.split("_")[1] == "2";
      this.initView();
   }
   
   protected function initView() : void
   {
      btn = mainPanel["btn"];
      bgIcon = mainPanel["bgIcon"];
      container = mainPanel["container"];
      sex = mainPanel["sex"];
      star = mainPanel["star"];
      this.showHide(false);
      btn.addEventListener("click",onClick);
      petDisplay = new PetDisplay();
      container.addChild(petDisplay);
      petTip = mainPanel["petTip"];
      petTip.alpha = 0;
      petTip.addEventListener("mouseOver",onOver);
      if(this.isRight)
      {
         this.container.scaleX = -1;
         this.star.scaleX = -1;
      }
   }
   
   protected function onOver(param1:MouseEvent) : void
   {
      if(petInfoVo)
      {
         TipsManager.getIns().showPetTips(petInfoVo,petTip);
      }
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.removePet();
   }
   
   public function removePet() : void
   {
      this.petInfoVo = null;
      this.removeRole();
      if(isRight)
      {
         SelectPetCmd.removeData2();
      }
      else
      {
         SelectPetCmd.removeData1();
      }
      this.showHide(false);
      this.newDispatchEvent("event-click");
   }
   
   override public function setData(param1:Object) : void
   {
      petInfoVo = param1 as PetInfoVo;
      this.createRole();
      sex.gotoAndStop(petInfoVo.petItemVo.sex);
      star.gotoAndStop(petInfoVo.petItemVo.quality);
      this.showHide(true);
   }
   
   private function showHide(param1:Boolean) : void
   {
      sex.visible = param1;
      star.visible = param1;
      btn.visible = param1;
      bgIcon.visible = !param1;
   }
   
   public function update() : void
   {
      star.nextFrame();
      createRole();
   }
   
   private function removeRole() : void
   {
      petDisplay.removePet();
   }
   
   private function createRole() : void
   {
      if(petInfoVo)
      {
         petDisplay.create(petInfoVo);
      }
   }
   
   public function get petVo() : PetInfoVo
   {
      return petInfoVo;
   }
   
   override public function dispose() : void
   {
      if(btn)
      {
         btn.removeEventListener("click",onClick);
      }
   }
}
