package modules.fashion.view
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.ywxgame.face.IClear;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.FashionGradeVo;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class FashionAItem extends BasicView implements IClear
   {
      
      private var txtExp:TextField;
      
      private var txtLevel:TextField;
      
      private var preload:McProgressBar;
      
      private var bgmc:MovieClip;
      
      private var propBody:PropBody;
      
      private var currVo:FashionGradeVo;
      
      private var nextVo:FashionGradeVo;
      
      private var level:int;
      
      private var basicValue:int;
      
      private var currValue:int;
      
      private var totalValue:int;
      
      private var grade:String;
      
      private var currId:int;
      
      private var timeCurr:Number;
      
      private var timeData:Object;
      
      private var isNoBasic:Boolean;
      
      public var expRemain:int = 0;
      
      public var isSelfRemove:Boolean = true;
      
      public var addValue:int = 0;
      
      public var recordTime:Number = 0;
      
      public function FashionAItem(param1:MovieClip, param2:Boolean = false)
      {
         super();
         this.mainPanel = param1;
         this.bgmc = mainPanel["bgmc"];
         this.isNoBasic = param2;
         preload = getMcProgress(mainPanel["loadmc"]);
         txtExp = createTextField(20,106,95,18,"center",12,16777215);
         txtLevel = createTextField(32,7,66,20,"center",14);
         mainPanel.addChild(txtExp);
         mainPanel.addChild(txtLevel);
         preload.value = 0;
         propMessage = createPropBodyMessage(36,32,1);
         mainPanel.addChild(propMessage);
         propBody = propMessage.propBodys[0];
         propBody.addEquipName("时装");
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
         }
         else if(isSelfRemove)
         {
            this.newDispatchEvent("event-click",itemVo);
            clearData();
            ApplicationFacade.getInstance().sendNotification("CLOSE_LIGHT");
         }
      }
      
      public function clearView() : void
      {
         TipsManager.getIns().removeTips();
         removePropBodyAll(propMessage);
         propBody.icon.visible = true;
         txtExp.text = "";
         txtLevel.text = "";
         preload.value = 0;
         addValue = 0;
      }
      
      public function clearData() : void
      {
         clearView();
         if(propBody.prop == null)
         {
            dispatchEventHandler(null);
         }
      }
      
      public function setData(param1:Object, param2:Boolean = false) : void
      {
         var _loc3_:ItemVo = null;
         clearData();
         if(param1)
         {
            _loc3_ = param1 as ItemVo;
            if(param2)
            {
               _loc3_ = _loc3_.clone;
            }
            currId = _loc3_.id;
            propBody.addPropByItemVo(_loc3_);
            propBody.icon.visible = false;
            initExp();
            addPropBodyEvent(propMessage);
            dispatchEventHandler(param1);
            timeCurr = _loc3_.expiredTime;
            timeData = {"time":timeCurr};
            recordTime = timeCurr;
         }
      }
      
      private function initExp() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         level = itemVo.level;
         if(ItemVoManager.getIns().hasConfigVoById(level + 1,"FashionGrade"))
         {
            grade = propBody.prop.fashionVo.fashionGrade;
            currVo = ItemVoManager.getIns().getConfigVoById(level,"FashionGrade") as FashionGradeVo;
            nextVo = ItemVoManager.getIns().getConfigVoById(level + 1,"FashionGrade") as FashionGradeVo;
            currValue = itemVo.exp;
            totalValue = nextVo[grade];
            _loc1_ = itemVo.exp - currVo[grade];
            _loc2_ = totalValue - currVo[grade];
            txtExp.text = _loc1_ + "/" + _loc2_;
            preload.value = _loc1_ / _loc2_;
            txtLevel.text = level > 0 ? currVo.describe : propBody.prop.Quality.text;
            this.checkMaxLevel(level);
         }
         basicValue = currValue;
      }
      
      public function setLevelAndVo(param1:int) : void
      {
         itemVo.level = param1;
         currVo = ItemVoManager.getIns().getConfigVoById(itemVo.level,"FashionGrade") as FashionGradeVo;
         nextVo = ItemVoManager.getIns().getConfigVoById(itemVo.level + 1,"FashionGrade") as FashionGradeVo;
      }
      
      public function setExp(param1:int, param2:int) : void
      {
         var _loc9_:Array = null;
         var _loc6_:Object = null;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         if(param2 == 1)
         {
            currValue += param1;
            addValue += param1;
         }
         else
         {
            currValue -= param1;
            addValue -= param1;
         }
         updatePropById(currId);
         var _loc3_:int = currValue;
         var _loc4_:int = totalValue;
         itemVo.level = level;
         if(currValue >= totalValue)
         {
            _loc9_ = ItemVoManager.getIns().getConfigVosByKey("FashionGrade");
            Unify.arraySortByParam(_loc9_,"id");
            _loc6_ = _loc9_[CommonConfig.fashionRefineMaxLev];
            _loc5_ = int(_loc6_[grade]);
            if(currValue >= _loc5_)
            {
               _loc5_ = int(_loc9_[CommonConfig.fashionRefineMaxLev + 1][grade]);
               this.setLevelAndVo(CommonConfig.fashionRefineMaxLev);
            }
            else
            {
               _loc8_ = 0;
               while(_loc8_ < _loc9_.length)
               {
                  _loc6_ = _loc9_[_loc8_];
                  _loc5_ = int(_loc6_[grade]);
                  if(_loc5_ > currValue)
                  {
                     this.setLevelAndVo(_loc6_.id - 1);
                     break;
                  }
                  _loc8_++;
               }
            }
            checkUpdate();
            _loc3_ = currValue - currVo[grade];
            _loc4_ = _loc5_ - currVo[grade];
         }
         else
         {
            currVo = ItemVoManager.getIns().getConfigVoById(itemVo.level,"FashionGrade") as FashionGradeVo;
            nextVo = ItemVoManager.getIns().getConfigVoById(itemVo.level + 1,"FashionGrade") as FashionGradeVo;
            _loc5_ = int(nextVo[grade]);
            _loc3_ = currValue - currVo[grade];
            _loc4_ = _loc5_ - currVo[grade];
            _loc3_ = _loc3_ > 0 ? _loc3_ : 0;
            _loc4_ = _loc4_ > 0 ? _loc4_ : 0;
         }
         txtExp.text = _loc3_ + "/" + _loc4_;
         preload.value = _loc3_ / _loc4_;
         txtLevel.text = currVo.describe;
         propBody.prop.itemVo.exp = currValue;
         if(itemVo.level == CommonConfig.fashionRefineMaxLev)
         {
            expRemain = _loc3_;
            checkMaxLevel(itemVo.level);
         }
         else
         {
            expRemain = 0;
         }
         var _loc7_:int = CommonConfig.fashionRefineMaxLev;
         if(itemVo.level > _loc7_)
         {
            currVo = ItemVoManager.getIns().getConfigVoById(_loc7_,"FashionGrade") as FashionGradeVo;
            nextVo = ItemVoManager.getIns().getConfigVoById(_loc7_ + 1,"FashionGrade") as FashionGradeVo;
            currValue = currVo[grade];
            _loc5_ = int(nextVo[grade]);
            expRemain = propBody.prop.itemVo.exp - currValue;
            itemVo.level = CommonConfig.fashionRefineMaxLev;
            propBody.prop.itemVo.exp = currValue;
            preload.value = 0;
            txtExp.text = "0/" + (int(_loc5_ - currValue));
            txtLevel.text = currVo.describe;
         }
      }
      
      private function checkMaxLevel(param1:int) : void
      {
         if(param1 == CommonConfig.fashionRefineMaxLev)
         {
            preload.value = 1;
            txtExp.text = "满级";
         }
      }
      
      public function calcLevel(param1:ItemVo) : Boolean
      {
         var _loc8_:int = 0;
         var _loc5_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:FashionVo = ItemVoManager.getIns().getConfigVoById(param1.id) as FashionVo;
         var _loc2_:FashionVo = ItemVoManager.getIns().getConfigVoById(_loc7_.originalFashionId) as FashionVo;
         _loc4_ = param1.exp - _loc2_.fashionExp;
         _loc4_ = _loc4_ + this.itemVo.exp;
         var _loc9_:Array = ItemVoManager.getIns().getConfigVosByKey("FashionGrade");
         var _loc6_:int = CommonConfig.fashionRefineMaxLev + 1;
         Unify.arraySortByParam(_loc9_,"id");
         _loc8_ = 0;
         while(_loc8_ < _loc9_.length)
         {
            _loc5_ = _loc9_[_loc8_];
            _loc3_ = int(_loc5_[grade]);
            if(_loc4_ < _loc3_)
            {
               if(_loc5_.id > _loc6_)
               {
                  return true;
               }
               break;
            }
            _loc8_++;
         }
         return false;
      }
      
      private function checkUpdate() : void
      {
         var _loc1_:int = 0;
         if(itemVo.level >= propBody.prop.fashionVo.fashionMaxLev)
         {
            _loc1_ = propBody.prop.fashionVo.nextFashionId;
            if(_loc1_ != -1)
            {
               updatePropById(_loc1_);
               checkUpdate();
            }
         }
      }
      
      private function updatePropById(param1:int) : void
      {
         var _loc2_:FashionVo = ItemVoManager.getIns().getConfigVoById(param1) as FashionVo;
         itemVo.buildFromObject(_loc2_.cloneToObject());
         itemVo.type = "fashion";
         propBody.addPropByItemVo(itemVo);
         grade = propBody.prop.fashionVo.fashionGrade;
      }
      
      private function dispatchEventHandler(param1:Object) : void
      {
         this.newDispatchEvent("change",param1);
      }
      
      public function get itemVo() : ItemVo
      {
         if(propBody.prop)
         {
            return propBody.prop.itemVo;
         }
         return null;
      }
      
      public function get fashionVo() : FashionVo
      {
         if(propBody.prop)
         {
            return propBody.prop.fashionVo;
         }
         return null;
      }
      
      public function update() : void
      {
         setData(itemVo);
      }
      
      public function getIsNoBasic() : Boolean
      {
         return isNoBasic;
      }
      
      public function setTime(param1:Number, param2:Number, param3:String, param4:*) : void
      {
         var name:String;
         var setTimeCurr:*;
         var time:Number = param1;
         var id:Number = param2;
         var eId:String = param3;
         var type:* = param4;
         if(ItemVoManager.getIns().getPropName(id) == ItemVoManager.getIns().getPropName(itemVo.id))
         {
            setTimeCurr = function(param1:Number):void
            {
               timeCurr = param1;
               itemVo.expiredTime = timeCurr;
            };
            if(type > 0)
            {
               timeData[eId] = time;
            }
            else
            {
               delete timeData[eId];
               timeCurr = 0;
            }
            for(name in timeData)
            {
               if(timeData[name] == -1)
               {
                  setTimeCurr(timeData[name]);
                  break;
               }
               if(timeData[name] >= timeCurr)
               {
                  setTimeCurr(timeData[name]);
               }
            }
         }
      }
      
      public function hideBg() : void
      {
         bgmc.visible = false;
      }
      
      override public function dispose() : void
      {
         removePropBodyAll(propMessage);
      }
   }
}

