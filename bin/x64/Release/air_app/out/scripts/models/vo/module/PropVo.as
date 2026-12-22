package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.RefineEquipManager;
   import modules.abc.AttrManager;
   
   public class PropVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var isConsume:int;
      
      public var isBattle:int;
      
      public var isUse:int;
      
      public var isSell:int;
      
      public var isFeed:int;
      
      public var isBatch:int;
      
      public var propType:int;
      
      public var propSubType:int;
      
      public var roleConditions:int;
      
      public var quality:int;
      
      public var userLevel:int;
      
      public var attributeT1:String;
      
      public var attributeV1:String;
      
      public var attributeT2:String;
      
      public var attributeV2:String;
      
      public var attributeT3:String;
      
      public var attributeV3:String;
      
      public var describe:String;
      
      public var price:Number;
      
      public var resourceId:int;
      
      public var shipEquId:Number;
      
      public var isAutoPick:Boolean;
      
      public var cd:Number = 0;
      
      public var nameType:String = "道具";
      
      public var bodySize:int;
      
      public var canUseBattleIds:Array;
      
      public var isCanChangeInBattle:int;
      
      public var order:int;
      
      public var handbookOrder:int;
      
      public function PropVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         if(id == 101000020 || id == 101000029)
         {
            isUse = 1;
            isBatch = 1;
            attributeT1 = "coin";
            attributeT2 = "direct";
            attributeV1 = id == 101000020 ? "trialStone" : "lingyu";
            attributeV2 = "1";
         }
      }

      // 灵玉的强化等级属于镶嵌槽，背包中的叠放数量只影响售价。
      public function tooltipDescription(data:Object) : String
      {
         if(propSubType != 3 || !ItemVoManager.getIns().hasConfigVoById(id,"SpiritOrbAtt")) return describe;
         var level:int = data && data.hasOwnProperty("level") ? int(data.level) : 0;
         var values:Object = RefineEquipManager.getIns().getSpiritOrbAttrsSplit(id,level);
         var lines:Array = [];
         var fields:IIterator = AttrManager.iterator;
         fields.reset();
         while(fields.hasNext())
         {
            var key:String = String(fields.next());
            if(!values.base.hasOwnProperty(key)) continue;
            var base:Number = values.base[key];
            var bonus:Number = values.add[key];
            var line:String = AttrManager.attributeToName(key) + "：" + (base + bonus);
            if(bonus > 0) line += " (" + base + "+" + bonus + ")";
            lines.push(line);
         }
         return lines.length ? lines.join("\n") : describe;
      }

      public function get clone() : PropVo
      {
         var _loc1_:PropVo = new PropVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

