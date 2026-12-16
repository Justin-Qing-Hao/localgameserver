package modules.fairy.view
{
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.ywxgame.models.manager.FairyManager;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.vo.fairy.FairyTrainHelperVo;
   import models.vo.fairy.FairyTrainVo;
   import models.vo.fairy.FairyVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicView;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.sun.McProgressBar;
   
   public class FairyAttribuleView extends BasicView
   {
      
      private var tm:TextAttrManager;
      
      private var atk:McProgressBar;
      
      private var critical:McProgressBar;
      
      private var hit:McProgressBar;
      
      private var lucky:McProgressBar;
      
      private var data:Object;
      
      private var tipEvent:TipEvent;
      
      private var helpVo:FairyTrainHelperVo;
      
      private var txtTrain:TextField;
      
      public function FairyAttribuleView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("attribulePanel");
         super.render();
         helpVo = ItemVoManager.getIns().fairyTrainHelperVo;
         tm = new TextAttrManager(this);
         tm.fairy();
         propMessage = this.createPropBodyMessage(532,152,5,5,0);
         atk = this.getMcProgress(mainPanel["atk"]);
         critical = this.getMcProgress(mainPanel["critical"]);
         hit = this.getMcProgress(mainPanel["hit"]);
         lucky = this.getMcProgress(mainPanel["lucky"]);
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addRectEvent("atk",new Rectangle(578,260,84,21),0,"");
         tipEvent.addRectEvent("critical",new Rectangle(727,260,84,21),0,"");
         tipEvent.addRectEvent("hit",new Rectangle(578,288,84,21),0,"");
         tipEvent.addRectEvent("lucky",new Rectangle(727,288,84,21),0,"");
         txtTrain = this.createTextField(587,521,100,20,"left",12);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc3_:PropBody = null;
         var _loc6_:SkillConfigVO = null;
         if(!propMessage)
         {
            return;
         }
         this.data = param1;
         var _loc5_:FairyVo = param1.fairyVo;
         var _loc4_:ItemVo = param1.itemVo;
         Unify.hide(propMessage.array);
         var _loc2_:Array = _loc5_.skills.split(";");
         removePropBodyAll(propMessage);
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc3_ = propMessage.propBodys[_loc7_];
            _loc3_.visible = true;
            _loc6_ = ItemVoManager.getIns().getSkillVo(int(_loc2_[_loc7_]));
            _loc3_.addProp(new Prop(_loc6_.id));
            _loc3_.prop.skillVo = _loc6_;
            _loc7_++;
         }
         addPropBodyEvent(propMessage);
         updateTrainByItem(_loc4_);
      }
      
      public function updateTrain() : void
      {
         updateTrainByItem(data.itemVo);
      }
      
      private function updateTrainByItem(param1:ItemVo) : void
      {
         var _loc10_:ItemVo = null;
         this.getBtn("btn_train").visible = param1 != null;
         if(param1 == null)
         {
            param1 = new ItemVo();
            param1.train = new ItemVo();
         }
         var _loc13_:int = param1.step;
         var _loc5_:FairyTrainVo = ItemVoManager.getIns().getConfigVoById(_loc13_,"FairyTrain") as FairyTrainVo;
         if(_loc5_)
         {
            _loc10_ = param1.train;
            atk.value = _loc10_.atk / _loc5_.atk;
            critical.value = _loc10_.critical / _loc5_.critical;
            hit.value = _loc10_.hit / _loc5_.hit;
            lucky.value = _loc10_.lucky / _loc5_.lucky;
            atk.setText(_loc10_.atk + "/" + _loc5_.atk);
            critical.setText(_loc10_.critical + "/" + _loc5_.critical);
            hit.setText(_loc10_.hit + "/" + _loc5_.hit);
            lucky.setText(_loc10_.lucky + "/" + _loc5_.lucky);
         }
         else
         {
            this.alert(0,"培养配置找不到" + _loc13_);
         }
         var _loc12_:FairyVo = data.fairyVo;
         var _loc7_:int = param1 != null ? param1.level : 1;
         _loc7_--;
         var _loc9_:int = Unify.round(Number(_loc12_.atk) + _loc7_ * Number(_loc12_.atkAdd));
         var _loc6_:int = Unify.round(Number(_loc12_.critical) + _loc7_ * Number(_loc12_.criticalAdd));
         var _loc8_:int = Unify.round(Number(_loc12_.hit) + _loc7_ * Number(_loc12_.hitAdd));
         var _loc2_:int = Unify.round(Number(_loc12_.lucky) + _loc7_ * Number(_loc12_.luckyAdd));
         var _loc14_:int = _loc10_.atk * helpVo.atkCoefficient;
         var _loc3_:int = _loc10_.critical * helpVo.criticalCoefficient;
         var _loc15_:int = _loc10_.hit * helpVo.hitCoefficient;
         var _loc4_:int = _loc10_.lucky * helpVo.luckyCoefficient;
         tm.atk.text = String(_loc9_ + _loc14_);
         tm.critical.text = String(_loc6_ + _loc3_);
         tm.hit.text = String(_loc8_ + _loc15_);
         tm.lucky.text = String(_loc2_ + _loc4_);
         var _loc11_:String = ItemVoManager.getIns().getTipsContentById(452);
         tipEvent.updateTip("atk",Unify.getReplaces(_loc11_,[_loc9_,_loc14_]));
         tipEvent.updateTip("critical",Unify.getReplaces(_loc11_,[_loc6_,_loc3_]));
         tipEvent.updateTip("hit",Unify.getReplaces(_loc11_,[_loc8_,_loc15_]));
         tipEvent.updateTip("lucky",Unify.getReplaces(_loc11_,[_loc2_,_loc4_]));
         txtTrain.text = FairyManager.getIns().updateTrainByItem(param1);
      }
   }
}

