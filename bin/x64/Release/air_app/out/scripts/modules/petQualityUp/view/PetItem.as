package modules.petQualityUp.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetItemVo;
   import models.vo.pet.PetQualityUpVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicListItem;
   import modules.petQualityUp.controller.SelectPetCmd;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class PetItem extends BasicListItem
   {
      
      protected var icon:MovieClip;
      
      protected var container:MovieClip;
      
      protected var sex:MovieClip;
      
      protected var star:MovieClip;
      
      protected var btn:McMoreButton;
      
      protected var petInfoVo:PetInfoVo;
      
      protected var petItemVo:PetItemVo;
      
      protected var isTeam:Boolean;
      
      protected var petup:PetQualityUpVo;
      
      protected var tipStr:String;
      
      public function PetItem(param1:MovieClip)
      {
         super(null,0,0,null);
         this.mainPanel = param1;
         this.initView();
      }
      
      protected function initView() : void
      {
         this.addChild(mainPanel);
         txtName = this.createTextField(69,12,122,25,"left",16);
         txtFight = this.createTextField(69,39,94,21,"left",14);
         txtLevel = this.createTextField(12,43,18,18,"center",12,16777215);
         btn = createMcMoreButton("btn");
         icon = mainPanel["icon"];
         container = mainPanel["container"];
         sex = mainPanel["sex"];
         star = mainPanel["star"];
         icon.visible = false;
         container.addEventListener("mouseOver",onOver);
         help = new BasicHelp(mainPanel);
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         TipsManager.getIns().showPetTips(petInfoVo,container);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(petInfoVo.petItemVo.level >= petup.petLevel)
         {
            this.newDispatchEvent("event-click",petInfoVo);
         }
         else
         {
            alert(0,ItemVoManager.getIns().getTipReplace(378,petup.petLevel));
         }
      }
      
      protected function setStatus() : void
      {
         icon.visible = isTeam;
         btn.visible = !isTeam;
         tipStr = "";
         help.tip.removeAll();
         if(icon.visible)
         {
            if(petItemVo.isTeam)
            {
               tipStr += "斗宠上阵中\n";
            }
            if(petItemVo.isPTTeam)
            {
               tipStr += "试炼上阵中\n";
            }
            help.tip.addDisplayEvent("icon",0,tipStr);
         }
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         petInfoVo = param1 as PetInfoVo;
         petItemVo = petInfoVo.petItemVo;
         txtName.text = petItemVo.petName;
         txtLevel.text = petItemVo.level + "";
         container.removeChildren();
         getPetHeadByRid(container,petInfoVo.resourceId);
         isTeam = petItemVo.isTeam;
         if(isTeam == false)
         {
            isTeam = petItemVo.isPTTeam;
         }
         btn.visible = !isTeam;
         sex.gotoAndStop(petItemVo.sex);
         star.gotoAndStop(petItemVo.quality);
         this.setStatus();
         var _loc2_:String = Unify.getIdValue(petItemVo.id,petItemVo.id);
         var _loc4_:Boolean = ItemVoManager.getIns().hasConfigVoById(_loc2_,"PetQualityUp");
         if(_loc4_)
         {
            petup = ItemVoManager.getIns().getConfigVoById(_loc2_,"PetQualityUp") as PetQualityUpVo;
         }
         btn.buttonIsEnabled(_loc4_);
         _loc2_ = "";
         if(SelectPetCmd.p1Vo)
         {
            _loc2_ = Unify.getIdValue(petItemVo.id,SelectPetCmd.p1Vo.petItemVo.id);
            _loc3_ = petItemVo.sex == SelectPetCmd.p1Vo.petItemVo.sex;
         }
         else if(SelectPetCmd.p2Vo)
         {
            _loc2_ = Unify.getIdValue(petItemVo.id,SelectPetCmd.p2Vo.petItemVo.id);
            _loc3_ = petItemVo.sex == SelectPetCmd.p2Vo.petItemVo.sex;
         }
         if(_loc2_ != "")
         {
            _loc4_ = ItemVoManager.getIns().hasConfigVoById(_loc2_,"PetQualityUp");
            if(_loc3_)
            {
               btn.buttonIsEnabled(false);
            }
            else
            {
               btn.buttonIsEnabled(_loc4_);
            }
         }
         if(SelectPetCmd.p1Vo && SelectPetCmd.p2Vo)
         {
            btn.buttonIsEnabled(false);
         }
      }
      
      public function get petVo() : PetInfoVo
      {
         return petInfoVo;
      }
      
      override public function dispose() : void
      {
         if(btn)
         {
            petInfoVo = null;
            petItemVo = null;
            removeMcBtnEvent(btn);
            btn.dispose();
            btn = null;
         }
      }
   }
}

