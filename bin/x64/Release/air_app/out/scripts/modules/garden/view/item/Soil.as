package modules.garden.view.item
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.GardenLandVo;
   import models.vo.module.ItemVoManager;
   import modules.garden.model.GardenProxy;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   
   public class Soil extends BasicGardenItem
   {
      
      private var plant:Plant;
      
      private var fruit:Fruit;
      
      private var time:ITime;
      
      private var txtTime:TextField;
      
      private var mcTime:MovieClip;
      
      private var _currRemainTime:Number = 0;
      
      private var timeName:String;
      
      private var gvo:GardenLandVo;
      
      public var status:int = 0;
      
      public const CLOSE:int = 0;
      
      public const OPEN:int = 1;
      
      public const WORK:int = 2;
      
      public const UNCONFIG:int = 3;
      
      public function Soil(param1:MovieClip)
      {
         mainPanel = param1;
         mainPanel.stop();
         setConfig();
         super();
      }
      
      private function setConfig() : void
      {
         var _loc1_:int = int(mainPanel.name.substr(1,1)) + 1;
         gvo = ItemVoManager.getIns().getConfigVoById(_loc1_,"GardenLand") as GardenLandVo;
         this.initStatus();
         timeName = TimeFactory.getIns().timeName;
      }
      
      private function initStatus() : void
      {
         this.status = 0;
         if(gvo.unionLev > UnionManager.getIns().myUnionInfo.level)
         {
            status = 3;
         }
      }
      
      override protected function initialization() : void
      {
         plant = new Plant();
         fruit = new Fruit();
         plant.setFruit(fruit);
         mainPanel.addChild(plant);
         mcTime = mainPanel["mcTime"];
         txtTime = createTextField(0,1,76,1,"center",18,16763904,true);
         mcTime.addChild(txtTime);
         mcTime.visible = false;
      }
      
      override public function setData(param1:Object) : void
      {
         super.setData(param1);
         fruit.setData(param1);
         plant.setData(param1);
         time = TimeFactory.getIns().createTime(timeName);
         time.showNum = 3;
         time.setBackFunction(onTime);
         if(remainTime > 0)
         {
            mcTime.visible = true;
            time.setTimeStart(remainTime / 1000);
            mcTime["btn_removeCd"].visible = GardenProxy.gardenSeverVo.isMyGarden;
         }
         else
         {
            removeTime();
         }
      }
      
      private function removeTime() : void
      {
         if(soilVo)
         {
            mcTime.visible = false;
            _currRemainTime = 0;
            TimeFactory.getIns().removeTime(timeName);
         }
      }
      
      public function get removeCdTicket() : int
      {
         return int(Math.ceil(remainTime / 3600000) * GardenProxy.gardenConfigVo.matureTicketScale);
      }
      
      public function get removeCdParam() : Object
      {
         return {
            "plantId":soilVo.plantId,
            "soilIndex":soilVo.soilPos,
            "ticket":removeCdTicket
         };
      }
      
      public function get isSeed() : Boolean
      {
         return remainTime > 0;
      }
      
      public function get noRipeNum() : Number
      {
         return int(plantVo.fruiCount - soilVo.fertilizeNum - 1);
      }
      
      public function get isRemove() : Boolean
      {
         if(currRemainTime == 0)
         {
            return svo.pickNum > 0;
         }
         return true;
      }
      
      public function get isPick() : Boolean
      {
         if(currRemainTime == 0)
         {
            return svo.pickNum == 0;
         }
         return false;
      }
      
      private function onTime(param1:Object) : void
      {
         txtTime.text = param1.show;
         _currRemainTime = param1.value * 1000;
         plant.growUp(_currRemainTime);
         if(param1.value == 0)
         {
            removeTime();
         }
      }
      
      public function get currRemainTime() : Number
      {
         return _currRemainTime;
      }
      
      public function open(param1:int) : void
      {
         mainPanel.gotoAndStop(param1);
      }
      
      public function get isOpen() : Boolean
      {
         return mainPanel.currentFrame == 2;
      }
      
      override public function playAction() : void
      {
         plant.playAction();
      }
      
      override public function playEffect() : void
      {
         plant.playEffect();
      }
      
      override public function removeData() : void
      {
         this.initStatus();
         mainPanel.gotoAndStop(1);
         plant.removeData();
         removeTime();
         super.removeData();
      }
      
      override public function dispose() : void
      {
         removeTime();
         super.dispose();
      }
   }
}

