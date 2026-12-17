package modules.petElf.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.pet.PetElfRefinePropVo;
   import models.vo.pet.PetElfRefineVo;
   import models.vo.pet.PetElfVo;
   import models.vo.players.ItemVo;
   import modules.utils.AttributeValue;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.sun.McProgressBar;
   
   public class PetElfStrongView extends PetElfBasiceView
   {
      
      protected var preload:McProgressBar;
      
      protected var currPropBody:PropBody;
      
      protected var light:MovieClip;
      
      protected var txtCurr:TextField;
      
      protected var txtNext:TextField;
      
      protected var txtExp:TextField;
      
      protected var selectItemId:int = -1;
      
      public function PetElfStrongView()
      {
         super();
      }
      
      override protected function initPanel() : void
      {
         this.mainPanel = this.addMovieClip("strongPanel",0);
         this.preload = this.getMcProgress(this.getMc("preload"));
         this.preload.value = 0;
         this.propMessage = this.createPropBodyMessage(0,0,4,1,0,159);
         this.targetBody = this.propMessage.propBodys[0];
         this.targetBody.setPosition(316,164);
         var _loc1_:Array = propMessage.getArrayByNum(1,3);
         Unify.displayRank(_loc1_,3,23,0,231,391);
         light = MaterialManager.getIns().getMovieClip("selectLight");
         light.stop();
         light.mouseEnabled = false;
         light.mouseChildren = false;
         txtCurr = this.createtTitleTextMultiline(170,270,160,140,"",0,14);
         txtNext = this.createtTitleTextMultiline(409,270,160,140,"",0,14);
         txtExp = this.createTextField(293,250,90,21,"center",14,16777215);
      }
      
      override protected function updateItem() : void
      {
         var _loc13_:Boolean = false;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:Number = NaN;
         var _loc5_:ItemVo = null;
         var _loc11_:PropBody = null;
         var _loc3_:ConsumeVo = null;
         var _loc4_:Array = Unify.vos("PetElfRefineProp");
         _loc9_ = 0;
         while(_loc9_ < _loc4_.length)
         {
            _loc7_ = _loc9_ + 1;
            _loc10_ = Number(_loc4_[_loc9_].id);
            _loc5_ = new ItemVo(_loc10_,0);
            _loc11_ = propMessage.propBodys[_loc7_];
            _loc11_.addPropByItemVo(_loc5_);
            if(_loc7_ === 1)
            {
               currPropBody = _loc11_;
            }
            _loc3_ = ConsumeManager.getIns().getConsumeVoById(_loc10_);
            _loc11_.addFenShu(_loc3_.numFormat,_loc3_.colorItem);
            if(_loc3_.hasItem && !_loc13_)
            {
               currPropBody = _loc11_;
               _loc13_ = true;
            }
            if(_loc11_.prop.ID === selectItemId && _loc3_.hasItem)
            {
               currPropBody = _loc11_;
            }
            _loc9_++;
         }
         this.addPropBodyEvent(propMessage);
         this.addChild(light);
         this.setParam();
         var _loc6_:PetElfVo = targetBody.prop.petElfVo;
         var _loc2_:int = targetBody.prop.itemVo.level;
         var _loc8_:int = _loc2_ + 1;
         var _loc12_:PetElfRefineVo = Unify.vo(_loc6_.refineType + "_" + _loc6_.quality + "_" + _loc2_,"PetElfRefine");
         var _loc1_:PetElfRefineVo = Unify.vo(_loc6_.refineType + "_" + _loc6_.quality + "_" + _loc8_,"PetElfRefine");
         if(_loc1_)
         {
            txtCurr.htmlText = this.getString(_loc12_.name,_loc6_,0);
            txtNext.htmlText = this.getString(_loc1_.name,_loc6_,1);
            preload.value = targetBody.prop.itemVo.exp / _loc12_.refineExp;
            txtExp.text = targetBody.prop.itemVo.exp + "/" + _loc12_.refineExp;
         }
         else
         {
            txtTip.htmlText = TextManager.size(Unify.tip(987),17);
         }
         Unify.hideShowNum([txtCurr,txtNext,txtExp,preload.progressmc],!!_loc1_);
      }
      
      protected function getString(param1:String, param2:PetElfVo, param3:int) : String
      {
         var _loc8_:int = 0;
         var _loc6_:Object = null;
         var _loc4_:String = "等级:" + param1 + "\n";
         var _loc5_:ItemVo = targetBody.prop.itemVo.clone;
         if(param3 === 1)
         {
            _loc5_.level += 1;
         }
         var _loc7_:ItemVo = Unify.getPetElfItemVo(param2,_loc5_.level);
         var _loc9_:Array = AttributeValue.getNameValues(_loc7_);
         _loc8_ = 0;
         while(_loc8_ < _loc9_.length)
         {
            _loc6_ = _loc9_[_loc8_];
            _loc4_ += _loc6_.name + _loc6_.sign + _loc6_.num + "\n";
            _loc8_++;
         }
         return TipsManager.align(_loc4_,"left");
      }
      
      override protected function removePropBodyAll(param1:PropMessage) : void
      {
         super.removePropBodyAll(param1);
         txtCurr.text = txtNext.text = txtTip.text = "";
         if(preload)
         {
            txtExp.text = "";
            preload.value = 0;
            this.contains(light) && this.removeChild(light);
         }
      }
      
      override protected function onClickPropHandler(param1:PropBody) : void
      {
         super.onClickPropHandler(param1);
         if(param1 != targetBody)
         {
            if(preload)
            {
               currPropBody = param1;
               selectItemId = currPropBody.prop.ID;
               this.setParam();
               this.newDispatchEvent("refineStone",null);
            }
         }
      }
      
      override protected function setParam() : void
      {
         light.x = currPropBody.x;
         light.y = currPropBody.y;
         var _loc1_:Number = currPropBody.prop.ID;
         _param.itemId = _loc1_;
         this.addPetEntityId();
         var _loc2_:PetElfRefinePropVo = Unify.vo(_loc1_,"PetElfRefineProp");
         txtTip.htmlText = TextManager.size(Unify.tip(983,_loc2_.refineExp.split(";")),17);
      }
      
      protected function addPetEntityId() : void
      {
         delete _param["petEntityId"];
         if(targetBody.prop.itemVo.data2)
         {
            _param["petEntityId"] = targetBody.prop.itemVo.data2;
         }
      }
   }
}

