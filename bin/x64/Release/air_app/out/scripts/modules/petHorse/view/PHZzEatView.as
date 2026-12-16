package modules.petHorse.view
{
   import com.ywxgame.utils.ColorConst;
   import flash.text.TextField;
   import models.vo.PetConfigVO;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class PHZzEatView extends PHAttributeView
   {
      
      protected var eatItem:EatItem;
      
      public var hasBadNum:Boolean = true;
      
      public function PHZzEatView()
      {
         super();
         this.setPosition(0,0);
      }
      
      override protected function initMainPanel() : void
      {
         this.mainPanel = this.addMovieClip("zzEatPanel");
         this.createTitleText(283,493,370,"",677,"center",14);
         this.help = new BasicHelp(this.mainPanel);
         this.help.tip.addDisplayEvent("btn_retain",679);
         this.help.tip.addDisplayEvent("btn_change",680);
         this.buttonModeHandler(false,false);
      }
      
      override protected function initialization() : void
      {
         super.initialization();
         propMessage.visible = false;
      }
      
      override public function updateItem() : void
      {
         super.updateItem();
         hasBadNum = true;
      }
      
      override protected function initText() : void
      {
         tm = new TextAttrManager(this);
         tm.hpMax = tm.createText(327,119,140);
         tm.reHP = tm.createText(505,119,140);
         tm.atk = tm.createText(327,146,140);
         tm.phyDef = tm.createText(505,146,140);
         tm.hpQualification = tm.createText(607,219,35,23,14,0,true);
         tm.reHpQualification = tm.createText(607,246,35,23,14,0,true);
         tm.atkQualification = tm.createText(607,274,35,23,14,0,true);
         tm.defQualification = tm.createText(607,301,35,23,14,0,true);
      }
      
      override protected function initView() : void
      {
         super.initView();
         this.initEatItem();
      }
      
      protected function initEatItem() : void
      {
         eatItem = new EatItem();
         eatItem.setData(1);
         eatItem.displayRank(291,388,4);
         eatItem.newAddEventListener("event-click",onSend);
         this.addChild(eatItem);
      }
      
      override protected function initProgress() : void
      {
         txtSm = createTextField(389,219,189,21,"center",14);
         txtHx = createTextField(389,247,189,21,"center",14);
         txtGj = createTextField(389,273,189,21,"center",14);
         txtFy = createTextField(389,298,189,21,"center",14);
         sm_progress = getMcProgress(mainPanel["sm_progress"]);
         hx_progress = getMcProgress(mainPanel["hx_progress"]);
         gj_progress = getMcProgress(mainPanel["gj_progress"]);
         fy_progress = getMcProgress(mainPanel["fy_progress"]);
      }
      
      override protected function updateTips() : void
      {
         tm.hpMax.text = "" + Unify.round(petInfoVo.uservo.allhpMax);
         tm.atk.text = "" + Unify.round(petInfoVo.uservo.allatk);
         tm.reHP.text = "" + Unify.round(petInfoVo.uservo.allreHP);
         tm.phyDef.text = "" + Unify.round(petInfoVo.uservo.allphyDef);
      }
      
      override public function updateGenius() : void
      {
      }
      
      override public function refreshBag() : void
      {
      }
      
      override protected function createNumPage(param1:int) : void
      {
      }
      
      protected function buttonModeHandler(param1:Boolean, param2:Boolean) : void
      {
         this.buttonIsGray(this.getBtn("btn_retain"),!param1);
         this.buttonIsGray(this.getBtn("btn_change"),!param2);
      }
      
      public function update1(param1:Object) : void
      {
         var newAttrs:Array;
         var count:int;
         var o:Object;
         var value:int;
         var data:Object = param1;
         var checkCount:* = function(param1:int):void
         {
            count += param1 > 0 ? 1 : -1;
            if(param1 <= 0)
            {
               hasBadNum = true;
            }
         };
         eatItem.update();
         newAttrs = data.newAttrs;
         count = 0;
         hasBadNum = false;
         for each(o in newAttrs)
         {
            value = int(o.val);
            switch(o.attr)
            {
               case "hpQualification":
                  value -= petItemVo.hpQualification;
                  checkCount(value);
                  this.setTextValue(tm.hpQualification,value);
                  break;
               case "reHpQualification":
                  value -= petItemVo.reHpQualification;
                  this.setTextValue(tm.reHpQualification,value);
                  checkCount(value);
                  break;
               case "atkQualification":
                  value -= petItemVo.atkQualification;
                  this.setTextValue(tm.atkQualification,value);
                  checkCount(value);
                  break;
               case "defQualification":
                  value -= petItemVo.defQualification;
                  this.setTextValue(tm.defQualification,value);
                  checkCount(value);
            }
         }
         if(count == -newAttrs.length)
         {
            this.buttonModeHandler(true,false);
         }
         else if(count == newAttrs.length)
         {
            this.buttonModeHandler(false,true);
         }
         else
         {
            this.buttonModeHandler(true,true);
         }
      }
      
      protected function setTextValue(param1:TextField, param2:Number) : void
      {
         var _loc4_:Number = param2 > 0 ? 62470 : 16711680;
         var _loc3_:String = param2 > 0 ? "+" : "";
         param1.htmlText = TipsManager.selectColor(_loc3_ + param2,ColorConst.string(_loc4_));
      }
      
      public function clear() : void
      {
         tm.hpQualification.text = "";
         tm.reHpQualification.text = "";
         tm.atkQualification.text = "";
         tm.defQualification.text = "";
         this.buttonModeHandler(false,false);
      }
      
      protected function onSend(param1:MoonEvent) : void
      {
         var array:Array;
         var data:Object;
         var uvo:PetConfigVO;
         var v:String;
         var e:MoonEvent = param1;
         var start:* = function():void
         {
            sendMessage("4",clickPropBody.prop.ID);
            clear();
         };
         if(hasBadNum == false)
         {
            this.alert(943);
            return;
         }
         clickPropBody = e.data as PropBody;
         array = clickPropBody.prop.propVo.attributeV1.split(";");
         data = {};
         uvo = petInfoVo.configVo;
         data["hpQualification"] = petItemVo.hpQualification == uvo.hpQuaMax;
         data["atkQualification"] = petItemVo.atkQualification == uvo.atkQuaMax;
         data["defQualification"] = petItemVo.defQualification == uvo.defQuaMax;
         data["reHpQualification"] = petItemVo.reHpQualification == uvo.reHpQuaMax;
         if(array.length == 1)
         {
            if(data[array[0]])
            {
               alert(681,"属性满不可以修改");
               return;
            }
         }
         else
         {
            for each(v in array)
            {
               if(data[v])
               {
                  againSure(682,"有一个是满的，是否继续洗？").backFunction = start;
                  return;
               }
            }
         }
         start();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

