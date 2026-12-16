package modules.magicWeapon.view.wash
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.text.TextField;
   import models.vo.module.RuneVo;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import modules.basic.BasicBagView;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   
   public class RuneInheritView extends BasicView
   {
      
      private var txtName:TextField;
      
      private var txtTip0:TextField;
      
      private var txtTip1:TextField;
      
      private var txtTip2:TextField;
      
      private var txtTip3:TextField;
      
      private var bagView:BasicBagView;
      
      private var runeVo:RuneVo;
      
      private var itemVo:ItemVo;
      
      private var itemVo2:ItemVo;
      
      public function RuneInheritView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("InheritRunePanel");
         super.render();
         this.txtName = this.createTextField(306,84,90,25,"center",18,6233605);
         this.txtTip0 = this.createTextField(220,115,252,22,"center",16,16711680);
         this.txtTip1 = this.createTextField(220,411,294,25,"center",18,6233605);
         this.txtTip2 = this.createTextField(244,444,232,25,"center",18,6233605);
         this.txtTip3 = this.createTextField(234,513,252,25,"center",15,15553536);
         this.txtTip3.text = Unify.tip(1128);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1129);
         createPropBody();
         createBagView();
      }
      
      private function createPropBody() : void
      {
         var _loc1_:int = 0;
         propMessage = createPropBodyMessage(0,0,3);
         var _loc2_:Array = [[217,192],[432,192],[324,318]];
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            propMessage.propBodys[_loc1_].setPosition(_loc2_[_loc1_][0],_loc2_[_loc1_][1]);
            _loc1_++;
         }
      }
      
      public function update(param1:Object) : void
      {
         itemVo.buildFromObject(param1);
      }
      
      public function addData(param1:Object) : void
      {
         itemVo2 = null;
         txtTip1.text = "";
         this.removePropBodyAll(propMessage);
         itemVo = param1 as ItemVo;
         propMessage.propBodys[0].addPropByItemVo(itemVo);
         propMessage.propBodys[1].addPropByItemVo(itemVo.clone);
         this.addPropBodyEvent(propMessage);
         runeVo = Unify.vo(itemVo.id,"Rune");
         txtName.text = runeVo.name;
         var _loc2_:String = runeVo[runeVo.attributes.split(";")[0]];
         this.txtTip0.text = Unify.tip(1125,_loc2_.replace(";","~"));
         this.txtTip2.text = Unify.tip(1127,runeVo.inheritTiket);
         filtrateProp();
      }
      
      private function filtrateProp() : void
      {
         var _loc4_:ItemVo = null;
         var _loc3_:RuneVo = null;
         var _loc2_:BagVO = BagModelManager.getIns().runes;
         _loc2_.iterator.reset();
         var _loc1_:Array = [];
         while(_loc2_.iterator.hasNext())
         {
            _loc4_ = _loc2_.iterator.next() as ItemVo;
            _loc3_ = Unify.vo(_loc4_.id,"Rune");
            if(_loc3_.part == runeVo.part)
            {
               if(_loc3_.inheritlevel + 1 == runeVo.inheritlevel)
               {
                  _loc1_.push(_loc4_);
               }
            }
         }
         bagView.clear();
         bagView.setItemVosAndPos(_loc1_,99,330);
      }
      
      private function countAttr(param1:*, param2:*, param3:*, param4:*, param5:*) : Object
      {
         var _loc8_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc7_:* = null;
         _loc6_ = param1 / param2 * param3;
         if(_loc6_ < param5)
         {
            _loc6_ = param5;
         }
         _loc9_ = param4 / param1 * _loc6_;
         _loc8_ = _loc6_ - _loc9_;
         if(_loc9_ > _loc8_)
         {
            _loc9_ = Math.round(_loc9_);
            _loc8_ = Math.round(_loc6_ - _loc9_);
         }
         else
         {
            _loc8_ = Math.round(_loc8_);
            _loc9_ = Math.round(_loc6_ - _loc8_);
         }
         return {
            "hs1":_loc9_,
            "hs2":_loc8_,
            "hzz":_loc6_
         };
      }
      
      override protected function onClickPropHandler(param1:PropBody) : void
      {
         if(param1 == propMessage.propBodys[2])
         {
            removeItemVo();
            this.removePBEvent(param1);
            param1.removeProp();
            txtTip1.text = "";
         }
      }
      
      private function createBagView() : void
      {
         bagView = new BasicBagView();
         bagView.move(561,124);
         bagView.newAddEventListener("event-click",onBagToView);
         this.addChild(bagView);
         bagView.createBag(15,3);
      }
      
      private function removeItemVo() : void
      {
         if(itemVo2)
         {
            bagView.addItemVo(itemVo2);
            itemVo2 = null;
         }
      }
      
      private function onBagToView(param1:MoonEvent) : void
      {
         removeItemVo();
         itemVo2 = param1.data as ItemVo;
         bagView.removeItemVo(itemVo2);
         propMessage.propBodys[2].addPropByItemVo(itemVo2);
         this.addPBEvent(propMessage.propBodys[2]);
         var _loc6_:RuneVo = Unify.vo(itemVo2.id,"Rune");
         var _loc7_:Array = _loc6_.attributes.split(";");
         var _loc11_:Number = Number(itemVo2[_loc7_[0]]);
         var _loc4_:Number = Number(itemVo2[_loc7_[1]]);
         var _loc2_:Number = _loc11_ + _loc4_;
         var _loc3_:Number = Number(_loc6_[_loc7_[0]].split(";")[1]);
         var _loc5_:Number = Number(runeVo[_loc7_[0]].split(";")[1]);
         var _loc9_:Number = Number(runeVo[_loc7_[0]].split(";")[0]);
         var _loc10_:Object = countAttr(_loc2_,_loc3_,_loc5_,_loc11_,_loc9_);
         var _loc8_:PropBody = propMessage.propBodys[1];
         _loc8_.prop.itemVo[_loc7_[0]] = _loc10_.hs1;
         _loc8_.prop.itemVo[_loc7_[1]] = _loc10_.hs2;
         txtTip1.text = Unify.tip(1126,[_loc2_,_loc3_]);
      }
      
      public function get money() : int
      {
         return runeVo.inheritTiket;
      }
      
      public function get canSend() : Boolean
      {
         return itemVo2;
      }
      
      public function get param() : Object
      {
         return {
            "entityId":itemVo2.entityId,
            "targetId":itemVo.entityId
         };
      }
   }
}

