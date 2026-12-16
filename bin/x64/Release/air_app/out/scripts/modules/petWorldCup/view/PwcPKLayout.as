package modules.petWorldCup.view
{
   import com.ywxgame.models.manager.PwcManager;
   import com.ywxgame.models.manager.RecordUserManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.DateModelManager;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class PwcPKLayout extends BasicView
   {
      
      private var allPets:Array = [];
      
      private var isFinal:int = 0;
      
      private var area:int;
      
      private var group:int;
      
      private var status:int;
      
      private var datas:Array;
      
      private var txtFirstName:TextField;
      
      private var txtTime:TextField;
      
      private var txtPower:TextField;
      
      private var petFirst:PetThree;
      
      private var petMy:PetThree;
      
      private var reportBtnContainer:MovieClip;
      
      private var data:Object;
      
      public var isShowFinal:Boolean = false;
      
      public function PwcPKLayout(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc1_:PetView = null;
         this.mainPanel = this.addMovieClip("layout");
         var _loc6_:Array = [16,8,4,2];
         _loc7_ = 0;
         while(_loc7_ < 4)
         {
            _loc4_ = int(_loc6_[_loc7_]);
            _loc3_ = [];
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc1_ = new PetView(this.getMc("b_" + _loc7_ + "_" + _loc5_));
               _loc1_.newAddEventListener("event-click",onClick);
               _loc3_.push(_loc1_);
               _loc5_++;
            }
            allPets.push(_loc3_);
            _loc7_++;
         }
         this.getBtn("btnLayout").addEventListener("click",onOpenLayout);
         txtFirstName = this.createTextField(399,15,118,25,"center",18,16777113);
         txtTime = this.createTextField(350,316,172,23,"center",14,0);
         txtPower = this.createTextField(25,56,116,25,"center",18);
         petFirst = new PetThree(this.getMc("petFirst"));
         petMy = new PetThree(this.getMc("petMy"));
         petMy.setTxtPower(txtPower);
         this.hides(["petMy","btnLayout","powerBg","txtPower"]);
         txtFirstName.text = "？？？";
         var _loc2_:MovieClip = this.getMc("reportBtnContainer");
         _loc2_.addEventListener("click",onOpenReport);
         _loc2_.addEventListener("mouseOver",onOverReport);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function onOverReport(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimpleById(872,param1.target as DisplayObject);
      }
      
      private function onOpenReport(param1:MouseEvent) : void
      {
         var _loc13_:Object = null;
         var _loc11_:Object = null;
         var _loc4_:Object = null;
         var _loc8_:Object = null;
         var _loc12_:String = param1.target.name;
         var _loc6_:Array = _loc12_.split("_");
         var _loc9_:String = _loc12_.split("btn_")[1];
         var _loc2_:int = int(_loc6_[1]);
         var _loc7_:int = int(_loc6_[2]);
         var _loc5_:int = int(_loc6_[3]);
         var _loc3_:Object = datas[_loc2_];
         var _loc10_:Object = _loc3_.battle[_loc9_];
         if(_loc10_ != null && PwcManager.getIns().timeOpen(_loc2_ + 1))
         {
            _loc13_ = _loc3_.users[_loc7_];
            _loc13_["pos"] = _loc7_;
            _loc11_ = _loc3_.users[_loc5_];
            _loc11_["pos"] = _loc5_;
            _loc4_ = [_loc13_,_loc11_];
            _loc8_ = {
               "battle":_loc10_,
               "users":_loc4_,
               "area":area,
               "groupId":_loc9_
            };
            Unify.sendNotification("OPEN_REPORT",_loc8_);
         }
         else
         {
            alert(875,"无战斗数据");
         }
      }
      
      private function onOpenLayout(param1:MouseEvent) : void
      {
         if(status == 0)
         {
            Unify.sendNotification("OPEN_LAYOUT",petMy.getPetEIds());
         }
         else
         {
            this.alert(0,"当前时间段不可布阵");
         }
      }
      
      private function hasCanShow(param1:int, param2:int) : Boolean
      {
         return param1 > param2 ? true : PwcManager.getIns().timeOpen(param2,3);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc14_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Object = null;
         var _loc4_:Object = null;
         var _loc11_:int = 0;
         var _loc2_:PetView = null;
         var _loc19_:Object = null;
         var _loc6_:Object = null;
         var _loc15_:int = 0;
         var _loc18_:Number = NaN;
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         var _loc7_:String = null;
         var _loc17_:Number = NaN;
         this.data = param1;
         datas = param1.data;
         group = param1.group;
         status = param1.status;
         if(status < 0)
         {
            status = 0;
         }
         area = param1.area;
         isFinal = param1.isFinal;
         var _loc12_:Array = [16,8,4,2];
         var _loc13_:Array = [];
         _loc14_ = 0;
         while(_loc14_ < 5)
         {
            _loc9_ = int(_loc12_[_loc14_]);
            _loc10_ = datas[_loc14_];
            _loc4_ = _loc10_["users"];
            _loc11_ = 0;
            while(_loc11_ < _loc9_)
            {
               _loc2_ = allPets[_loc14_][_loc11_];
               _loc2_.setData(null);
               _loc2_.setIsFinal(isShowFinal);
               if(_loc4_.length == _loc9_)
               {
                  if(isShowFinal == true)
                  {
                     if(hasCanShow(param1.group,_loc14_))
                     {
                        _loc2_.setData(_loc4_[_loc11_]);
                     }
                  }
                  else if(hasCanShow(param1.group,_loc14_))
                  {
                     _loc2_.setData(_loc4_[_loc11_]);
                  }
               }
               _loc11_++;
            }
            if(_loc14_ == 4)
            {
               _loc19_ = _loc4_[0];
               if(_loc19_ && hasCanShow(param1.group,_loc14_))
               {
                  petFirst.setData(_loc19_);
                  txtFirstName.text = Unify.getSimpleString(_loc19_.data.name);
               }
            }
            _loc14_++;
         }
         _loc10_ = datas[group];
         _loc9_ = int(_loc12_[group]);
         _loc4_ = _loc10_["users"];
         var _loc8_:Boolean = false;
         _loc11_ = 0;
         while(_loc11_ < _loc9_)
         {
            if(_loc4_.length == _loc9_)
            {
               _loc6_ = _loc4_[_loc11_];
               if(_loc6_.rid == RecordUserManager.getIns().currentRecordVo._id)
               {
                  _loc8_ = true;
                  petMy.setData(_loc6_);
               }
            }
            _loc11_++;
         }
         if(_loc8_)
         {
            this.shows(["petMy","btnLayout","powerBg"]);
         }
         else
         {
            this.hides(["petMy","btnLayout","powerBg"]);
         }
         var _loc16_:String = "";
         if(status == -1 || status == 0)
         {
            _loc15_ = 1259;
            _loc18_ = GameData.serverTime;
            _loc5_ = ["showTime_group","stopTime_group","jingcaiTime_group"];
            _loc3_ = 0;
            while(_loc3_ < _loc5_.length)
            {
               _loc7_ = _loc5_[_loc3_] + group;
               _loc7_ = PwcManager.getIns().helpVo[_loc7_];
               _loc17_ = DateModelManager.getIns().getTimeNumByTimeStr(_loc7_);
               if(_loc18_ <= _loc17_)
               {
                  _loc16_ = PwcManager.getIns().getTimeStr(_loc7_);
                  _loc15_ = 1259 + _loc3_;
                  break;
               }
               _loc3_++;
            }
         }
         else if(status == 1 || status == 2)
         {
            _loc15_ = 870;
            _loc16_ = PwcManager.getIns().timeFight(status == 1 ? group : group + 1);
         }
         else if(status == 3)
         {
            _loc15_ = 871;
         }
         if(isFinal == 1 && PwcManager.getIns().isFinal == false)
         {
            _loc15_ = 871;
         }
         txtTime.text = Unify.tip(_loc15_,_loc16_);
      }
      
      override public function dispose() : void
      {
         if(reportBtnContainer)
         {
            reportBtnContainer.removeEventListener("click",onOpenReport);
            reportBtnContainer.removeEventListener("mouseOver",onOverReport);
            this.getBtn("btnLayout").removeEventListener("click",onOpenLayout);
            reportBtnContainer = null;
         }
         super.dispose();
      }
   }
}

