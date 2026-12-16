package modules.petHorse.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetEvolveVo;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetItemVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   
   public class PHSuperView extends BasicView
   {
      
      private var txtLevel:TextField;
      
      private var txtTrain:TextField;
      
      private var data:Object;
      
      private var vo:PetEvolveVo;
      
      private var item1:Item;
      
      private var item2:Item;
      
      public var tipStr:String = "";
      
      public function PHSuperView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("superEvolvePanel");
         super.render();
         this.propMessage = this.createPropBodyMessage(444,343);
         this.txtLevel = this.createTextField(349,177,222,23);
         this.txtTrain = this.createTextField(349,203,222,23);
         this.item1 = new Item(mainPanel["item1"]);
         this.item2 = new Item(mainPanel["item2"]);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:String = null;
         var _loc3_:String = null;
         var _loc8_:String = null;
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc6_:ConsumeVo = null;
         this.data = param1;
         var _loc10_:int = int(param1.petId);
         var _loc9_:PetInfoVo = PetHorseManager.getIns().getPetInfoVoByEntityId(param1.entityId);
         var _loc7_:PetItemVo = _loc9_.petItemVo;
         vo = ItemVoManager.getIns().getConfigVoByProperty("petId",_loc10_,"PetEvolve") as PetEvolveVo;
         tipStr = "";
         if(vo)
         {
            _loc5_ = "#ED5400";
            _loc3_ = "";
            _loc8_ = "";
            if(_loc7_.level < vo.evolveLevel)
            {
               _loc3_ = TipsManager.selectColor("（当前" + _loc9_.petItemVo.level + "级）",_loc5_);
               tipStr = "等级不足";
            }
            _loc4_ = _loc7_.fosterTotalValue;
            if(_loc4_ < vo.trainMax)
            {
               _loc8_ = TipsManager.selectColor("（当前" + _loc4_ + "）",_loc5_);
               tipStr = "总培养不足";
            }
            txtLevel.htmlText = "宠物等级达到" + vo.evolveLevel + "级" + _loc3_;
            txtTrain.htmlText = "天赋总培养达到" + vo.trainMax + _loc8_;
            this.item1.setData(Unify.vo(vo.petId),_loc7_);
            this.item2.setData(Unify.vo(vo.targetId),_loc7_);
            this.removePropBodyAll(propMessage);
            _loc2_ = this.propMessage.propBodys[0];
            _loc2_.addPropByItemVo(new ItemVo(Number(vo.consume_subType)));
            _loc6_ = ConsumeManager.getIns().getShowValues(vo)[0];
            _loc2_.addFenShu(_loc6_.numFormat,_loc6_.colorItem);
            this.addPropBodyEvent(propMessage);
            if(_loc6_.hasItem == false)
            {
               tipStr = "道具不足";
            }
         }
         else
         {
            if(_loc9_.configVo.superEvolve == 0)
            {
               alert(628);
            }
            else
            {
               alert(700);
            }
            this.removeFromParent();
         }
      }
      
      override public function dispose() : void
      {
         removeItem12(true);
         super.dispose();
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         this.removeItem12(false);
         super.removeFromParent(param1);
      }
      
      private function removeItem12(param1:Boolean) : void
      {
         if(this.item1)
         {
            this.item1.dispose();
         }
         if(this.item2)
         {
            this.item2.dispose();
         }
         if(param1)
         {
            this.item1 = null;
            this.item2 = null;
         }
      }
   }
}

import com.wdcgame.engine.managers.ManModelManager;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.UserVO;
import models.vo.pet.PetItemVo;
import modules.basic.BasicView;
import viewers.component.ManDisplay;

class Item extends BasicView
{
   
   protected var txtName:TextField;
   
   protected var container:MovieClip;
   
   protected var roleDisplay:ManDisplay;
   
   protected var pVo:PetItemVo;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.container = param1["container"];
      this.txtName = this.createTextField(46,2,142,25,"center",18);
      this.mainPanel.addChild(txtName);
   }
   
   public function setData(param1:Object, param2:PetItemVo) : void
   {
      this.txtName.text = param1.name;
      this.pVo = param2;
      this.createRole(param1.id);
   }
   
   private function removeRole() : void
   {
      if(roleDisplay)
      {
         container.removeChild(roleDisplay.gameObject);
         roleDisplay.Destroy();
         roleDisplay = null;
      }
   }
   
   private function createRole(param1:int) : void
   {
      removeRole();
      var _loc2_:UserVO = UserVO.buildFormConfigVo(ManModelManager.getIns().getManById(param1));
      _loc2_.sex = pVo.sex;
      roleDisplay = new ManDisplay(param1,_loc2_,0,0);
      container.addChild(roleDisplay.gameObject);
   }
   
   override public function dispose() : void
   {
      removeRole();
      super.dispose();
   }
}
