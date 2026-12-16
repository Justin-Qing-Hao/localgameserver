package modules.garden.view.item
{
   import flash.text.TextField;
   import models.vo.module.GardenPlantVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.garden.model.SoilVo;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.utils.Scale9Image;
   
   public class GardenTipsView extends BasicView
   {
      
      protected var background:Scale9Image;
      
      private var texts:Array = [];
      
      public var remainTime:Number = 0;
      
      public function GardenTipsView()
      {
         super();
         background = MaterialManager.getIns().getScale9Image("tips_background");
         background.width = 240;
         background.height = 100;
         this.addChild(background);
      }
      
      protected function setTextField(param1:String, param2:Number = 0, param3:Number = 0, param4:uint = 6233605, param5:int = 16, param6:Boolean = true, param7:Boolean = false) : TextField
      {
         var _loc8_:TextField = TextManager.createTextField(param2,param3,220,20,"left",param5,param4,param7);
         _loc8_.text = param1;
         this.addChild(_loc8_);
         texts.push(_loc8_);
         return _loc8_;
      }
      
      private function removeText() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < texts.length)
         {
            this.removeChild(texts[_loc1_]);
            _loc1_++;
         }
         texts.length = 0;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc7_:Object = null;
         var _loc5_:int = 0;
         removeText();
         var _loc17_:SoilVo = param1 as SoilVo;
         var _loc15_:GardenPlantVo = ItemVoManager.getIns().getConfigVoById(_loc17_.plantId,"GardenPlant") as GardenPlantVo;
         var _loc10_:int = -10;
         var _loc11_:int = 20;
         var _loc9_:int = 0;
         var _loc16_:String = ItemVoManager.getIns().getConfigVoById(_loc17_.plantId,"GardenPlant").name;
         var _loc2_:TextField = setTextField(_loc16_,_loc11_,_loc10_ += 30,0,22);
         var _loc3_:int = 4;
         var _loc13_:Number = remainTime;
         var _loc12_:int = Math.floor(_loc3_ - _loc13_ / _loc17_.needTime * _loc3_);
         var _loc14_:Array = ["种子期","成长期","成长期","成长期","成熟期"];
         var _loc6_:String = "（" + _loc14_[_loc12_] + "）";
         _loc2_.htmlText = "<font color=\'#000000\'>" + _loc16_ + "</font>" + "<font size=\'14\' color=\'#333366\'>" + _loc6_ + "</font>";
         if(_loc17_.waterUser)
         {
            _loc7_ = Unify.getSameArray(_loc17_.waterUser);
            setTextField("浇灌仙露：",_loc11_,_loc10_ += 25,15553536,18);
            for(var _loc4_:String in _loc7_)
            {
               _loc5_ = int(_loc7_[_loc4_]);
               setTextField(Unify.getSimpleString(_loc4_) + "浇灌" + _loc5_ + "次",_loc11_ + 20,_loc10_ += 25);
            }
         }
         if(_loc17_.fertilizeUser)
         {
            _loc7_ = Unify.getSameArray(_loc17_.fertilizeUser);
            setTextField("浇灌琼浆：",_loc11_,_loc10_ += 25,15553536,18);
            for(_loc4_ in _loc7_)
            {
               _loc5_ = int(_loc7_[_loc4_]);
               setTextField(Unify.getSimpleString(_loc4_) + "浇灌" + _loc5_ + "次",_loc11_ + 20,_loc10_ += 25);
            }
         }
         var _loc8_:int = _loc17_.pickNum + _loc17_.fertilizeNum;
         if(_loc12_ == _loc14_.length - 1)
         {
            setTextField("已成熟：" + (int(1 - _loc17_.pickNum)) + "个",_loc11_,_loc10_ += 25);
            setTextField("已收获：" + _loc8_ + "个",_loc11_,_loc10_ += 25);
            setTextField("未成熟：" + (int(_loc15_.fruiCount - _loc8_)) + "个",_loc11_,_loc10_ += 25);
         }
         setTextField("点击可以对该植物进行操作",_loc11_,_loc10_ += 25);
         background.height = _loc10_ += 50;
      }
   }
}

