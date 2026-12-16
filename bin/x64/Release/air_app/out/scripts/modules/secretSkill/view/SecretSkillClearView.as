package modules.secretSkill.view
{
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SecretSkillVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   
   public class SecretSkillClearView extends BasicView
   {
      
      private var secretId:int;
      
      private var txtTip:TextField;
      
      public function SecretSkillClearView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc1_:int = 0;
         this.mainPanel = this.addMovieClip("clearPanel");
         this.addBtnEventByName("btn_close");
         this.addBtnEventByName("btn_reset");
         propMessage = this.createPropBodyMessage(0,0,3,3);
         var _loc2_:Array = [[460,228],[420,342],[496,342]];
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            propMessage.propBodys[_loc1_].setPosition(_loc2_[_loc1_][0],_loc2_[_loc1_][1]);
            _loc1_++;
         }
         txtTip = this.createTextField(345,194,305,25,"center",18);
         this.createTitleText(345,302,305,"重置后，返回材料",975);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:String = param1.target.name;
         if(_loc2_ === "btn_reset")
         {
            this.newDispatchEvent("event-click",{"secretId":secretId});
         }
         this.removeFromParent();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc11_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:Vector.<ConsumeVo> = undefined;
         var _loc10_:int = 0;
         var _loc6_:ConsumeVo = null;
         var _loc2_:ConsumeVo = null;
         var _loc4_:ConsumeVo = null;
         secretId = param1.secretId;
         var _loc12_:SecretSkillVo = Unify.vo(secretId,"SecretSkill");
         var _loc7_:int = int(SkillModelManager.getIns().getSecretSkillChild(_loc12_.id).level);
         var _loc9_:Vector.<ConsumeVo> = ConsumeManager.getIns().getConsumeVosByConfigIds([_loc12_.resetConsumeId]);
         _loc11_ = 0;
         while(_loc11_ < _loc7_)
         {
            _loc3_ = int(_loc12_.consumeId[_loc11_]);
            if(_loc11_ == 0)
            {
               _loc9_ = _loc9_.concat(ConsumeManager.getIns().getConsumeVosByConfigIds([_loc3_]));
            }
            else
            {
               _loc8_ = ConsumeManager.getIns().getConsumeVosByConfigIds([_loc3_]);
               _loc10_ = 0;
               while(_loc10_ < 2)
               {
                  _loc6_ = _loc9_[_loc10_ + 1];
                  _loc2_ = _loc8_[_loc10_];
                  _loc6_.num += _loc2_.num;
                  _loc10_++;
               }
            }
            _loc11_++;
         }
         this.removePropBodyAll(propMessage);
         _loc11_ = 0;
         while(_loc11_ < 3)
         {
            _loc4_ = _loc9_[_loc11_];
            propMessage.propBodys[_loc11_].addPropByItemVo(new ItemVo(_loc4_.id,_loc4_.num));
            if(_loc11_ == 0)
            {
               propMessage.propBodys[_loc11_].addFenShu(_loc4_.numFormat,_loc4_.colorItem);
            }
            _loc11_++;
         }
         this.addPropBodyEvent(propMessage);
         var _loc5_:String = ItemVoManager.getIns().getPropName(_loc9_[0].id);
         txtTip.text = Unify.tip(976);
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btn_close");
         this.removeBtnEventByName("btn_reset");
         super.dispose();
      }
   }
}

