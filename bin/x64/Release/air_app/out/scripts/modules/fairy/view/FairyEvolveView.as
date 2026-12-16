package modules.fairy.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.FairyManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.fairy.FairyEvolveVo;
   import models.vo.fairy.FairyVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.fairy.view.item.ItemIcon;
   import modules.utils.Unify;
   
   public class FairyEvolveView extends BasicView
   {
      
      private var item:ItemIcon = new ItemIcon();
      
      private var itemVo:ItemVo;
      
      private var txtLevel:TextField;
      
      private var txtName:TextField;
      
      public function FairyEvolveView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("evolvePanel");
         super.render();
         this.propMessage = this.createPropBodyMessage(470,389,5,5,10);
         Unify.hide(this.propMessage.array);
         var _loc1_:MovieClip = mainPanel["container"];
         _loc1_.addChild(item);
         txtLevel = this.createTextField(361,316,207,25,"center",18);
         txtName = this.createTextField(392,64,153,25,"center",18);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc9_:int = 0;
         var _loc8_:ItemVo = null;
         itemVo = param1.itemVo;
         var _loc2_:String = itemVo.id + "_" + itemVo.step;
         var _loc6_:FairyEvolveVo = ItemVoManager.getIns().getConfigVoById(_loc2_,"FairyEvolve") as FairyEvolveVo;
         var _loc7_:FairyVo = FairyManager.getIns().getFairyVo(itemVo.id,itemVo.step + 1);
         item.setData(_loc7_.resourceId);
         txtLevel.text = "进化条件：等级达到" + _loc6_.evolveLevel + "级";
         txtName.text = _loc7_.name;
         removePropBodyAll(propMessage);
         var _loc3_:Array = _loc6_.consume_subType.split(",");
         var _loc4_:Array = _loc6_.consume_count.split(",");
         var _loc5_:Vector.<ConsumeVo> = ConsumeManager.getIns().getShowValues(_loc6_);
         this.propMessage.setCenterRank(_loc3_.length);
         _loc9_ = 0;
         while(_loc9_ < _loc3_.length)
         {
            _loc8_ = new ItemVo(_loc3_[_loc9_],_loc4_[_loc9_]);
            propMessage.propBodys[_loc9_].addPropByItemVo(_loc8_);
            propMessage.propBodys[_loc9_].addFenShu(_loc5_[_loc9_].numFormat,_loc5_[_loc9_].colorItem);
            _loc9_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      public function get param() : Object
      {
         return {"entityId":itemVo.entityId};
      }
   }
}