import com.wdcgame.net.AssetsURL;
import com.ywxgame.models.manager.PetHorseManager;
import com.ywxgame.models.manager.PwcManager;
import flash.display.Bitmap;
import flash.display.Loader;
import flash.display.MovieClip;
import flash.events.Event;
import flash.events.MouseEvent;
import flash.net.URLRequest;
import flash.text.TextField;
import models.managers.DateModelManager;
import modules.basic.BasicListItem;
import modules.utils.Unify;
import org.moon.TipsManager;

class PetView extends BasicListItem
{
   
   protected var pets:Array;
   
   protected var playerName:String = "";
   
   protected var data:Object;
   
   protected var light:MovieClip;
   
   protected var isFinal:Boolean = false;
   
   public function PetView(param1:MovieClip)
   {
      this.mainPanel = param1;
      super(param1);
   }
   
   override protected function initialization() : void
   {
      txtName = this.createTextField(48,15,52,21,"left",14);
      if(mainPanel.light)
      {
         this.light = mainPanel.light;
         this.light.gotoAndStop(int(mainPanel.name.split("_")[1]) < 2 ? 1 : 2);
         this.hide("light");
         this.hide("icon");
      }
      this.mainPanel.addChild(txtName);
      this.mainPanel.addEventListener("mouseOver",onOver);
      this.mainPanel.addEventListener("click",onClick);
      this.mainPanel.addEventListener("mouseOut",onOut);
   }
   
