package modules.petHorse.view
{
   import modules.petEquip.PetEquipModule;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.PetConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.abc.ResistView;
   import modules.abc.TextAttrManager;
   import modules.utils.MaterialManager;
   import modules.utils.MenuManager;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class PHEquipView extends PHAbagView
   {
      
      private var txtNl:TextField;
      
      private var resist:ResistView;
      
      private var tm:TextAttrManager;
      
      private var refineItemVo:ItemVo;
      
      protected var btns:Vector.<McButton> = new Vector.<McButton>();
      
      public function PHEquipView()
      {
         super();
         this.setPosition(491,93);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("equipPanel");
         super.render();
         txtNl = createTextField(3,36,326,23,"left");
         resist = new ResistView(mainPanel);
         tm = new TextAttrManager(this);
         tm.createRect(3,36,140,182);
         tm.createRect(140,36,140,183);
         createEquip();
         mainPanel.btnPetSoul.addEventListener("click",openSoul);
      }
      
      private function openSoul(event:Object) : void
      {
         PetEquipModule.openSoul(this);
      }

      public function update() : void
      {
         updateEquip();
      }
      
      protected function removeEquipMessage(param1:PropMessage) : void
      {
         removePropBodyAll(equipMessage);
         for each(var _loc2_:McButton in btns)
         {
            _loc2_.data = null;
            _loc2_.newRemoveEventListener("event-up",onRefineHandler);
            _loc2_.newRemoveEventListener("event-over",onRefineHandler);
            this.removeChild(_loc2_.buttonmc);
            _loc2_.dispose();
            _loc2_ = null;
         }
         btns.length = 0;
      }
      
      private function updateEquip() : void
      {
         var _loc4_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc5_:int = 0;
         var _loc1_:PropBody = null;
         removeEquipMessage(equipMessage);
         var _loc3_:Equipment = petInfoVo.equipment;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.petEquip.length)
         {
            _loc2_ = _loc3_.petEquip[_loc4_];
            _loc5_ = 0;
            while(_loc5_ < equipMessage.propBodys.length)
            {
               _loc1_ = equipMessage.propBodys[_loc5_];
               if(_loc2_.part == _loc1_.data.part)
               {
                  _loc1_.addPropByItemVo(_loc2_);
                  _loc1_.icon.visible = false;
                  addRefineBtn(_loc1_,_loc2_);
               }
               _loc5_++;
            }
            _loc4_++;
         }
         addPropBodyEvent(equipMessage);
      }
      
      public function updateRefineEquips(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc3_:Vector.<ItemVo> = petInfoVo.petUserVo.equipments.petEquip;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            petInfoVo.petUserVo.equipments.removeItem(_loc2_);
            if(petInfoVo.horseUserVo)
            {
               petInfoVo.horseUserVo.equipments.removeItem(_loc2_);
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc2_ = param1[_loc4_];
            petInfoVo.petUserVo.equipments.addItem(_loc2_);
            if(petInfoVo.horseUserVo)
            {
               petInfoVo.horseUserVo.equipments.addItem(_loc2_);
            }
            _loc4_++;
         }
         updateEquip();
      }
      
      public function get equipments() : Array
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < equipMessage.propBodys.length)
         {
            _loc1_ = equipMessage.propBodys[_loc3_];
            if(_loc1_.prop)
            {
               _loc2_.push(_loc1_.prop.itemVo);
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      override public function updateItem() : void
      {
         super.updateItem();
         updateEquip();
         var _loc2_:int = 0;
         var _loc1_:String = "";
         var _loc3_:PetConfigVO = ItemVoManager.getIns().getConfigVoById(petInfoVo.petItemVo.id,"Pet") as PetConfigVO;
         if(_loc3_.type == 2)
         {
            _loc2_ = _loc3_.reduceEndurance;
         }
         else if(_loc3_.switchId > 0)
         {
            _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc3_.switchId,"Pet") as PetConfigVO;
            _loc2_ = _loc3_.reduceEndurance;
         }
         _loc2_ = 1600 / (_loc3_.reduceEndurance + petInfoVo.petItemVo.physical * 4);
         if(_loc3_.hetiId > 0)
         {
            _loc2_ = 88 - petInfoVo.petItemVo.physical * 5;
         }
         _loc1_ += "耐力消耗：" + _loc2_;
         _loc2_ = 10 + petInfoVo.petItemVo.physical;
         _loc1_ += "       耐力恢复：" + _loc2_;
         txtNl.text = _loc1_;
         resist.setData(petInfoVo.configVo);
         resist.addPetSkillResist(petInfoVo.petItemVo);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         clickPropBody = param1.currentTarget as PropBody;
         if(clickPropBody.prop && param1.type == "mouseOver")
         {
            if(clickPropBody.parent == equipMessage)
            {
               TipsManager.getIns().ShowPropTips(clickPropBody.prop,clickPropBody);
            }
            else
            {
               showTipsManager(clickPropBody);
            }
         }
         else if(clickPropBody.parent == propMessage)
         {
            TipsManager.getIns().removeTips();
            MenuManager.getIns().commonMenu(clickPropBody.prop,MaterialManager.getIns().getClass("menu_button_text"),[1]);
            MenuManager.getIns().backFunction = menuBackFunction;
         }
         else
         {
            this.newDispatchEvent("event-click",{
               "petEntityId":petItemVo.entityId,
               "itemVo":clickPropBody.prop.itemVo
            },"down");
         }
      }
      
      override protected function showTipsManager(param1:PropBody) : void
      {
         var _loc3_:ItemVo = null;
         var _loc6_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc5_:String = param1.prop.part;
         var _loc4_:Vector.<ItemVo> = petInfoVo.uservo.equipments.petEquip;
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc6_];
            if(_loc2_.part == _loc5_)
            {
               _loc3_ = _loc2_;
               break;
            }
            _loc6_++;
         }
         TipsManager.getIns().ShowPropTwoTips(param1.prop,param1,_loc3_);
      }
      
      override protected function menuBackFunction(param1:String) : void
      {
         var _loc2_:Prop = clickPropBody.prop;
         this.newDispatchEvent("event-click",{
            "petEntityId":petItemVo.entityId,
            "itemVo":_loc2_.itemVo
         },"up");
      }
      
      protected function addRefineBtn(param1:PropBody, param2:ItemVo) : void
      {
         var _loc3_:McButton = new McButton();
         var _loc4_:MovieClip = getMovieClip("btn_upgrade");
         _loc3_.buttonmc = _loc4_;
         _loc3_.addEvent();
         _loc3_.isButtonModel = true;
         _loc3_.newAddEventListener("event-up",onRefineHandler);
         _loc3_.newAddEventListener("event-over",onRefineHandler);
         _loc3_.data = param2;
         this.addChild(_loc4_);
         btns.push(_loc3_);
         _loc4_.x = equipMessage.x + param1.x + 36;
         _loc4_.y = equipMessage.y + param1.y + 35;
         trace(_loc4_.visible,_loc4_.parent);
      }
      
      protected function onRefineHandler(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         var _loc2_:McButton = param1.currentTarget as McButton;
         if(param1.type == "event-up")
         {
            refineItemVo = _loc2_.data as ItemVo;
            _loc3_ = {
               "itemVo":_loc2_.data,
               "itemVos":equipments
            };
            this.newDispatchEvent("event-click",_loc3_,"upgrade");
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "event-over")
         {
            TipsManager.getIns().showSimple(TipsManager.common("点击强化宠物装备"),_loc2_.buttonmc);
         }
      }
      
      override public function dispose() : void
      {
         if(tm)
         {
            tm.dispose();
            tm = null;
         }
         super.dispose();
      }
   }
}

