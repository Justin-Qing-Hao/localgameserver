package modules.skill.view
{
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.ywxgame.models.manager.JudgmentManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SecretSkillVo;
   import models.vo.module.SkillInitVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.AttributeValue;
   import modules.utils.CreateComponent;
   import modules.utils.IconLoad;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class SkillItem extends BasicView
   {
      
      private var txtName:TextField;
      
      private var txtLevel:TextField;
      
      private var txtDes:TextField;
      
      private var propBody:PropBody;
      
      private var vo:SkillConfigVO;
      
      private var mcBtn:McMoreButton;
      
      private var btnTip:SimpleButton;
      
      private var light:MovieClip;
      
      private var icon:IconLoad;
      
      private var minIcon:MovieClip;
      
      public function SkillItem(param1:SkillConfigVO)
      {
         this.vo = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc4_:int = 0;
         var _loc2_:SimpleButton = null;
         var _loc1_:IconLoad = null;
         this.moduleName = "skill";
         mainPanel = addMovieClip("item_skill");
         propBody = new PropBody(skin);
         txtName = createTextField(117,8,120,24,"left",18,0,false);
         txtLevel = createTextField(201,8,202,24,"left",18,12451840,false);
         txtDes = TextManager.createTextMultiline(104,38,265,80,14,6233605,false);
         this.addChild(txtDes);
         this.addChild(propBody);
         propBody.x = 11;
         propBody.y = 5;
         mcBtn = createMcMoreButton("btn_submit");
         light = mcBtn.buttonmc.light;
         icon = new IconLoad();
         icon.x = 91;
         icon.y = 7;
         this.addChild(icon);
         this.setNoMouseEvent(this.getMc("effect"));
         this.getMc("effect").play();
         minIcon = this.getMc("minIcon");
         help = new BasicHelp(minIcon);
         var _loc3_:SkillInitVo = Unify.vo(vo.id,"SkillInit");
         if(_loc3_.secretSkillIds)
         {
            _loc4_ = 1;
            while(_loc4_ <= 3)
            {
               _loc2_ = minIcon["btn" + _loc4_];
               _loc1_ = new IconLoad();
               _loc1_.scaleX = _loc1_.scaleY = 0.34;
               _loc1_.x = _loc2_.x;
               _loc1_.y = _loc2_.y + 2;
               _loc1_.name = _loc2_.name + "_";
               _loc1_.buttonMode = true;
               minIcon.addChild(_loc1_);
               _loc2_.addEventListener("click",onMinIconHandler);
               _loc1_.addEventListener("click",onMinIconHandler);
               help.displayEvent(_loc2_.name,948,"点击打开秘技");
               _loc4_++;
            }
         }
         btnTip = this.getBtn("btnTip");
         btnTip.addEventListener("mouseOver",onOver);
         setData();
      }
      
      private function setData() : void
      {
         var _loc1_:int = 0;
         var _loc4_:ResourceVO = null;
         var _loc2_:Prop = new Prop(vo.id);
         propBody.addProp(_loc2_);
         txtName.text = vo.name;
         txtLevel.text = Unify.getLevelFormat(vo.level);
         txtLevel.x = txtName.x + txtName.width;
         txtDes.text = vo.describe;
         btnTip.visible = !!vo.describe1;
         if(vo.skillType != 1)
         {
            mcBtn.buttonmc.visible = false;
            txtLevel.text = "";
         }
         else
         {
            _loc1_ = vo.level == 0 ? 0 : 1;
            mcBtn.currentPage = _loc1_;
            if(_loc1_ == 0)
            {
               CreateComponent.displayObjectGrey(_loc2_);
            }
            else
            {
               _loc2_.filters = null;
            }
            setLight(_loc1_);
         }
         icon.removeChildren();
         if(vo.iconId > 0)
         {
            _loc4_ = ItemVoManager.getIns().getResourceVo(vo.iconId);
            icon.load(icon.getIconUrlByType("resist",_loc4_.normal));
         }
         this.hides(["minIcon","effect"]);
         var _loc5_:SkillInitVo = Unify.vo(vo.id,"SkillInit");
         var _loc3_:int = userVo.level;
         if(_loc3_ >= 30 && vo.level > 0 && _loc5_.secretSkillIds)
         {
            this.show("minIcon");
         }
         this.updateSecretSkill();
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimple(vo.describe1,btnTip);
      }
      
      private function setLight(param1:int) : void
      {
         light.visible = false;
         if(param1 == 0)
         {
            if(JudgmentManager.getIns().skillIsLearn(vo,userVo.level))
            {
               light.visible = true;
            }
         }
      }
      
      private function get skin() : MovieClip
      {
         var _loc1_:Array = ["skill_main","skill_passive","skill_peerless"];
         return MaterialManager.getIns().getMovieClip(_loc1_[vo.skillType - 1]);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",vo.id);
      }
      
      protected function onMinIconHandler(param1:MouseEvent) : void
      {
         TipsManager.getIns().removeTips();
         Unify.sendNotification("CMD_CREATE_MODULE",vo.id,"secretSkill");
      }
      
      public function updateSecretSkill() : void
      {
         var _loc3_:Array = null;
         var _loc12_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:SimpleButton = null;
         var _loc1_:IconLoad = null;
         var _loc7_:Object = null;
         var _loc9_:SecretSkillVo = null;
         var _loc8_:String = null;
         var _loc4_:Array = null;
         var _loc11_:Array = null;
         var _loc6_:Object = SkillModelManager.getIns().getSecretSkill(vo.id);
         this.hide("effect");
         if(_loc6_)
         {
            _loc3_ = [];
            for(var _loc5_:String in _loc6_)
            {
               if(_loc6_[_loc5_].equip == 1)
               {
                  _loc3_.push(_loc6_[_loc5_]);
               }
            }
            Unify.arraySortByParam(_loc3_,"id");
            _loc12_ = 1;
            while(_loc12_ <= 3)
            {
               _loc10_ = _loc12_ - 1;
               _loc2_ = minIcon["btn" + _loc12_];
               _loc1_ = minIcon.getChildByName("btn" + _loc12_ + "_") as IconLoad;
               _loc2_.visible = false;
               if(_loc3_.length < 3)
               {
                  if(_loc3_.length == 0 && minIcon.visible)
                  {
                     this.show("effect");
                  }
                  _loc2_ = minIcon["btn" + (_loc3_.length + 1)];
                  _loc2_.visible = true;
               }
               if(_loc1_)
               {
                  _loc1_.clearData();
                  if(_loc10_ < _loc3_.length)
                  {
                     _loc7_ = _loc3_[_loc10_];
                     _loc2_.visible = false;
                     _loc9_ = Unify.vo(_loc7_.id,"SecretSkill");
                     _loc8_ = String(_loc9_.id);
                     _loc1_.loadByResource(_loc9_.resourceId,"icon2");
                     _loc4_ = [_loc9_.name,_loc7_.level];
                     _loc11_ = AttributeValue.getNameValuesByObject(_loc7_,":");
                     _loc4_ = _loc4_.concat(_loc11_);
                     _loc4_.push(_loc9_.describe);
                     help.tip.removeEvent(_loc1_.name);
                     help.tip.addDisplayEvent(_loc1_.name,0,Unify.tip(949,_loc4_));
                  }
               }
               _loc12_++;
            }
         }
         else if(minIcon.visible)
         {
            _loc12_ = 1;
            while(_loc12_ <= 3)
            {
               _loc2_ = minIcon["btn" + _loc12_];
               _loc2_.visible = _loc12_ == 1;
               _loc12_++;
            }
            this.show("effect");
         }
      }
      
      public function updateById(param1:int) : void
      {
         if(vo.id == param1)
         {
            setData();
         }
      }
      
      override public function dispose() : void
      {
         btnTip.removeEventListener("mouseOver",onOver);
         mcBtn = null;
         propBody = null;
         txtName = null;
         txtLevel = null;
         txtLevel = null;
         txtDes = null;
         super.dispose();
      }
   }
}

