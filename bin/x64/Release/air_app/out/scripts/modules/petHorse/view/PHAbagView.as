package modules.petHorse.view
{
   import com.ywxgame.face.IData;
   import com.ywxgame.face.IUpdate;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetItemVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.MenuManager;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class PHAbagView extends BasicViewNumPage implements IData, IUpdate
   {
      
      protected var mainSkillMessage:PropMessage;
      
      protected var passiveSkillMessage:PropMessage;
      
      protected var equipMessage:PropMessage;
      
      protected var petInfoVo:PetInfoVo;
      
      protected var param:Object;
      
      protected var itemVos:Array;
      
      protected var clickPropBody:PropBody;
      
      protected var aoyiSkill:PropBody;
      
      public function PHAbagView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "petHorse";
         onePageNum = 10;
         propMessage = createPropBodyMessage(3,310,onePageNum,5,7,6);
      }
      
      protected function createNumPage(param1:int) : void
      {
         createNumPageBar(param1,160,438);
      }
      
      protected function createMainSkill() : void
      {
         var _loc1_:int = 4;
         mainSkillMessage = createPropBodyMessage(3,39,_loc1_,_loc1_,7);
         aoyiSkill = mainSkillMessage.propBodys[_loc1_ - 1];
      }
      
      protected function createPassSkill() : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         var _loc1_:int = 10;
         passiveSkillMessage = createPropBodyMessage(3,145,_loc1_,_loc1_ >> 1,7);
         _loc3_ = 0;
         while(_loc3_ < _loc1_)
         {
            _loc2_ = passiveSkillMessage.propBodys[_loc3_];
            _loc2_.addIcon(getBitmap("lock"),10,10);
            _loc3_++;
         }
      }
      
      protected function createEquip() : void
      {
         var _loc4_:int = 0;
         var _loc3_:PropBody = null;
         var _loc2_:int = 4;
         equipMessage = createPropBodyMessage(8,176,_loc2_,_loc2_,26);
         var _loc1_:Array = ["armet","glove","armour","caliga"];
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = equipMessage.propBodys[_loc4_];
            _loc3_.data.part = _loc1_[_loc4_];
            if(_loc4_ == 0)
            {
               _loc3_.addEquipName("护盔");
            }
            else if(_loc4_ == 1)
            {
               _loc3_.addEquipName("爪套");
            }
            else if(_loc4_ == 2)
            {
               _loc3_.addEquipName("护甲");
            }
            else if(_loc4_ == 3)
            {
               _loc3_.addEquipName("蹄甲");
            }
            _loc4_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         petInfoVo = param1 as PetInfoVo;
         if(this.parent)
         {
            updateItem();
         }
      }
      
      public function updateItem() : void
      {
      }
      
      public function setBagData(param1:*) : void
      {
         itemVos = param1 as Array;
         if(propMessage)
         {
            createNumPage(itemVos.length);
         }
      }
      
      public function refreshBag() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemVo = null;
         _loc2_ = 0;
         while(_loc2_ < itemVos.length)
         {
            _loc1_ = itemVos[_loc2_];
            if(_loc1_.count <= 0)
            {
               itemVos.splice(_loc2_--,1);
            }
            _loc2_++;
         }
         updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         removePropBodyAll(propMessage);
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = _loc3_ + param1 * onePageNum;
            if(_loc2_ < itemVos.length)
            {
               propMessage.propBodys[_loc3_].addPropByItemVo(itemVos[_loc2_]);
            }
            _loc3_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         clickPropBody = param1.currentTarget as PropBody;
         if(clickPropBody.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(clickPropBody.prop,clickPropBody,tipType);
         }
         else if(clickPropBody.parent == propMessage)
         {
            TipsManager.getIns().removeTips();
            MenuManager.getIns().commonMenu(clickPropBody.prop,MaterialManager.getIns().getClass("menu_button_text"),[4]);
            MenuManager.getIns().backFunction = menuBackFunction;
         }
      }
      
      protected function menuBackFunction(param1:String) : void
      {
         var _loc2_:Prop = clickPropBody.prop;
         if(_loc2_.propType == 1707)
         {
            if(petItemVo.level == userVo.level)
            {
               CreateComponent.createAutoWarnBar("宠物已经满级",3,151);
               return;
            }
         }
         this.newDispatchEvent("event-click",{
            "type":param1,
            "id":_loc2_.ID,
            "entityId":petItemVo.entityId,
            "targetType":"pet"
         });
      }
      
      protected function get petItemVo() : PetItemVo
      {
         return petInfoVo.petItemVo;
      }
      
      private function getEntityId() : Object
      {
         return {"entityId":petItemVo.entityId};
      }
      
      public function getParam() : Object
      {
         param = getEntityId();
         return param;
      }
      
      public function getItemVoById(param1:Number) : ItemVo
      {
         var _loc2_:ItemVo = null;
         for each(_loc2_ in itemVos)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      override public function dispose() : void
      {
         if(mainSkillMessage)
         {
            removePropBodyAll(mainSkillMessage);
            mainSkillMessage.removeFromParent(true);
            mainSkillMessage = null;
         }
         if(passiveSkillMessage)
         {
            removePropBodyAll(passiveSkillMessage);
            passiveSkillMessage.removeFromParent(true);
            passiveSkillMessage = null;
         }
         if(equipMessage)
         {
            removePropBodyAll(equipMessage);
            equipMessage.removeFromParent(true);
            equipMessage = null;
         }
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            propMessage.removeFromParent(true);
            propMessage = null;
         }
      }
   }
}

