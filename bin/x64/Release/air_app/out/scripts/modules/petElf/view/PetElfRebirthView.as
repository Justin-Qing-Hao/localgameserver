package modules.petElf.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetElfRefineVo;
   import models.vo.pet.PetElfVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   
   public class PetElfRebirthView extends PetElfBasiceView
   {
      
      private var txtConsume:TextField;
      
      public function PetElfRebirthView()
      {
         super();
      }
      
      override protected function initPanel() : void
      {
         this.mainPanel = this.addMovieClip("rebirthPanel",0);
         this.propMessage = this.createPropBodyMessage(0,0,11,1);
         this.targetBody = this.propMessage.propBodys[0];
         this.targetBody.setPosition(312,139);
         var _loc1_:Array = this.propMessage.getArrayByNum(1,10);
         Unify.displayRank(_loc1_,5,7,2,184,298);
         txtConsume = this.createTextField(140,432,410,25,"center",18,15553536);
      }
      
      override protected function updateItem() : void
      {
         var _loc6_:int = 0;
         txtTip.text = Unify.tip(985);
         var _loc10_:int = targetBody.prop.petElfVo.originalId;
         var _loc2_:PetElfVo = targetBody.prop.petElfVo;
         var _loc1_:int = targetBody.prop.itemVo.level;
         var _loc5_:int = _loc1_ + 1;
         var _loc14_:PetElfRefineVo = Unify.vo(_loc2_.refineType + "_" + _loc2_.quality + "_" + _loc1_,"PetElfRefine");
         var _loc8_:Array = _loc14_.rebirth_subType.split(",");
         var _loc12_:Array = _loc14_.rebirth_count.split(",");
         var _loc13_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc8_.length)
         {
            _loc13_.push("item");
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc14_.rebirth_petElfNum)
         {
            _loc8_.push(_loc10_);
            _loc12_.push(_loc14_.rebirth_petElfNum);
            _loc13_.push("petElf");
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc8_.length)
         {
            propMessage.propBodys[_loc6_ + 1].addPropByItemVo(new ItemVo(_loc8_[_loc6_],_loc12_[_loc6_]));
            propMessage.propBodys[_loc6_ + 1].prop.itemVo.buildFromObject({
               "id":_loc8_[_loc6_],
               "part":_loc13_[_loc6_]
            });
            _loc6_++;
         }
         this.addPropBodyEvent(propMessage);
         var _loc4_:Array = _loc14_.rebirthConsumePropNum.split(",");
         var _loc7_:int = int(_loc4_[0]);
         var _loc11_:String = ItemVoManager.getIns().getPropName(_loc7_);
         var _loc9_:String = _loc4_[1];
         var _loc3_:int = BagModelManager.getIns().getUseItemNumById(_loc7_);
         txtConsume.htmlText = TipsManager.green(Unify.tip(991,[_loc11_,_loc9_]) + "（拥有" + _loc3_ + "个）");
      }
      
      override protected function removePropBodyAll(param1:PropMessage) : void
      {
         super.removePropBodyAll(param1);
         txtConsume.text = "";
      }
      
      override public function serverToUpdate(param1:Object) : void
      {
         super.serverToUpdate(param1);
         this.viewToBag();
      }
   }
}

