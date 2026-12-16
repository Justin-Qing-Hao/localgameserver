package modules.growth.view.hankbook
{
   import flash.text.TextField;
   import models.vo.module.FashionVo;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   
   public class ABItemView extends BasicView
   {
      
      protected var txtName:TextField;
      
      protected var txtAttr:TextField;
      
      public function ABItemView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         this.mainPanel = this.addMovieClip("propItem");
         propMessage = this.createPropBodyMessage(30,30);
         txtName = this.createTextField(0,110,122,26,"center",16);
         txtAttr = this.createTextField(0,130,122,26,"center",16,0);
         tipType = "mall";
      }
      
      public function setData(param1:Number) : void
      {
         var _loc9_:Array = null;
         var _loc8_:int = 0;
         var _loc6_:Object = null;
         this.removePropBodyAll(propMessage);
         var _loc5_:ItemVo = new ItemVo(param1,0);
         var _loc4_:PropBody = propMessage.propBodys[0];
         _loc4_.addPropByItemVo(_loc5_);
         this.addPropBodyEvent(propMessage);
         txtName.text = propMessage.propBodys[0].prop.Name;
         var _loc7_:FashionVo = _loc4_.prop.fashionVo;
         if(_loc7_)
         {
            _loc7_ = Unify.vo(_loc5_.id,"Fashion");
            _loc5_.exp = _loc7_.fashionExp;
            setItemVoData(_loc5_,_loc7_.cloneToObject());
         }
         var _loc3_:MagicweaponVo = _loc4_.prop.magicweaponVo;
         if(_loc3_)
         {
            _loc3_ = Unify.vo(_loc5_.id,"Magicweapon");
            setItemVoData(_loc5_,_loc3_.cloneToObject());
            _loc5_.fiveElements = "";
         }
         var _loc2_:PropVo = _loc4_.prop.propVo;
         if(_loc2_)
         {
            _loc9_ = AttributeValue.getPropVoConfigValues(_loc5_.id);
            _loc8_ = 0;
            while(_loc8_ < _loc9_.length)
            {
               _loc6_ = _loc9_[_loc8_];
               if(_loc6_.name)
               {
                  if(_loc6_.num < 1)
                  {
                     _loc6_.num = _loc6_.num * 100 + "%";
                  }
                  txtAttr.text = _loc6_.name + "+" + _loc6_.num;
               }
               _loc8_++;
            }
         }
      }
      
      protected function setItemVoData(param1:ItemVo, param2:*) : void
      {
         for(var _loc3_:String in param2)
         {
            if(param1.hasOwnProperty(_loc3_))
            {
               param1[_loc3_] = param2[_loc3_];
            }
         }
      }
   }
}

