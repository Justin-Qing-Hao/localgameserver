package modules.petHorse.view
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.PetConfigVO;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetCharacterVo;
   import models.vo.pet.PetItemVo;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.MenuManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McTabBar;
   
   public class PHAttributeView extends PHAbagView
   {
      
      protected var petCharacterVo:PetCharacterVo;
      
      protected var txtCharacter:TextField;
      
      protected var txtTz:TextField;
      
      protected var txtGg:TextField;
      
      protected var txtQl:TextField;
      
      protected var txtSm:TextField;
      
      protected var txtHx:TextField;
      
      protected var txtGj:TextField;
      
      protected var txtFy:TextField;
      
      protected var sm_progress:McProgressBar;
      
      protected var hx_progress:McProgressBar;
      
      protected var gj_progress:McProgressBar;
      
      protected var fy_progress:McProgressBar;
      
      protected var tm:TextAttrManager;
      
      protected var petCharacterTm:TextAttrManager;
      
      private var tabbar:McTabBar;
      
      protected var newItemVos:Array;
      
      protected var btnPetElf:SimpleButton;
      
      private var recordNum:int = -1;
      
      protected var petElfBag:PetElfBag;
      
      public function PHAttributeView()
      {
         super();
         this.setPosition(491,93);
      }
      
      override protected function render() : void
      {
         this.initMainPanel();
         super.render();
         this.initView();
      }
      
      protected function initMainPanel() : void
      {
         mainPanel = addMovieClip("attributePanel");
      }
      
      protected function initText() : void
      {
         tm = new TextAttrManager(this);
         petCharacterTm = new TextAttrManager(this);
         txtCharacter = createTextField(3,36,326,23,"left");
         txtTz = createTextField(3,100,110,23,"left");
         txtGg = createTextField(111,100,110,23,"left");
         txtQl = createTextField(220,100,110,23,"left");
         btnPetElf = this.getBtn("btnPetElf");
         btnPetElf && (btnPetElf.visible = false);
      }
      
      protected function initView() : void
      {
         this.initText();
         this.initProgress();
         petElfBag = new PetElfBag();
         petElfBag.newAddEventListener("BAG_EXTEND",onExtend);
         petElfBag.newAddEventListener("event-click",onClick);
         if(mainPanel["btn1"])
         {
            tabbar = getMcTabBar(["btn1","btn2"]);
            tabbar.tabbarIndex = 0;
         }
      }
      
      protected function onExtend(param1:MoonEvent) : void
      {
         this.newDispatchEvent("BAG_EXTEND",param1.data);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:ItemVo = param1.data.itemVo;
         this.newDispatchEvent("event-click",{
            "type":1,
            "id":_loc2_.id,
            "petEntityId":petItemVo.entityId,
            "itemVo":_loc2_
         });
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         petElfBag.removeFromParent();
         this.checkShow();
         if(tabbar.tabbarIndex === 0)
         {
            Unify.sendNotification("CMD_SELECT_BAG",null,"OPEN_PH_ATTRIBUTE_MEDIATOR");
         }
         else
         {
            this.addChild(petElfBag);
            petElfBag.initBag();
         }
      }
      
      private function checkShow() : void
      {
         numPagebar && (numPagebar.visible = tabbar.tabbarIndex == 0);
         btnPetElf && (btnPetElf.visible = tabbar.tabbarIndex == 1);
      }
      
      override public function setBagData(param1:*) : void
      {
         super.setBagData(param1);
         this.checkShow();
      }
      
      protected function initProgress() : void
      {
         txtSm = createTextField(91,167,189,21,"center",14);
         txtHx = createTextField(91,194,189,21,"center",14);
         txtGj = createTextField(91,221,189,21,"center",14);
         txtFy = createTextField(91,246,189,21,"center",14);
         sm_progress = getMcProgress(mainPanel["sm_progress"]);
         hx_progress = getMcProgress(mainPanel["hx_progress"]);
         gj_progress = getMcProgress(mainPanel["gj_progress"]);
         fy_progress = getMcProgress(mainPanel["fy_progress"]);
      }
      
      override public function updateItem() : void
      {
         if(petInfoVo == null)
         {
            return;
         }
         super.updateItem();
         updateProgress();
         updateGenius();
         updateTips();
         if(tabbar)
         {
            tabbar.tabbarIndex = 0;
         }
      }
      
      protected function updateTips() : void
      {
         petCharacterVo = ItemVoManager.getIns().getConfigVoById(petInfoVo.petItemVo.character,"PetCharacter") as PetCharacterVo;
         txtCharacter.text = petCharacterVo.name;
         petCharacterTm.removeRects();
         petCharacterTm.createRect(txtCharacter.x,txtCharacter.y,txtCharacter.width,0,20,0,petCharacterVo.describe);
         tm.removeRects();
         tm.createRect(3,100,110,0,20,0,ItemVoManager.getIns().getTipsContentById(147) + "\n基础体质范围：" + petInfoVo.configVo.physical.replace(";","~"));
         tm.createRect(111,100,110,0,20,0,ItemVoManager.getIns().getTipsContentById(148) + "\n基础根骨范围：" + petInfoVo.configVo.bone.replace(";","~"));
         tm.createRect(220,100,110,0,20,0,ItemVoManager.getIns().getTipsContentById(149) + "\n基础潜力范围：" + petInfoVo.configVo.capacity.replace(";","~"));
      }
      
      public function updateGenius() : void
      {
         var _loc1_:PetItemVo = petInfoVo.petItemVo;
         txtTz.text = "体质 " + _loc1_.physicalMin + _loc1_.getFosterByIndex(0);
         txtGg.text = "根骨 " + _loc1_.boneMin + _loc1_.getFosterByIndex(1);
         txtQl.text = "潜力 " + _loc1_.capacityMin + _loc1_.getFosterByIndex(2);
      }
      
      public function updateProgress() : void
      {
         var _loc2_:PetConfigVO = petInfoVo.configVo;
         var _loc1_:PetItemVo = petInfoVo.petItemVo;
         sm_progress.value = _loc1_.hpQualification / _loc2_.hpQuaMax;
         hx_progress.value = _loc1_.reHpQualification / _loc2_.reHpQuaMax;
         gj_progress.value = _loc1_.atkQualification / _loc2_.atkQuaMax;
         fy_progress.value = _loc1_.defQualification / _loc2_.defQuaMax;
         txtSm.text = _loc1_.hpQualification + "/" + _loc2_.hpQuaMax;
         txtHx.text = _loc1_.reHpQualification + "/" + _loc2_.reHpQuaMax;
         txtGj.text = _loc1_.atkQualification + "/" + _loc2_.atkQuaMax;
         txtFy.text = _loc1_.defQualification + "/" + _loc2_.defQuaMax;
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:Array = null;
         clickPropBody = param1.currentTarget as PropBody;
         if(clickPropBody.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(clickPropBody.prop,clickPropBody,tipType);
         }
         else if(clickPropBody.parent == propMessage)
         {
            TipsManager.getIns().removeTips();
            _loc2_ = [4];
            if(tabbar && tabbar.tabbarIndex == 1)
            {
               _loc2_ = [1];
            }
            MenuManager.getIns().commonMenu(clickPropBody.prop,MaterialManager.getIns().getClass("menu_button_text"),_loc2_);
            MenuManager.getIns().backFunction = menuBackFunction;
         }
      }
      
      override protected function menuBackFunction(param1:String) : void
      {
         var uvo:PetConfigVO;
         var array:Array;
         var i:Number;
         var pVo:PetItemVo;
         var str:String = param1;
         var backFunction:* = function():void
         {
            sendMessage(str,id);
         };
         var prop:Prop = clickPropBody.prop;
         var id:int = prop.ID;
         if(prop.propType == 1707)
         {
            if(petItemVo.level == userVo.level)
            {
               CreateComponent.createAutoWarnBar("宠物已经满级",3,151);
               return;
            }
         }
         else if(prop.propType == 1710)
         {
            str = "-1";
         }
         else if(prop.propType == 1709)
         {
            uvo = petInfoVo.configVo;
            array = [];
            uvo = petInfoVo.configVo;
            array = [];
            pVo = petInfoVo.petItemVo;
            array.push(pVo.physicalMin >= int(uvo.physical.split(";")[1]));
            array.push(pVo.boneMin >= int(uvo.bone.split(";")[1]));
            array.push(pVo.capacityMin >= int(uvo.capacity.split(";")[1]));
            if(id == 101709001)
            {
               i = 0;
               while(i < array.length)
               {
                  if(array[i])
                  {
                     againSure(443).backFunction = backFunction;
                     return;
                  }
                  i = i + 1;
               }
            }
            else
            {
               i = id - 101709002;
               if(array[i])
               {
                  againSure(443).backFunction = backFunction;
                  return;
               }
            }
         }
         this.recordNum = recordPage;
         sendMessage(str,id);
      }
      
      protected function sendMessage(param1:String, param2:int) : void
      {
         if(!tabbar || tabbar.tabbarIndex === 0)
         {
            this.newDispatchEvent("event-click",{
               "type":param1,
               "id":param2,
               "entityId":petItemVo.entityId,
               "targetType":"pet"
            });
         }
         else
         {
            this.newDispatchEvent("event-click",{
               "type":param1,
               "id":param2,
               "petEntityId":petItemVo.entityId,
               "itemVo":clickPropBody.prop.itemVo
            });
         }
      }
      
      public function updatePetElf() : void
      {
         if(tabbar)
         {
            if(petElfBag)
            {
               petElfBag.updateItem();
            }
         }
      }
      
      override public function refreshBag() : void
      {
         super.refreshBag();
         if(this.recordNum >= 0)
         {
            if(numPagebar)
            {
               numPagebar.tabbarIndex = recordNum;
               recordNum = -1;
            }
         }
      }
      
      override public function dispose() : void
      {
         if(tm)
         {
            if(tm)
            {
               tm.dispose();
            }
            if(petCharacterTm)
            {
               petCharacterTm.dispose();
            }
            if(sm_progress)
            {
               sm_progress.dispose();
               hx_progress.dispose();
               gj_progress.dispose();
               fy_progress.dispose();
            }
            propMessage.removeFromParent(true);
            tm = null;
            petCharacterTm = null;
            sm_progress = null;
            hx_progress = null;
            gj_progress = null;
            fy_progress = null;
            propMessage = null;
         }
         super.dispose();
      }
   }
}