   public function setIsFinal(param1:Boolean) : void
   {
      isFinal = param1;
      if(PwcManager.getIns().helpVo.area == 1 && isFinal == false)
      {
         this.mainPanel.removeEventListener("click",onClick);
      }
   }
   
   protected function onOver(param1:MouseEvent) : void
   {
      var _loc2_:String = null;
      if(pets != null)
      {
         _loc2_ = getTips();
         TipsManager.getIns().showSimple(_loc2_,mainPanel);
         this.show("light");
      }
   }
   
   protected function onOut(param1:MouseEvent) : void
   {
      this.hide("light");
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var tip:String;
      var e:MouseEvent = param1;
      if(PwcManager.getIns().canGuess)
      {
         if(data == null)
         {
            return;
         }
         if(data.group.split("_")[1] != PwcManager.getIns().helpVo.group)
         {
            return;
         }
         if(PwcManager.getIns().helpVo.group >= Unify.tip(893).split(";").length)
         {
            return;
         }
         tip = PwcManager.getIns().getGuessTips(data.data.name);
         againSure(0,tip).backFunction = (function():*
         {
            var callBack:Function;
            return callBack = function():void
            {
               newDispatchEvent("event-click",{"rid":data.rid});
               TipsManager.getIns().removeTips();
            };
         })();
      }
   }
   
   protected function setImageGray() : void
   {
      var _loc2_:Boolean = data.result == 0;
      var _loc1_:int = int(this.mainPanel.name.split("_")[1]);
      var _loc4_:String = PwcManager.getIns().getCurrGroupTime(_loc1_ + 1);
      var _loc5_:int = PwcManager.getIns().helpVo.gapTime * 3;
      var _loc3_:Number = DateModelManager.getIns().getTimeNumByTimeStr(_loc4_);
      _loc3_ += _loc5_;
      if(DateModelManager.getIns().getServerTimeMaxTime(_loc3_))
      {
         this.imageIsGray(mainPanel,_loc2_);
      }
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc6_:Object = null;
      var _loc8_:int = 0;
      var _loc4_:Object = null;
      var _loc2_:int = 0;
      var _loc3_:int = 0;
      var _loc7_:Loader = null;
      var _loc5_:MovieClip = mainPanel["petIcon"];
      _loc5_.head.removeChildren();
      pets = null;
      if(param1 != null)
      {
         this.mainPanel.mouseEnabled = true;
         this.mainPanel.buttonMode = true;
         this.data = param1;
         _loc6_ = param1.data;
         if(_loc6_ == null)
         {
            txtName.text = "无效数据";
            return;
         }
         this.hide("icon");
         if(PwcManager.getIns().getHasGuessData(param1))
         {
            this.show("icon");
         }
         this.setImageGray();
         playerName = Unify.getSimpleString(_loc6_.name,15);
         txtName.text = Unify.getSimpleString(playerName,3,".",false,true);
         pets = _loc6_.pets;
         if(pets)
         {
            _loc8_ = 0;
            while(_loc8_ < 1)
            {
               _loc4_ = pets[_loc8_];
               _loc2_ = int(_loc4_.facadeId || 0);
               if(_loc2_ > 0)
               {
                  _loc3_ = PetHorseManager.getIns().getResourceId(_loc2_,_loc4_.sex);
                  getPetHeadByRid(_loc5_.head,_loc3_);
               }
               else
               {
                  getPetHead(_loc5_.head,_loc4_.id,_loc4_.sex);
               }
               _loc8_++;
            }
         }
         else
         {
            _loc7_ = new Loader();
            _loc7_.contentLoaderInfo.addEventListener("complete",onWenHaoLoadComplete);
            _loc7_.load(new URLRequest(AssetsURL.getAssetsUrl("icon/head/petwc_wenhao.png")));
            _loc5_.head.addChild(_loc7_);
         }
      }
      else
      {
         txtName.text = "？？？";
      }
   }
   
