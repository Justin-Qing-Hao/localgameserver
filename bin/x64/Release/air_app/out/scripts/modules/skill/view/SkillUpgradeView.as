package modules.skill.view
{
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.ywxgame.models.manager.JudgmentManager;
   import com.ywxgame.face.IData;
   import controllers.ClickRoleHead;
   import flash.display.SimpleButton;
   import flash.geom.Point;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SkillLevVo;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class SkillUpgradeView extends BasicView implements IData
   {
      
      private var vo:SkillConfigVO;
      
      private var txtName:TextField;
      
      private var txtLevel:TextField;
      
      private var txtSpirit:TextField;
      
      private var txtDec:TextField;
      
      private var txtUpdate:TextField;
      
      private var txtMp:TextField;
      
      private var txtTime:TextField;
      
      private var txtMpNext:TextField;
      
      private var txtTimeNext:TextField;
      
      private var txtTotalSpirit:TextField;
      
      private var propBody:PropBody;
      
      private var mcBtn:McMoreButton;
      
      private var btnMoreUpdate:SimpleButton;
      
      public function SkillUpgradeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "skill";
         mainPanel = addMovieClip("updageSkill");
         mcBtn = createMcMoreButton("btn_submit");
         btnMoreUpdate = getBtn("btn_moreUpdate");
         propBody = new PropBody(MaterialManager.getIns().getMovieClip("skill_main"));
         propBody.x = 431;
         propBody.y = 120;
         this.addChild(propBody);
         txtName = createTextField(378,223,185,27,"center",20,0,false);
         txtLevel = createTextField(342,252,256,27,"center",18,15553536,false);
         txtSpirit = createTextField(342,278,256,27,"center",18,15553536,false);
         txtDec = TextManager.createTextMultiline(230,304,480,52,16,6233605,false);
         txtUpdate = createTextField(250,369,437,22,"center",16,6233605,false);
         txtMp = createTextField(380,390,96,22,"right",16,6233605,false);
         txtTime = createTextField(380,410,96,22,"right",16,6233605,false);
         txtMpNext = createTextField(501,390,96,22,"left",16,6233605,false);
         txtTimeNext = createTextField(501,410,96,22,"left",16,6233605,false);
         txtTotalSpirit = createTextField(237,505,170,22,"left",16,6233605,false);
         this.addChild(txtDec);
         updateMoney();
      }
      
      override protected function render() : void
      {
         super.render();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:SkillLevVo = null;
         var _loc3_:int = 0;
         vo = userVo.getSkillConfigByID(int(param1));
         if(vo == null)
         {
            return;
         }
         propBody.addProp(new Prop(vo.id));
         txtName.text = vo.name + Unify.getLevelFormat(vo.level + 1);
         var _loc2_:String = vo.id + "_" + (int(vo.level + 1));
         if(ItemVoManager.getIns().hasConfigVoById(_loc2_,"SkillLev"))
         {
            _loc4_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"SkillLev") as SkillLevVo;
         }
         if(_loc4_ && _loc4_.roleLev <= CommonConfig.levelMax)
         {
            txtLevel.text = "角色等级达到：" + _loc4_.roleLev;
            txtSpirit.text = "消耗灵魂：" + _loc4_.consume_count;
            txtDec.htmlText = "<p align=\'center\'>" + vo.describe + "</p>";
            txtUpdate.text = vo.upgradeDescribe;
            txtMp.text = "耗魔" + vo.consumeMP[vo.level] + SkillModelManager.getIns().special(vo,0);
            txtMpNext.text = "" + vo.consumeMP[vo.level + 1] + SkillModelManager.getIns().special(vo,1);
            txtTime.text = "冷却" + vo.cd[vo.level] + "秒";
            txtTimeNext.text = "" + vo.cd[vo.level + 1] + "秒";
            _loc3_ = vo.level == 0 ? 0 : 1;
            mcBtn.currentPage = _loc3_;
            mcBtn.visible = true;
            mainPanel["arrow1"].visible = true;
            mainPanel["arrow2"].visible = true;
            if(vo.level > 0)
            {
               btnMoreUpdate.visible = true;
               Unify.displayRank([mcBtn.buttonmc,btnMoreUpdate],2,60,0,342,450);
            }
            else
            {
               btnMoreUpdate.visible = false;
               mcBtn.buttonmc.x = 420;
            }
         }
         else
         {
            mcBtn.visible = false;
            btnMoreUpdate.visible = false;
            mainPanel["arrow1"].visible = false;
            mainPanel["arrow2"].visible = false;
            txtName.text = vo.name + Unify.getLevelFormat(vo.level);
            txtLevel.text = "已经满级";
            txtSpirit.text = "";
            txtDec.text = "";
            txtUpdate.text = "";
            txtMp.text = "";
            txtMpNext.text = "";
            txtTime.text = "";
            txtTimeNext.text = "";
         }
         if(vo.level == 0)
         {
            mainPanel["arrow1"].visible = false;
            mainPanel["arrow2"].visible = false;
            txtMp.text = "";
            txtTime.text = "";
            txtTimeNext.text = "冷却" + txtTimeNext.text;
            txtMpNext.text = "耗魔" + txtMpNext.text;
            txtTimeNext.x = 430;
            txtMpNext.x = 430;
         }
         else
         {
            txtTimeNext.x = 501;
            txtMpNext.x = 501;
         }
         updateMoney();
      }
      
      public function get canContinueUpgrade() : Boolean
      {
         return mcBtn.visible && btnMoreUpdate.visible && JudgmentManager.getIns().skillIsLearn(vo,userVo.level);
      }

      public function get isShowArrow() : Boolean
      {
         if(CommonConfig.sixSkillId.indexOf(String(vo.id)) >= 0)
         {
            return vo.level == 1;
         }
         return false;
      }
      
      private function updateMoney() : void
      {
         txtTotalSpirit.text = "灵魂：" + UserModelManager.getIns().getCurretPlayerInfo().spirit;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click");
      }
      
      public function get param() : Object
      {
         return {
            "skillId":vo.id,
            "index":ClickRoleHead.index
         };
      }
      
      public function get btnPos() : Point
      {
         return new Point(btnMoreUpdate.x,btnMoreUpdate.y);
      }
      
      override public function dispose() : void
      {
         vo = null;
         txtName = null;
         txtLevel = null;
         txtSpirit = null;
         txtDec = null;
         txtUpdate = null;
         txtMp = null;
         txtTime = null;
         txtMpNext = null;
         txtTimeNext = null;
         txtTotalSpirit = null;
         propBody = null;
         mcBtn = null;
         super.dispose();
      }
   }
}

