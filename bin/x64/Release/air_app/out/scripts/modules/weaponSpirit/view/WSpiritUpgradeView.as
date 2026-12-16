package modules.weaponSpirit.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.WeaponSpiritVo;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   
   public class WSpiritUpgradeView extends BasicView
   {
      
      protected var txtLeft:TextAttrManager;
      
      protected var txtRight:TextAttrManager;
      
      protected var txtName1:TextField;
      
      protected var txtName2:TextField;
      
      protected var fightPower1:NumberCom;
      
      protected var fightPower2:NumberCom;
      
      private var currentItemVo:ItemVo;
      
      public function WSpiritUpgradeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("upgradePanel");
         super.render();
         txtLeft = new TextAttrManager(this);
         txtLeft.commonSix(151,328,292);
         txtRight = new TextAttrManager(this);
         txtRight.commonSix(530,328,670);
         txtName1 = this.createTextField(197,81,150,28,"center",20);
         txtName2 = this.createTextField(577,81,150,28,"center",20);
         propMessage = this.createPropBodyMessage(440,424,1);
         fightPower1 = CreateComponent.getFightNumber(261,498,this.mainPanel);
         fightPower2 = CreateComponent.getFightNumber(642,498,this.mainPanel);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc9_:int = 0;
         var _loc4_:ConsumeVo = null;
         var _loc6_:ItemVo = null;
         var _loc3_:PropBody = null;
         currentItemVo = param1 as ItemVo;
         var _loc8_:WeaponSpiritVo = Unify.vo(currentItemVo.id,"WeaponSpirit");
         var _loc2_:WeaponSpiritVo = Unify.vo(_loc8_.nextId,"WeaponSpirit");
         txtName1.text = _loc8_.name;
         txtName2.text = _loc2_.name;
         this.addAnimation([_loc8_.showSwf,_loc2_.showSwf]);
         var _loc7_:ItemVo = new ItemVo();
         _loc7_.buildFromObject(_loc2_.cloneToObject());
         txtLeft.updateCommon(currentItemVo);
         txtRight.updateCommon(_loc7_);
         fightPower1.number = FightPowerManager.getIns().getFightPowerByItemVo(currentItemVo);
         fightPower2.number = FightPowerManager.getIns().getFightPowerByItemVo(_loc7_);
         this.removePropBodyAll(propMessage);
         var _loc5_:Vector.<ConsumeVo> = ConsumeManager.getIns().getShowValues({
            "consume_type":"item",
            "consume_subType":_loc2_.openSubType,
            "consume_count":_loc2_.openCount
         });
         _loc9_ = 0;
         while(_loc9_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc9_];
            _loc6_ = new ItemVo(_loc4_.id);
            _loc3_ = propMessage.propBodys[_loc9_];
            _loc3_.addPropByItemVo(_loc6_);
            _loc3_.addFenShu(_loc4_.numFormat,_loc4_.colorItem);
            _loc3_.visible = true;
            _loc9_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      private function addAnimation(param1:Array) : void
      {
         var _loc6_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc2_:IconLoad = null;
         var _loc7_:MovieClip = this.getMc("animation1");
         var _loc5_:MovieClip = this.getMc("animation2");
         var _loc4_:Array = [_loc7_,_loc5_];
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc3_ = _loc4_[_loc6_];
            _loc3_.removeChildren();
            _loc2_ = new IconLoad();
            _loc3_.addChild(_loc2_);
            _loc2_.addCartoon(param1[_loc6_],"idle");
            _loc6_++;
         }
      }
      
      public function get param() : Object
      {
         return {
            "id":currentItemVo.id,
            "index":ClickRoleHead.index
         };
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

