package modules.petHorse.view
{
   import com.wdcgame.engine.model.SkillConfigVO;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetSkillLevVo;
   import modules.utils.Unify;
   import modules.utils.prop.ItemType;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class PHMainSkillUpView extends PHAbagView
   {
      
      private var txtName:TextField;
      
      private var txtUpgrade:TextField;
      
      private var txtSkill:TextField;
      
      private var txtAdd1:TextField;
      
      private var txtAdd2:TextField;
      
      private var txtAdd3:TextField;
      
      private var txtMoney:TextField;
      
      private var propBody:PropBody;
      
      private var data:Object;
      
      private var hasNext:Boolean;
      
      private var skillLevVo:PetSkillLevVo;
      
      public function PHMainSkillUpView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "petHorse";
         onePageNum = 1;
         propMessage = createPropBodyMessage(432,127,onePageNum,onePageNum,0,0);
         propBody = propMessage.propBodys[0];
         txtName = this.createTextField(425,227,86,28,"center",20,0);
         txtUpgrade = this.createTextField(341,267,255,48,"center",18,15553536);
         txtAdd1 = this.createTextField(358,393,145,23,"right",16);
         txtAdd2 = this.createTextField(532,393,145,23,"left",16);
         txtAdd3 = this.createTextField(402,415,145,23,"center",16);
         txtMoney = this.createTextField(245,501,144,23,"left",16);
         txtSkill = TextManager.createTextMultiline(235,322,463,70,16);
         this.addChild(txtSkill);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("petMainSkillUp");
         super.render();
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc3_:PetSkillLevVo = null;
         this.data = param1;
         var _loc2_:int = int(param1.skillId);
         var _loc4_:int = int(param1.level);
         skillLevVo = Unify.vo(_loc2_ + "_" + _loc4_,"PetSkillLev") as PetSkillLevVo;
         var _loc6_:SkillConfigVO = ItemVoManager.getIns().getSkillVo(_loc2_);
         propBody.addProp(new Prop(_loc6_.id));
         propBody.prop.skillVo = _loc6_;
         txtName.text = skillLevVo.name + Unify.getLevelFormat(_loc4_);
         txtUpgrade.htmlText = TipsManager.align(ItemVoManager.getIns().getTipReplaces(556,[skillLevVo.petLev,skillLevVo.consume_count]),"center");
         txtSkill.text = _loc6_.describe;
         txtMoney.text = ItemType.getMoneyName("trialStone") + ":" + Unify.trialStone;
         txtAdd1.text = ItemVoManager.getIns().getTipsContentById(557);
         var _loc5_:int = _loc4_ + 1;
         hasNext = ItemVoManager.getIns().hasConfigVoById(_loc2_ + "_" + _loc5_,"PetSkillLev");
         hasNext = skillLevVo.isOpen == 1 && hasNext;
         mainPanel["arrow"].visible = false;
         btnIsMouseEnabled(this.getBtn("btn_update"),hasNext);
         btnIsMouseEnabled(this.getBtn("btn_moreUpdate"),hasNext);
         if(hasNext)
         {
            _loc3_ = Unify.vo(_loc2_ + "_" + _loc5_,"PetSkillLev") as PetSkillLevVo;
            txtAdd1.text = skillPower(skillLevVo.skillPower);
            mainPanel["arrow"].visible = true;
            txtAdd2.text = skillPower(_loc3_.skillPower);
            txtAdd3.text = ItemVoManager.getIns().getTipsContentById(557);
         }
         else
         {
            txtAdd1.text = "已经满级";
            txtAdd2.text = "";
            txtAdd3.text = "技能强度" + skillPower(skillLevVo.skillPower);
         }
      }
      
      public function get hasCan() : Boolean
      {
         if(hasNext == false)
         {
            alert(0,"已经满级");
            return false;
         }
         if(Unify.trialStone < skillLevVo.consume_count)
         {
            alert(0,"妖灵豆不足");
            return false;
         }
         return true;
      }
      
      private function skillPower(param1:Number) : String
      {
         return param1 + "%";
      }
      
      public function updateData(param1:Object) : void
      {
         this.data.level = param1;
         this.setData(this.data);
      }
      
      override public function getParam() : Object
      {
         var _loc1_:int = data.pet.isPet ? 0 : 1;
         param = {
            "entityId":data.entityId,
            "skillId":data.skillId,
            "type":_loc1_
         };
         return param;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

