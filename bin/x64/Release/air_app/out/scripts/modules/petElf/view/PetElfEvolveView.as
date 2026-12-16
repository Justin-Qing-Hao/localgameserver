package modules.petElf.view
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import models.vo.pet.PetElfAdvanceVo;
   import models.vo.pet.PetElfRefineVo;
   import models.vo.pet.PetElfVo;
   import models.vo.players.ItemVo;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   
   public class PetElfEvolveView extends PetElfStrongView
   {
      
      private var prop23:Array;
      
      public var hasExp:Boolean;
      
      public function PetElfEvolveView()
      {
         super();
      }
      
      override protected function initPanel() : void
      {
         this.mainPanel = this.addMovieClip("evolvePanel",0);
         this.propMessage = this.createPropBodyMessage(0,0,4);
         targetBody = this.propMessage.propBodys[0];
         var _loc1_:Array = this.propMessage.getArrayByNum(0,1);
         Unify.displayRank(_loc1_,2,147,0,224,180);
         prop23 = this.propMessage.getArrayByNum(2,3);
         Unify.displayRank(prop23,2,30,0,270,394);
         txtCurr = this.createtTitleTextMultiline(182,276,160,140,"",0,14);
         txtNext = this.createtTitleTextMultiline(388,276,160,140,"",0,14);
      }
      
      override protected function updateItem() : void
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:PropBody = null;
         var _loc1_:ConsumeVo = null;
         var _loc5_:ItemVo = null;
         var _loc14_:IIterator = null;
         var _loc4_:Array = null;
         var _loc2_:ItemVo = null;
         var _loc9_:int = 0;
         var _loc15_:int = 0;
         hasExp = false;
         Unify.displayRank(prop23,2,30,0,270,394);
         txtTip.text = Unify.tip(984);
         var _loc12_:int = targetBody.prop.petElfVo.originalId;
         var _loc6_:PetElfAdvanceVo = Unify.vo(targetBody.prop.petElfVo.id,"PetElfAdvance");
         var _loc3_:Array = [_loc6_.targetId,_loc12_,_loc6_.subType];
         var _loc11_:Array = [0,_loc6_.petElfNum,_loc6_.count];
         var _loc13_:Array = ["","petElf","item"];
         delete _param["stuffs"];
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc8_ = int(_loc3_[_loc7_]);
            _loc10_ = propMessage.propBodys[_loc7_ + 1];
            _loc10_.addPropByItemVo(new ItemVo(_loc8_,0));
            switch(_loc7_)
            {
               case 2:
                  _loc1_ = ConsumeManager.getIns().getConsumeVoById(_loc8_,_loc11_[_loc7_],_loc13_[_loc7_]);
                  _loc10_.addFenShu(_loc1_.numFormat,_loc1_.colorItem);
                  break;
               case _loc10_.prop.itemVo.buildFromObject({
                  "id":_loc8_,
                  "part":"petElf"
               }),1:
                  if(_loc6_.petElfNum == 0)
                  {
                     _loc10_.x = 20000;
                     propMessage.propBodys[3].x = 314;
                     break;
                  }
                  _loc1_ = ConsumeManager.getIns().getConsumeVoById(_loc8_,_loc11_[_loc7_],_loc13_[_loc7_]);
                  _loc14_ = BagModelManager.getIns().petElfs.iterator;
                  _loc4_ = [];
                  _loc14_.reset();
                  while(_loc14_.hasNext())
                  {
                     _loc2_ = _loc14_.next() as ItemVo;
                     if(_loc2_.entityId != targetBody.prop.itemVo.entityId)
                     {
                        if(_loc2_.id === _loc8_)
                        {
                           _loc4_.push(_loc2_);
                           if(_loc2_.exp > 0)
                           {
                              hasExp = true;
                           }
                        }
                     }
                  }
                  _loc9_ = 0;
                  if(_loc4_.length > 0)
                  {
                     _param["stuffs"] = [];
                     Unify.arraySortByParams(_loc4_,["level","exp"]);
                     _loc15_ = 0;
                     while(_loc15_ < _loc4_.length)
                     {
                        _loc9_++;
                        if(_loc15_ < _loc4_.length && _loc15_ < _loc6_.petElfNum)
                        {
                           _loc5_ = _loc4_[_loc15_];
                           _param["stuffs"].push(_loc5_.entityId);
                           _loc10_.prop.itemVo.buildFromObject(_loc5_.cloneToObject());
                        }
                        _loc15_++;
                     }
                  }
                  ConsumeManager.getIns().renderNum(_loc1_,_loc9_,_loc1_.num);
                  ConsumeManager.getIns().renderColorItem(_loc1_,_loc1_.ownNum,_loc1_.num);
                  _loc10_.addFenShu(_loc1_.numFormat,_loc1_.colorItem);
            }
            _loc7_++;
         }
         this.addPropBodyEvent(propMessage);
         _loc10_ = propMessage.propBodys[1];
         txtCurr.htmlText = this.getString2(targetBody.prop);
         txtNext.htmlText = this.getString2(_loc10_.prop);
         this.addPetEntityId();
      }
      
      protected function getString2(param1:Prop) : String
      {
         var _loc8_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:PetElfVo = param1.petElfVo;
         var _loc3_:ItemVo = param1.itemVo.clone;
         var _loc7_:PetElfRefineVo = Unify.vo(_loc5_.refineType + "_" + _loc5_.quality + "_" + _loc3_.level,"PetElfRefine");
         var _loc2_:String = "等级:" + _loc7_.name + "\n";
         var _loc6_:ItemVo = Unify.getPetElfItemVo(_loc5_,_loc3_.level);
         var _loc9_:Array = AttributeValue.getNameValues(_loc6_);
         _loc8_ = 0;
         while(_loc8_ < _loc9_.length)
         {
            _loc4_ = _loc9_[_loc8_];
            _loc2_ += _loc4_.name + _loc4_.sign + _loc4_.num + "\n";
            _loc8_++;
         }
         return TipsManager.align(_loc2_,"left");
      }
      
      override public function serverToUpdate(param1:Object) : void
      {
         super.serverToUpdate(param1);
         this.viewToBag();
      }
   }
}

