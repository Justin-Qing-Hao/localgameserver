package modules.fairy.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.FairyManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.fairy.FairyHaloVo;
   import models.vo.fairy.FairyVo;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicView;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   
   public class FairyHaloView extends BasicView
   {
      
      private var txtManager:TextAttrManager;
      
      private var txtTrain1:TextField;
      
      private var txtTrain2:TextField;
      
      private var txtCurr:TextField;
      
      private var txtNext:TextField;
      
      private var txtName:TextField;
      
      private var fairyConfigVo:FairyVo;
      
      private var fairyItemVo:ItemVo;
      
      private var maxIcon:MovieClip;
      
      public function FairyHaloView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("haloPanel");
         super.render();
         maxIcon = this.getMc("maxIcon");
         maxIcon.visible = false;
         txtManager = new TextAttrManager(mainPanel);
         txtManager.fairyHalo();
         this.txtName = this.createTextField(610,324,150,25,"center",18);
         this.txtCurr = this.createTextField(551,377,82,23,"left");
         this.txtNext = this.createTextField(727,377,82,23,"left");
         this.txtTrain1 = this.createTextField(541,493,177,23,"left");
         this.txtTrain2 = this.createTextField(541,514,177,23,"left");
         this.createTitleText(605,123,152,"",648,"center",18,9132084);
         this.propMessage = this.createPropBodyMessage(585,430,3,3,8);
         this.update();
      }
      
      public function setData(param1:Object) : void
      {
         fairyConfigVo = param1.fairyVo;
         fairyItemVo = param1.itemVo;
         if(!propMessage)
         {
            return;
         }
         update();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc10_:FairyHaloVo = null;
         var _loc3_:FairyHaloVo = null;
         var _loc8_:ItemVo = null;
         var _loc12_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:Vector.<ConsumeVo> = undefined;
         var _loc11_:int = 0;
         var _loc4_:PropBody = null;
         var _loc6_:ConsumeVo = null;
         if(!propMessage)
         {
            return;
         }
         Unify.hide(propMessage.array);
         this.removePropBodyAll(propMessage);
         var _loc2_:Boolean = fairyConfigVo && fairyItemVo;
         buttonIsGray(this.getBtn("btn_upgrade"),!_loc2_);
         var _loc5_:int = 0;
         maxIcon.visible = false;
         if(fairyConfigVo)
         {
            _loc5_ = fairyItemVo ? fairyItemVo.haloLevel : 0;
            _loc1_ = fairyConfigVo.originalId;
            _loc10_ = Unify.vo(_loc1_ + "_" + _loc5_,"FairyHalo") as FairyHaloVo;
            _loc3_ = Unify.vo(_loc1_ + "_" + (_loc5_ + 1),"FairyHalo") as FairyHaloVo;
            if(_loc10_)
            {
               txtName.text = _loc10_.name + Unify.getLevelFormat(_loc5_);
               txtCurr.htmlText = this.getShowValue(_loc10_,_loc5_);
               if(_loc3_)
               {
                  _loc8_ = fairyItemVo ? fairyItemVo.train : null;
                  _loc12_ = _loc3_.trainMax;
                  _loc9_ = 0;
                  if(_loc8_)
                  {
                     _loc9_ = _loc8_.atk + _loc8_.critical + _loc8_.hit + _loc8_.lucky;
                  }
                  txtTrain1.htmlText = "需要培养总值：" + _loc12_;
                  txtTrain2.htmlText = "当前培养总值：" + (_loc9_ >= _loc12_ ? TipsManager.green("" + _loc9_) : TipsManager.red("" + _loc9_));
                  txtNext.htmlText = this.getShowValue(_loc3_,_loc5_ + 1);
                  _loc7_ = ConsumeManager.getIns().getShowValues(_loc3_);
                  _loc11_ = 0;
                  while(_loc11_ < _loc7_.length)
                  {
                     _loc4_ = propMessage.propBodys[_loc11_];
                     _loc6_ = _loc7_[_loc11_];
                     _loc4_.visible = true;
                     _loc4_.addPropByItemVo(new ItemVo(_loc6_.id,0));
                     _loc4_.addFenShu(_loc6_.numFormat,_loc6_.colorItem);
                     _loc11_++;
                  }
                  this.addPropBodyEvent(propMessage);
               }
               else
               {
                  txtNext.htmlText = this.getShowValue(_loc10_,_loc5_);
                  txtTrain1.htmlText = txtTrain2.htmlText = "";
                  maxIcon.visible = true;
               }
            }
            else
            {
               txtName.text = "未开放";
               txtCurr.text = txtNext.text = "";
               txtTrain1.htmlText = txtTrain2.htmlText = "";
               buttonIsGray(this.getBtn("btn_upgrade"),true);
            }
         }
         else
         {
            txtCurr.text = txtNext.text = "";
         }
         this.updateValue();
      }
      
      public function updateValue() : void
      {
         if(txtManager == null)
         {
            return;
         }
         var _loc2_:Object = FairyManager.getIns().getAllHaloValue();
         var _loc3_:Object = txtManager.cloneToObject();
         for(var _loc1_:String in _loc3_)
         {
            if(_loc1_ !== "name" && _loc3_[_loc1_] is TextField)
            {
               if(_loc2_.hasOwnProperty(_loc1_))
               {
                  _loc3_[_loc1_].text = _loc2_[_loc1_]["num"];
               }
               else
               {
                  _loc3_[_loc1_].text = 0;
               }
            }
         }
      }
      
      private function getShowValue(param1:FairyHaloVo, param2:int) : String
      {
         var _loc3_:int = FairyManager.getIns().getFairyHaloValue(param1.fairy,param2);
         return AttributeValue.attributeToName(param1.attributeT) + TipsManager.green("+" + _loc3_);
      }
      
      public function get param() : Object
      {
         return {"entityId":fairyItemVo.entityId};
      }
   }
}