   protected function onWenHaoLoadComplete(param1:Event) : void
   {
      param1.target.removeEventListener("complete",onWenHaoLoadComplete);
      var _loc2_:Bitmap = param1.target.content;
      _loc2_.smoothing = true;
   }
   
   protected function getTips() : String
   {
      var _loc2_:int = int(mainPanel.name.split("_")[1]);
      var _loc1_:Boolean = _loc2_ == PwcManager.getIns().currGroup;
      if(PwcManager.getIns().helpVo.area == 1 && isFinal == false)
      {
         _loc1_ = false;
      }
      return PwcManager.getIns().getTips(data,_loc1_);
   }
   
   override public function dispose() : void
   {
      this.mainPanel.removeEventListener("mouseOver",onOver);
      this.mainPanel.removeEventListener("click",onClick);
      this.mainPanel.removeEventListener("mouseOut",onOut);
      super.dispose();
   }
}

class PetThree extends PetView
{
   
   private var txtPower:TextField;
   
   private var petEIds:Array = [];
   
   public function PetThree(param1:MovieClip)
   {
      this.mainPanel = param1;
      this.mainPanel.addEventListener("mouseOver",onMoveOver);
      super(param1);
   }
   
   public function setTxtPower(param1:TextField) : void
   {
      this.txtPower = param1;
      mainPanel.addChild(param1);
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc7_:Object = null;
      var _loc3_:Number = NaN;
      var _loc8_:int = 0;
      var _loc5_:Object = null;
      var _loc6_:MovieClip = null;
      var _loc2_:int = 0;
      var _loc4_:int = 0;
      if(param1 != null)
      {
         this.data = param1;
         _loc7_ = param1.data;
         pets = _loc7_.pets;
         _loc3_ = 0;
         petEIds.length = 0;
         playerName = Unify.getSimpleString(_loc7_.name,15);
         _loc8_ = 0;
         while(_loc8_ < pets.length)
         {
            _loc5_ = pets[_loc8_];
            _loc6_ = mainPanel["p" + (int(_loc8_ + 1))];
            _loc6_.head.removeChildren();
            petEIds.push(_loc5_.entityId);
            _loc2_ = int(_loc5_.facadeId || 0);
            _loc3_ += _loc5_.fightPower;
            if(_loc2_ > 0)
            {
               _loc4_ = PetHorseManager.getIns().getResourceId(_loc2_,_loc5_.sex);
               getPetHeadByRid(_loc6_.head,_loc4_);
            }
            else
            {
               getPetHead(_loc6_.head,_loc5_.id,_loc5_.sex);
            }
            _loc8_++;
         }
         if(txtPower)
         {
            txtPower.text = "战力：" + _loc3_;
         }
      }
   }
   
   private function onMoveOver(param1:MouseEvent) : void
   {
      var _loc2_:String = null;
      if(pets != null)
      {
         _loc2_ = getTips();
         TipsManager.getIns().showSimple(_loc2_,mainPanel);
      }
   }
   
   public function getPetEIds() : Array
   {
      return petEIds;
   }
   
   override public function dispose() : void
   {
      this.mainPanel.removeEventListener("mouseOver",onMoveOver);
      super.dispose();
   }
}
