package modules.chapterRole.view
{
   import com.ywxgame.models.manager.FightPowerManager;
   import models.managers.ChapterRoleManager;
   import models.vo.ExpConfigVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.CreateComponent;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   import viewers.component.ManDisplay;
   
   public class CRoleView extends BasicViewNumPage
   {
      
      protected var tm:TextAttrManager;
      
      protected var progress:McProgressBar;
      
      protected var skillItems:Array = [];
      
      protected var skillIds:Array;
      
      protected var roleDisplay:ManDisplay;
      
      protected var fightPower:NumberCom;
      
      public function CRoleView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc1_:int = 0;
         mainPanel = addMovieClipAt("rolePanel");
         super.render();
         this.onePageNum = 3;
         tm = new TextAttrManager(mainPanel);
         tm.chapterRole();
         _loc1_ = 0;
         while(_loc1_ < tm.txts.length)
         {
            tm.txts[_loc1_].text = "99999";
            _loc1_++;
         }
         progress = this.getMcProgress(this.getMc("progress"));
         fightPower = CreateComponent.getFightNumber(243,499,this.mainPanel);
         this.initItem();
         this.initData();
      }
      
      private function initItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SkillItem = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new SkillItem(moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            skillItems.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(skillItems,1,0,3,483,108);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function initData() : void
      {
         var _loc1_:Object = ChapterRoleManager.getIns().roleData;
         if(_loc1_)
         {
            this.update();
            skillIds = _loc1_.config.skills.split(";");
            this.createNumPageBar(skillIds.length,741,505);
            this.createRole();
         }
      }
      
      public function update() : void
      {
         var _loc1_:ExpConfigVO = null;
         var _loc3_:ItemVo = null;
         var _loc2_:Object = ChapterRoleManager.getIns().roleData;
         if(_loc2_ && tm)
         {
            tm.name.text = _loc2_.config.name;
            tm.level.text = "Lv." + _loc2_.level;
            tm.hpMax.text = _loc2_.attr.hpMax;
            tm.atk.text = _loc2_.attr.atk;
            tm.phyDef.text = _loc2_.attr.phyDef;
            tm.hit.text = _loc2_.attr.hit;
            tm.dodge.text = _loc2_.attr.dodge;
            tm.critical.text = _loc2_.attr.critical;
            tm.toughness.text = _loc2_.attr.toughness;
            tm.lucky.text = _loc2_.attr.lucky;
            tm.guardian.text = _loc2_.attr.guardian;
            tm.reHP.text = _loc2_.attr.reHP;
            _loc1_ = ItemVoManager.getIns().getExpConfigVO(_loc2_.level);
            progress.value = _loc2_.exp / _loc1_.chapterRoleEXP;
            tm.exp.text = _loc2_.exp + "/" + _loc1_.chapterRoleEXP;
            progress.value = _loc2_.exp / _loc1_.chapterRoleEXP;
            if(_loc2_.level == ChapterRoleManager.getIns().helperVo.levelMax)
            {
               tm.exp.text = "当前版本已满级";
               progress.value = 1;
            }
            _loc3_ = new ItemVo();
            _loc3_.updateFromObject(_loc2_.attr);
            fightPower.number = FightPowerManager.getIns().getFightPowerByItemVo(_loc3_);
         }
      }
      
      public function removeRole() : void
      {
         if(roleDisplay)
         {
            if(roleDisplay.gameObject && this.contains(roleDisplay.gameObject))
            {
               this.removeChild(roleDisplay.gameObject);
            }
            roleDisplay.Destroy();
            roleDisplay = null;
         }
      }
      
      protected function createRole() : void
      {
         removeRole();
         var _loc1_:UserVO = ChapterRoleManager.getIns().getUserVo();
         roleDisplay = new ManDisplay(_loc1_.charId,_loc1_,283,276);
         setNoMouseEvent(roleDisplay.gameObject);
         this.addChild(roleDisplay.gameObject);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:SkillItem = null;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            _loc2_ = skillItems[_loc4_];
            _loc2_.visible = false;
            if(_loc3_ < total)
            {
               _loc2_.visible = true;
               _loc2_.setData(skillIds[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      public function updateSkill() : void
      {
         this.updateViewer(recordPage);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         removeRole();
      }
   }
}

import com.wdcgame.engine.model.SkillConfigVO;
import flash.display.MovieClip;
import flash.text.TextField;
import models.managers.ChapterRoleManager;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.prop.Prop;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class SkillItem extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtDes:TextField;
   
   private var propBody:PropBody;
   
   private var skillVo:SkillConfigVO;
   
   private var mcBtn:McMoreButton;
   
   private var light:MovieClip;
   
   public function SkillItem(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("skillItem");
      txtName = this.createTextField(119,10,94,25,"left",16,0);
      txtDes = this.createtTitleTextMultiline(101,40,205,80,"",0,14,6233605);
      propBody = new PropBody(skin);
      this.addChild(propBody);
      propBody.x = 10;
      propBody.y = 11;
      mcBtn = createMcMoreButton("btn_submit");
      light = mcBtn.buttonmc.light;
      light.visible = false;
   }
   
   public function setData(param1:int) : void
   {
      skillVo = ItemVoManager.getIns().getSkillVo(param1);
      var _loc3_:Object = ChapterRoleManager.getIns().skill;
      var _loc2_:int = int(_loc3_[skillVo.id] || 0);
      txtName.htmlText = skillVo.name + TipsManager.red("Lv." + _loc2_);
      txtDes.text = skillVo.describe;
      var _loc4_:Prop = new Prop(skillVo.id);
      propBody.addProp(_loc4_);
      mcBtn.currentPage = _loc2_ > 0 ? 1 : 0;
   }
   
   private function get skin() : MovieClip
   {
      return MaterialManager.getIns().getMovieClip("skill_main");
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",skillVo.id);
   }
   
   override public function dispose() : void
   {
      super.dispose();
   }
}
