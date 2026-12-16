package modules.skill.view
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.proxy.RoleProxy;
   import flash.text.TextField;
   import models.vo.module.ChangeJobVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RoleResetVo;
   import modules.basic.BasicView;
   import modules.utils.DisplayObjectTips;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class ChangeJobView extends BasicView
   {
      
      private var items:Vector.<Item>;
      
      private var roleVo:RoleConfigVO;
      
      private var changeJobVo:ChangeJobVo;
      
      private var roleResetVo:RoleResetVo;
      
      private var txtLevel:TextField;
      
      private var txtBattle:TextField;
      
      private var txtDes:TextField;
      
      private var side:int = 0;
      
      private var tabbar:McTabBar;
      
      private var displayTips:DisplayObjectTips;
      
      private var showJob2:ShowJob2;
      
      public function ChangeJobView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("chnageJob");
         super.render();
         txtLevel = createTextField(415,180,160,24,"center",18,7221770);
         txtBattle = createTextField(415,203,160,24,"center",18,7221770);
         txtDes = TextManager.createTextMultiline(415,301,160,126,16,7221770);
         this.addChild(txtDes);
         showJob2 = new ShowJob2(moduleName);
         showJob2.x = 144;
         showJob2.y = 74;
         tabbar = getMcTabBar(["btn_1","btn_2"]);
         tabbar.tabbarIndex = 0;
         displayTips = new DisplayObjectTips();
         displayTips.addEvent(mainPanel["btn_mpt"],208);
         this.createTitleText(455,147,80,"转职条件");
         this.createTitleText(455,268,80,"转职提示");
         setRole();
         this.mainPanel.setChildIndex(this.getBtn("btn_close"),mainPanel.numChildren - 1);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar.tabbarIndex == 1)
         {
            this.addChild(showJob2);
         }
         else
         {
            showJob2.removeFromParent();
         }
      }
      
      public function setRole() : void
      {
         var _loc1_:int = 0;
         roleVo = RoleProxy.getConfigById(userVo.charId);
         side = 0;
         Unify.show(mainPanel["btn_mpt"]);
         if(roleVo.roleGrade == 0)
         {
            Unify.hide(mainPanel["btn_mpt"]);
            _loc1_ = roleVo.id;
            roleResetVo = ItemVoManager.getIns().getConfigVoById(roleVo.id,"RoleReset") as RoleResetVo;
         }
         else if(roleVo.roleGrade == 1)
         {
            roleResetVo = ItemVoManager.getIns().getConfigVoById(roleVo.id,"RoleReset") as RoleResetVo;
            side = roleResetVo.side;
            _loc1_ = roleResetVo.targetId;
         }
         else if(roleVo.roleGrade == 2)
         {
            roleResetVo = ItemVoManager.getIns().getConfigVoById(roleVo.id,"RoleReset") as RoleResetVo;
            side = roleResetVo.side;
            _loc1_ = 2000 + Unify.getRoleFrame(roleVo.id);
         }
         changeJobVo = ItemVoManager.getIns().getConfigVoById(_loc1_,"ChangeJob") as ChangeJobVo;
         createItem();
         txtLevel.text = "等级达到" + changeJobVo.roleLev + "级";
         txtBattle.text = "完成通关" + LevelModelManager.getIns().getLevelByID(changeJobVo.dungeonId).name;
         txtDes.text = ItemVoManager.getIns().getTipsContentById(128);
         this.updateJob2();
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         removeItem();
         items = new Vector.<Item>();
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc2_ = _loc3_ + 1;
            _loc1_ = new Item(mainPanel["job" + _loc2_]);
            _loc1_.setData({
               "vo":changeJobVo,
               "index":_loc3_,
               "rvo":roleResetVo
            });
            _loc1_.setSide(side);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc3_++;
         }
      }
      
      public function updateChangeJob() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         roleVo = RoleProxy.getConfigById(userVo.charId);
         Unify.show(mainPanel["btn_mpt"]);
         if(roleVo.roleGrade == 1)
         {
            roleResetVo = ItemVoManager.getIns().getConfigVoById(roleVo.id,"RoleReset") as RoleResetVo;
            side = roleResetVo.side;
         }
         else if(roleVo.roleGrade == 2)
         {
            roleResetVo = ItemVoManager.getIns().getConfigVoById(roleVo.id,"RoleReset") as RoleResetVo;
            side = roleResetVo.side;
         }
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = items[_loc2_];
            _loc1_.setSide(side);
            _loc2_++;
         }
         this.updateJob2();
      }
      
      private function updateJob2() : void
      {
         mainPanel["btn_2"].visible = SkillModelManager.getIns().isOpenJob2(userVo.charId);
         if(mainPanel["btn_2"].visible == false)
         {
            tabbar.tabbarIndex = 0;
         }
         else
         {
            showJob2.setData(userVo.charId);
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < 2)
            {
               _loc1_ = items[_loc2_];
               _loc1_.update();
               _loc2_++;
            }
         }
      }
      
      public function reset() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < 2)
            {
               _loc1_ = items[_loc2_];
               _loc1_.reset();
               _loc2_++;
            }
         }
         Unify.hide(mainPanel["btn_mpt"]);
         updateJob2();
      }
      
      public function get resetId() : int
      {
         return int(roleResetVo.consume_subType);
      }
      
      private function removeItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < 2)
            {
               _loc1_ = items[_loc2_];
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items.length = 0;
            items = null;
         }
      }
      
      override public function dispose() : void
      {
         if(displayTips)
         {
            displayTips.dispose();
            displayTips = null;
         }
         removeItem();
         changeJobVo = null;
         roleVo = null;
         roleResetVo = null;
         txtLevel = null;
         txtBattle = null;
         txtDes = null;
         tabbar = null;
         super.dispose();
      }
   }
}

