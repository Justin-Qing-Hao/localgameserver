package modules.activityAlone.view
{
   import models.vo.module.ActivityCommon;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.activityAlone.iface.IActivityAlone;
   import modules.utils.LayoutManager;
   
   public class XingTian extends BullKing implements IActivityAlone
   {
      
      public function XingTian()
      {
         super();
      }
      
      override protected function setMainPanel() : void
      {
         mainPanel = addMovieClip("xingTian");
      }
      
      override protected function setView() : void
      {
         initView();
         setConfigVo(ActivityCommon.xingTianId);
         createProp();
         this.createTitleText(708,544,255,"",622,"left",20,16478720,true);
         this.createTitleText(616,414,154,"",784,"center",14);
         this.setIconLoad(360,131);
      }
      
      override protected function getRemain() : int
      {
         return ItemVoManager.getIns().getDungeonHelperNumRemain(10);
      }
      
      override protected function createProp() : void
      {
         var _loc5_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc4_:int = int(vo.itemIds.length);
         propMessage = this.createPropBodyMessage(0,0,_loc4_,_loc4_);
         var _loc1_:int = Math.floor(_loc4_ / 2);
         var _loc2_:int = Math.ceil(_loc4_ / 2);
         LayoutManager.displayRankPart(propMessage.array,[_loc1_,_loc1_,2,0,393,252],[_loc2_,_loc2_,2,0,393,362]);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_ = new ItemVo(vo.itemIds[_loc5_],0);
            propMessage.propBodys[_loc5_].addPropByItemVo(_loc3_);
            _loc5_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(479,444,188,25,"left",18,16776960,true);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

