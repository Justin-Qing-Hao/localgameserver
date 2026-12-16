package modules.chapterRole.view
{
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.ywxgame.face.IData;
   import controllers.ClickRoleHead;
   import flash.display.SimpleButton;
   import flash.geom.Point;
   import flash.text.TextField;
   import models.managers.ChapterRoleManager;
   import models.vo.module.ChapterRoleSkillLevVo;
   import models.vo.module.ItemVoManager;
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
      
      private var txtTotalSpirit2:TextField;
      
      private var propBody:PropBody;
      
      private var mcBtn:McMoreButton;
      
      private var btnMoreUpdate:SimpleButton;
      
      public function SkillUpgradeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "chapterRole";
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
         txtTotalSpirit2 = createTextField(425,505,170,22,"left",16,6233605,false);
         this.addChild(txtDec);
         updateMoney();
      }
      
      override protected function render() : void
      {
         super.render();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:ChapterRoleSkillLevVo = null;
         var _loc3_:int = 0;
         vo = ItemVoManager.getIns().getSkillVo(Number(param1));
         if(vo == null)
         {
            return;
         }
         propBody.addProp(new Prop(vo.id));
         var _loc4_:int = int(ChapterRoleManager.getIns().skill[vo.id] || 0);
         txtName.text = vo.name + Unify.getLevelFormat(_loc4_ + 1);
         var _loc2_:String = vo.id + "_" + (int(_loc4_ + 1));
         if(ItemVoManager.getIns().hasConfigVoById(_loc2_,"ChapterRoleSkillLev"))
         {
            _loc5_ = Unify.vo(_loc2_,"ChapterRoleSkillLev");
            txtLevel.text = "角色等级达到：" + _loc5_.roleLev;
            txtSpirit.text = "消耗" + ItemVoManager.getIns().getPropName(Number(_loc5_.consume_subType)) + "：" + _loc5_.consume_count;
            txtDec.htmlText = "<p align=\'center\'>" + vo.describe + "</p>";
            txtUpdate.text = vo.upgradeDescribe || "";
            txtTime.text = "冷却" + vo.cd[_loc4_] + "秒";
            txtTimeNext.text = "" + vo.cd[_loc4_ + 1] + "秒";
            _loc3_ = _loc4_ == 0 ? 0 : 1;
            mcBtn.currentPage = _loc3_;
            mcBtn.visible = true;
            mainPanel["arrow1"].visible = false;
            mainPanel["arrow2"].visible = true;
            if(_loc4_ > 0)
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
            txtName.text = vo.name + Unify.getLevelFormat(_loc4_);
            txtLevel.text = "已经满级";
            txtSpirit.text = "";
            txtDec.text = "";
            txtUpdate.text = "";
            txtMp.text = "";
            txtMpNext.text = "";
            txtTime.text = "";
            txtTimeNext.text = "";
         }
         if(_loc4_ == 0)
         {
            mainPanel["arrow1"].visible = false;
            mainPanel["arrow2"].visible = false;
            txtMp.text = "";
            txtTime.text = "";
            txtTimeNext.text = "冷却" + txtTimeNext.text;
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
      
      private function updateMoney() : void
      {
         txtTotalSpirit.text = Unify.getNameAndNumById(101048122);
         txtTotalSpirit2.text = Unify.getNameAndNumById(101048121);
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

