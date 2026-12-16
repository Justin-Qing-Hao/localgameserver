package modules.starSeal.view
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import models.vo.module.ActivityVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   
   public class PropEnterView extends BasicView
   {
      
      public function PropEnterView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("propEnterPanel");
         super.render();
         var _loc1_:int = 5;
         this.propMessage = this.createPropBodyMessage(0,0,_loc1_);
         LayoutManager.displayRankPart(this.propMessage.array,[1,1,5,5,201,190],[4,4,5,5,201,123]);
      }
      
      public function setData(param1:LevelConfigVO, param2:ActivityVo) : void
      {
         var _loc6_:int = 0;
         var _loc4_:PropBody = null;
         var _loc3_:Array = [];
         _loc3_.push(int(param1.consume_subType));
         _loc3_ = _loc3_.concat(param2.itemIds);
         Unify.hide(this.propMessage.array);
         var _loc5_:ConsumeVo = ConsumeManager.getIns().getShowValues(param1)[0];
         this.removePropBodyAll(propMessage);
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc4_ = this.propMessage.array[_loc6_];
            _loc4_.visible = true;
            _loc4_.addPropByItemVo(new ItemVo(_loc3_[_loc6_],0));
            if(_loc6_ == 0)
            {
               _loc4_.addFenShu(_loc5_.numFormat,_loc5_.colorItem);
            }
            _loc6_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

