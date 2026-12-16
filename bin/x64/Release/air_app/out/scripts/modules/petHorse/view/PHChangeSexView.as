package modules.petHorse.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetItemVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class PHChangeSexView extends BasicView
   {
      
      private var txtTitle:TextField;
      
      private var item1:Item;
      
      private var item2:Item;
      
      private var itemId:int;
      
      private var petInfoVo:PetInfoVo;
      
      public function PHChangeSexView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.itemId = CommonConfig.petSexChangePropId;
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("changeSexPanel");
         super.render();
         this.txtTitle = this.createTextField(274,130,412,26,"center",20);
         this.item1 = new Item(mainPanel["item1"]);
         this.item2 = new Item(mainPanel["item2"]);
         this.createProp();
      }
      
      private function createProp() : void
      {
         propMessage = this.createPropBodyMessage(444,343);
         var _loc1_:ItemVo = new ItemVo(itemId,0);
         propMessage.propBodys[0].addPropByItemVo(_loc1_);
         this.addPropBodyEvent(propMessage);
      }
      
      public function setData(param1:Object) : void
      {
         petInfoVo = PetHorseManager.getIns().getPetInfoVoByEntityId(param1.entityId);
         var _loc5_:PetItemVo = petInfoVo.petItemVo;
         var _loc2_:int = 770 + _loc5_.sex;
         var _loc4_:String = TipsManager.selectColor(_loc5_.petName,"#FF6600");
         txtTitle.htmlText = Unify.tip(_loc2_,_loc4_);
         this.item1.setData(petInfoVo);
         var _loc3_:PetInfoVo = PetHorseManager.getIns().getPetInfoVoClone(param1.entityId);
         _loc3_.petItemVo.sex = 3 - _loc5_.sex;
         this.item2.setData(_loc3_,1);
         var _loc6_:ConsumeVo = ConsumeManager.getIns().getConsumeVoById(itemId,1);
         propMessage.propBodys[0].addFenShu(_loc6_.numFormat,_loc6_.colorItem);
      }
      
      public function get data() : Object
      {
         return {"entityId":petInfoVo.petItemVo.entityId};
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(item1 && item1.petDisplay)
         {
            item1.petDisplay.removePet();
         }
         if(item2 && item2.petDisplay)
         {
            item2.petDisplay.removePet();
         }
      }
   }
}

import flash.display.MovieClip;
import models.vo.pet.PetInfoVo;
import modules.basic.BasicView;
import modules.utils.PetDisplay;

class Item extends BasicView
{
   
   protected var container:MovieClip;
   
   public var petDisplay:PetDisplay;
   
   protected var pVo:PetInfoVo;
   
   protected var sex:MovieClip;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.container = param1["container"];
      this.sex = param1["sex"];
      petDisplay = new PetDisplay();
      container.addChild(petDisplay);
   }
   
   public function setData(param1:PetInfoVo, param2:int = 0) : void
   {
      this.pVo = param1;
      this.createRole();
      this.sex.gotoAndStop(param1.petItemVo.sex);
      if(param2 != 0)
      {
         this.sex.x = 188;
      }
   }
   
   private function createRole() : void
   {
      petDisplay.create(pVo);
   }
}
