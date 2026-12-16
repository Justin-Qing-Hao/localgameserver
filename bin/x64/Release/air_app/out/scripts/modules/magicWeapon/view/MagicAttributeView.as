package modules.magicWeapon.view
{
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.utils.ColorConst;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.utils.CreateComponent;
   import modules.utils.DisplayObjectTips;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropColor;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class MagicAttributeView extends BasicMagicView
   {
      
      protected var mwVo:MagicweaponVo;
      
      protected var skills:Array = [];
      
      protected var onePageNum:int = 1;
      
      protected var tm:TextAttrManager;
      
      protected var fightPower:NumberCom;
      
      protected var txtSkillMain:TextField;
      
      protected var txtStrong:TextField;
      
      protected var displayTips:DisplayObjectTips;
      
      protected var itemVo:ItemVo;
      
      public function MagicAttributeView()
      {
         super();
         setPosition(541,84);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("attributePanel");
         super.render();
         propMessage = createPropBodyMessage(35,325,onePageNum,1,0,17);
         fightPower = CreateComponent.getFightNumber(98,3,this);
         fightPower.number = 123;
         tm = new TextAttrManager(mainPanel);
         tm.magicweapon(49,40);
         tm.level.text = tm.atk.text = tm.reMP.text = tm.hpMax.text = "888";
         txtSkillMain = TextManager.createTextMultiline(98,327,185,130,15,6233605);
         this.addChild(txtSkillMain);
         txtStrong = this.createTextField(220,256,58,23);
         displayTips = new DisplayObjectTips();
         displayTips.addEvent(mainPanel["btnCz"],186);
         displayTips.addEvent(mainPanel["BtnZf"],187);
         displayTips.addEvent(mainPanel["btnSg"],1138);
         updateVip();
      }
      
      protected function getFightPower(param1:ItemVo) : int
      {
         return FightPowerManager.getIns().getFightPowerByItemVo(param1);
      }
      
      override protected function updateView() : void
      {
         var _loc6_:int = 0;
         itemVo = currentItemVo;
         mwVo = ItemVoManager.getIns().getConfigVoById(moVo.id,"Magicweapon") as MagicweaponVo;
         var _loc1_:String = mwVo.growthRate.split(";")[0] + "~" + mwVo.growthRate.split(";")[1];
         var _loc4_:Object = PropColor.getColorType(mwVo.quality);
         tm.quality.htmlText = TipsManager.selectColor(_loc4_.text,ColorConst.string(_loc4_.color));
         this.hide("btn_qyxl");
         if(itemVo)
         {
            Unify.show(mainPanel.btnSxcz,mainPanel.btnCz,mainPanel.BtnZf);
            tm.level.text = "" + itemVo.level;
            tm.grow.text = "" + itemVo.growthRate;
            tm.wish.htmlText = getFive(itemVo);
            tm.hpMax.text = "" + Unify.round(itemVo.hpMax);
            tm.mpMax.text = "" + Unify.round(itemVo.mpMax);
            tm.atk.text = "" + Unify.round(itemVo.atk);
            tm.phyDef.text = "" + Unify.round(itemVo.phyDef);
            tm.reHP.text = "" + Unify.round(itemVo.reHP);
            tm.reMP.text = "" + Unify.round(itemVo.reMP);
            fightPower.number = getFightPower(currentItemVo);
            updateSrValue(itemVo);
            if(mwVo.isMagSR)
            {
               this.show("btn_qyxl");
            }
         }
         else
         {
            Unify.hide(mainPanel.btnSxcz,mainPanel.btnCz,mainPanel.BtnZf);
            tm.level.text = "1";
            tm.grow.text = _loc1_;
            tm.wish.htmlText = "?";
            tm.hpMax.text = "" + Unify.round(mwVo.hpMax);
            tm.mpMax.text = "" + Unify.round(mwVo.mpMax);
            tm.atk.text = "" + Unify.round(mwVo.atk);
            tm.phyDef.text = "" + Unify.round(mwVo.phyDef);
            tm.reHP.text = "" + Unify.round(mwVo.reHP);
            tm.reMP.text = "" + Unify.round(mwVo.reMP);
            fightPower.number = 0;
            txtStrong.text = "0";
         }
         tm.removeRects();
         _loc1_ = Unify.tip(129,_loc1_);
         tm.createRect(50,tm.grow.y,150,129,20,0,_loc1_);
         var _loc2_:int = int(ItemVoManager.getIns().getConfigVoById(mwVo.quality,"MagicweaponEments").num);
         var _loc5_:String = ItemVoManager.getIns().getTipsContentById(130);
         var _loc7_:String = "";
         try
         {
            _loc7_ = JSON.parse(Unify.tip(1111))[mwVo.quality];
         }
         catch(e:*)
         {
         }
         var _loc3_:Array = _loc5_.split("N");
         _loc5_ = _loc3_[0] + _loc2_ + _loc3_[1] + "<br>" + _loc7_;
         _loc5_ = TipsManager.common(_loc5_);
         tm.createRect(50,tm.wish.y,150,130,20,0,_loc5_);
         skills.length = 0;
         skills.push(mwVo.effect1);
         _loc6_ = 0;
         while(_loc6_ < skills.length)
         {
            if(int(skills[_loc6_]) != -1)
            {
               propMessage.propBodys[_loc6_].addProp(new Prop(skills[_loc6_]));
            }
            _loc6_++;
         }
         if(int(skills[0]) != -1)
         {
            txtSkillMain.text = ItemVoManager.getIns().getSkillVo(skills[0]).describe;
         }
         updateVip();
      }
      
      protected function updateVip() : void
      {
         var _loc1_:SimpleButton = mainPanel["btnFree"];
         _loc1_.y = mainPanel["btnSxcz"].y;
         var _loc2_:int = VipModelManager.getIns().magicFreeResetCount;
         if(_loc2_ > 0)
         {
            _loc1_.visible = true;
         }
         else
         {
            _loc1_.visible = false;
         }
         if(itemVo == null)
         {
            _loc1_.visible = false;
         }
      }
      
      public function updateSrValue(param1:Object) : void
      {
         currentItemVo.srValue = param1.srValue;
         txtStrong.text = String(itemVo.srValue);
      }
      
      override public function dispose() : void
      {
         if(tm)
         {
            tm.dispose();
            tm = null;
            fightPower.removeFromParent(true);
            fightPower = null;
         }
         if(displayTips)
         {
            displayTips.dispose();
            displayTips = null;
         }
         super.dispose();
      }
   }
}

