package modules.mall.view
{
   import com.ywxgame.models.manager.ShopMallManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import localfix.MallDisplay;
   import models.managers.DateModelManager;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.mall.iface.IBuy;
   import modules.mall.utils.MallConst;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   
   public class BuyBasic extends BasicView implements IBuy
   {
      
      protected var txtName:TextField;
      
      protected var txtOldPrice:TextField;
      
      protected var txtNewPrice:TextField;
      
      protected var txtTime:TextField;
      
      protected var txtLabel:TextField;
      
      protected var txtLimitCount:TextField;
      
      protected var timeBg:MovieClip;
      
      protected var shopLabel:MovieClip;
      
      protected var vo:MallVo;
      
      protected var propBody:PropBody;
      
      protected var propMessageZp:PropMessage;
      
      protected var numLimit:int;
      
      protected var line:MovieClip;
      
      public function BuyBasic()
      {
         this.moduleName = MallConst.moduleName;
         super();
      }
      
      override protected function initialization() : void
      {
         createBackground();
         createText();
         createProp();
         shopLabel = MaterialManager.getIns().getMovieClip("shopLabel");
         mainPanel.addChild(shopLabel);
         timeBg = mainPanel["timeBg"];
      }
      
      public function setBuyData(param1:Object) : void
      {
         numLimit = 1;
         vo = param1 as MallVo;
         updateView();
      }
      
      protected function updateView() : void
      {
         var _loc4_:Number = NaN;
         var _loc8_:FashionVo = null;
         var _loc7_:Object = null;
         var _loc2_:int = vo.label == 0 ? 10 : vo.label;
         shopLabel.gotoAndStop(_loc2_);
         shopLabel.visible = vo.label != 0;
         if(txtLabel)
         {
            if(shopLabel.contains(txtLabel))
            {
               shopLabel.removeChild(txtLabel);
            }
            txtLabel = null;
         }
         if(vo.discount > 0)
         {
            txtLabel = TextManager.createTextField(5,2,13,20,"center",14,16777215);
            txtLabel.text = String(vo.discount);
            shopLabel.addChild(txtLabel);
         }
         txtName.text = vo.name;
         var _loc5_:String = DateModelManager.getIns().getTimeString(vo.underTime);
         if(_loc5_ != "-1")
         {
            if(timeBg)
            {
               Unify.show(timeBg,txtTime);
            }
            txtTime.text = _loc5_ + "后下架";
         }
         else if(timeBg)
         {
            Unify.hide(timeBg,txtTime);
         }
         var _loc6_:ItemVo = new ItemVo();
         var _loc1_:Number = 0;
         if(vo.sell_type == "coin")
         {
            _loc1_ = int(vo.sell_count);
            _loc4_ = ItemVoManager.getIns().getPropIdByCoinType(vo.sell_subType);
         }
         else
         {
            _loc4_ = int(vo.sell_subType);
         }
         _loc6_.setItemIdNum(_loc4_,_loc1_);
         MallDisplay.prepare(vo,_loc6_,txtName,this);
         propBody = propMessage.propBodys[0];
         propBody.addPropByItemVo(_loc6_);
         propBody.prop.data.YB = vo.originalPrice > 0 ? vo.originalPrice : vo.consume_count;
         addPropBodyEvent(propMessage);
         if(vo.sell_type == "fashion")
         {
            _loc8_ = ItemVoManager.getIns().getConfigVoById(_loc6_.id,"Fashion") as FashionVo;
            _loc7_ = _loc8_.cloneToObject();
            _loc6_.exp = _loc8_.fashionExp;
            for(var _loc3_:String in _loc7_)
            {
               if(_loc6_.hasOwnProperty(_loc3_))
               {
                  if(int(_loc7_[_loc3_]) > 0)
                  {
                     _loc6_[_loc3_] = _loc7_[_loc3_];
                  }
               }
            }
         }
         tipType = "mall";
         this.addChild(shopLabel);
         updateLimit();
         btnBuy.addEventListener("click",onClick);
         this.checkZengPin();
         MallDisplay.decorate(propBody,vo);
      }
      
      private function checkZengPin() : void
      {
         var _loc1_:PropBody = null;
         var _loc2_:MovieClip = null;
         this.removeZp();
         propBody.scaleX = propBody.scaleY = 1;
         propBody.y = 0;
         if(vo.song_subType)
         {
            propBody.y = -7;
            propBody.scaleX = propBody.scaleY = 0.8;
            propMessageZp = createPropBodyMessage(13,53);
            _loc1_ = propMessageZp.propBodys[0];
            _loc1_.addPropByItemVo(new ItemVo(Number(vo.song_subType),Number(vo.song_count)));
            this.addPropBodyEvent(propMessageZp);
            _loc2_ = MaterialManager.getIns().getMovieClip("shopLabel");
            _loc2_.gotoAndStop(9);
            _loc1_.addIcon(_loc2_,-13,0);
         }
      }
      
      public function updateLimit() : void
      {
         var _loc1_:String = null;
         if(txtLimitCount)
         {
            if(shopLabel.contains(txtLimitCount))
            {
               shopLabel.removeChild(txtLimitCount);
            }
            txtLimitCount = null;
         }
         if(vo)
         {
            if(ShopMallManager.getIns().isLimit(vo))
            {
               numLimit = ShopMallManager.getIns().getLimitCount(vo);
               numLimit -= ShopMallManager.getIns().getMallLimitNumById(vo.id);
               txtLimitCount = createTextField(1,30,19,18,"center",13,16777215);
               shopLabel.addChild(txtLimitCount);
               txtLimitCount.text = "" + numLimit;
            }
            _loc1_ = ShopMallManager.getIns().isCanBuy(vo,false);
            if(_loc1_ == "noBuy")
            {
               shopLabel.visible = true;
               shopLabel.gotoAndStop(10);
               if(txtLabel)
               {
                  txtLabel.text = "";
               }
               if(txtLimitCount)
               {
                  txtLimitCount.text = "";
               }
            }
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(numLimit > 0)
         {
            this.newDispatchEvent("event-click",{
               "count":1,
               "vo":vo
            });
         }
         else
         {
            alert(146);
         }
      }
      
      protected function get moneyType() : String
      {
         return ItemVoManager.getIns().getNameByCoinType(vo.consume_subType);
      }
      
      protected function createProp() : void
      {
      }
      
      protected function createText() : void
      {
      }
      
      protected function createBackground() : void
      {
      }
      
      protected function get btnBuy() : SimpleButton
      {
         return mainPanel["btnBuy"];
      }
      
      public function getPropBody() : PropBody
      {
         return propBody;
      }
      
      public function get mallVo() : MallVo
      {
         return vo;
      }
      
      private function removeZp() : void
      {
         if(propMessageZp)
         {
            this.removePropBodyAll(propMessageZp);
            propMessageZp.removeFromParent(true);
            propMessageZp = null;
         }
      }
      
      override public function dispose() : void
      {
         btnBuy.removeEventListener("click",onClick);
         removeZp();
         removePropBodyAll(propMessage);
         propMessage = null;
      }
   }
}