import com.wdcgame.engine.model.SkillConfigVO;
import com.ywxgame.face.IData;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.CommandModelManager;
import models.vo.module.ChangeJobVo;
import models.vo.module.ItemVoManager;
import models.vo.module.RoleResetVo;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.prop.Prop;
import modules.utils.prop.PropMessage;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;
import viewers.component.ManDisplay;

class Item extends BasicView implements IData
{
   
   private var changeJobVo:ChangeJobVo;
   
   private var roleResetVo:RoleResetVo;
   
   private var index:int = 0;
   
   private var txtName:TextField;
   
   private var mcBtn:McButton;
   
   private var skillZD:PropMessage;
   
   private var skillBD:PropMessage;
   
   private var skillWS:PropMessage;
   
   private var roleDisplay:ManDisplay;
   
   private var charId:int;
   
   private var btnFight:SimpleButton;
   
   private var roleContent:Sprite;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      mcBtn = createMcButton("btn_submit");
      mcBtn.buttonmc.visible = true;
      skillZD = createPropBodyMessageSkill(51,210,2,2,40,0,"skill_main");
      skillBD = createPropBodyMessageSkill(51,308,1,0,0,0,"skill_passive");
      skillWS = createPropBodyMessageSkill(168,308,1,0,0,0,"skill_peerless");
      txtName = createTextField(67,22,133,27,"center",20,7221770,false);
      mainPanel.addChild(txtName);
      roleContent = new Sprite();
      mainPanel.addChild(roleContent);
      createRole();
      btnFight = this.getBtn("btnFight");
      btnFight.addEventListener("click",onFight);
      mainPanel.addChild(btnFight);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc4_:Prop = null;
      var _loc3_:SkillConfigVO = null;
      changeJobVo = param1.vo;
      roleResetVo = param1.rvo;
      index = param1.index;
      charId = changeJobVo.targetId.split(";")[index];
      var _loc2_:Array = String(changeJobVo.skillId.split(";")[index]).split(",");
      _loc5_ = 0;
      while(_loc5_ < _loc2_.length)
      {
         _loc4_ = new Prop(_loc2_[_loc5_]);
         _loc3_ = ItemVoManager.getIns().getSkillVo(_loc2_[_loc5_]);
         _loc4_.skillVo = _loc3_;
         if(_loc5_ == 2)
         {
            skillBD.propBodys[0].addProp(_loc4_);
         }
         else if(_loc5_ == 3)
         {
            skillWS.propBodys[0].addProp(_loc4_);
         }
         else
         {
            skillZD.propBodys[_loc5_].addProp(_loc4_);
         }
         _loc5_++;
      }
      addPropBodyEvent(skillZD);
      addPropBodyEvent(skillBD);
      addPropBodyEvent(skillWS);
      txtName.text = changeJobVo.targetName.split(";")[index];
      btnFight.visible = false;
      if(roleResetVo)
      {
         btnFight.visible = roleResetVo.dungeonId != -1;
      }
   }
   
   public function setSide(param1:int) : void
   {
      if(param1 != 0)
      {
         mcBtn.removeEvent();
         if(param1 == index + 1)
         {
            mcBtn.buttonmc.gotoAndStop(4);
            mcBtn.isButtonModel = false;
         }
         else
         {
            mcBtn.buttonmc.visible = false;
         }
      }
   }
   
   public function reset() : void
   {
      mcBtn.removeEvent();
      mcBtn.addEvent();
      mcBtn.buttonmc.gotoAndStop(1);
      mcBtn.isButtonModel = true;
      mcBtn.buttonmc.visible = true;
   }
   
   public function update() : void
   {
      createRole();
   }
   
   protected function createPropBodyMessageSkill(param1:int = 0, param2:int = 0, param3:int = 1, param4:int = 0, param5:Number = 0, param6:Number = 0, param7:String = null) : PropMessage
   {
      var _loc8_:PropMessage = new PropMessage(MaterialManager.getIns().getClass(param7),param3,param4,param5,param6);
      mainPanel.addChild(_loc8_);
      _loc8_.x = param1;
      _loc8_.y = param2;
      return _loc8_;
   }
   
   private function removeRole() : void
   {
      if(roleDisplay)
      {
         if(roleDisplay.gameObject && roleDisplay.gameObject.parent && roleDisplay.gameObject.parent.contains(roleDisplay.gameObject))
         {
            roleDisplay.gameObject.parent.removeChild(roleDisplay.gameObject);
         }
         roleDisplay.Destroy();
         roleDisplay = null;
      }
   }
   
   private function createRole() : void
   {
      removeRole();
      roleDisplay = new ManDisplay(userVo.charId,userVo,140,190);
      roleContent.addChild(roleDisplay.gameObject);
   }
   
   private function onFight(param1:MouseEvent) : void
   {
      var e:MouseEvent = param1;
      this.againSure(1253).backFunction = function():void
      {
         var _loc1_:int = int(roleResetVo.tryPlayId.split(";")[index]);
         CommandModelManager.gotoTry(_loc1_);
      };
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:String = null;
      if(userVo.level >= changeJobVo.roleLev && ItemVoManager.getIns().isPassLevel(changeJobVo.dungeonId))
      {
         this.newDispatchEvent("event-click",charId);
      }
      else
      {
         _loc2_ = "";
         if(ItemVoManager.getIns().isPassLevel(changeJobVo.dungeonId) == false)
         {
            _loc2_ = "未通关" + ItemVoManager.getIns().getLevelConfigVo(changeJobVo.dungeonId).name;
         }
         if(userVo.level < changeJobVo.roleLev)
         {
            _loc2_ = "角色等级不足" + changeJobVo.roleLev + "级";
         }
         CreateComponent.createAutoWarnBar(_loc2_);
      }
   }
   
   override public function dispose() : void
   {
      btnFight.removeEventListener("click",onFight);
      mainPanel.removeChild(txtName);
      txtName = null;
      mcBtn.removeEvent();
      removeRole();
      removePropBodyAll(skillZD);
      removePropBodyAll(skillBD);
      removePropBodyAll(skillWS);
      skillZD.removeFromParent(true);
      skillBD.removeFromParent(true);
      skillWS.removeFromParent(true);
      skillZD = null;
      skillBD = null;
      skillWS = null;
      mcBtn = null;
   }
}