import models.configs.CommonConfig;
import modules.backpack.view.BagView;

class PetElfBag extends BagView
{
   
   public function PetElfBag()
   {
      super();
   }
   
   override protected function render() : void
   {
      types = ["petElf"];
      typeNames = ["真灵背包"];
      onePageNum = 10;
      propMessage = createPropBodyMessage(3,310,onePageNum,5,7,6);
      this.createBarNum();
   }
   
   override protected function updateSpirit() : void
   {
   }
   
   override protected function createBarNum() : void
   {
      bm.type = types[0];
      var _loc1_:int = bm.itemMax + CommonConfig.petElfMaxNum;
      _loc1_ = _loc1_ > CommonConfig.petElfMaxNum2 ? CommonConfig.petElfMaxNum2 : _loc1_;
      this.createNumPageBar(_loc1_,160,438);
   }
   
   override protected function getIndexData(param1:String) : String
   {
      return 10 + param1;
   }
   
   public function initBag() : void
   {
      if(this.propMessage)
      {
         recordPage = 0;
         updateViewer(recordPage);
      }
   }
   
   public function update() : void
   {
      bm.type = types[0];
      if(this.propMessage)
      {
         updateViewer(recordPage);
      }
   }
   
   public function updateMore() : void
   {
      bm.type = types[0];
      if(this.propMessage)
      {
         numPagebar.tabbarIndex = 0;
      }
   }
   
   override protected function updateViewer(param1:int) : void
   {
      if(propMessage)
      {
         this.setBmType();
         super.updateViewer(param1);
      }
   }
   
   protected function setBmType() : void
   {
      bm.type = types[0];
   }
   
   override public function dispose() : void
   {
      super.dispose();
   }
}
