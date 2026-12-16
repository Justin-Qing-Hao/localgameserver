package modules.magicWeapon.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponResetVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   
   public class MagicResetSelectView extends BasicMagicView
   {
      
      private var _has1:Boolean;
      
      private var _has2:Boolean;
      
      public function MagicResetSelectView()
      {
         super();
      }
      
      public function get has2() : Boolean
      {
         return _has2;
      }
      
      public function get has1() : Boolean
      {
         return _has1;
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("resetSelectPanel");
         super.render();
      }
      
      override protected function initialization() : void
      {
         propMessage = createPropBodyMessage(312,259,5,5,10);
         var _loc1_:Array = propMessage.array.concat();
         _loc1_.splice(0,1);
         Unify.displayRank(_loc1_,2,20,20,215,-40);
         this.addChild(propMessage);
      }
      
      override public function setData(param1:Object) : void
      {
         super.setData(param1);
      }
      
      public function updatePropNum() : void
      {
         updateView();
      }
      
      override protected function updateView() : void
      {
         var _loc1_:PropBody = null;
         var _loc6_:int = 0;
         var _loc5_:ConsumeVo = null;
         var _loc2_:ItemVo = null;
         if(currentItemVo == null)
         {
            return;
         }
         removePropBodyAll(propMessage);
         var _loc4_:MagicweaponResetVo = ItemVoManager.getIns().getConfigVoById(currentItemVo.id,"MagicweaponReset") as MagicweaponResetVo;
         var _loc3_:Vector.<ConsumeVo> = ConsumeManager.getIns().getShowValues(_loc4_);
         _loc3_.unshift(ConsumeManager.getIns().getConsumeVoById(CommonConfig.amuletReset));
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc6_];
            _loc2_ = new ItemVo();
            _loc2_.id = _loc5_.id;
            _loc1_ = propMessage.propBodys[_loc6_];
            _loc1_.addPropByItemVo(_loc2_);
            _loc1_.addFenShu(_loc5_.numFormat,_loc5_.colorItem);
            _loc6_++;
         }
         addPropBodyEvent(propMessage);
         _has1 = BagModelManager.getIns().getUseItemNumById(CommonConfig.amuletReset) >= 1;
         _has2 = ConsumeManager.getIns().checkNodeEnough(_loc4_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

