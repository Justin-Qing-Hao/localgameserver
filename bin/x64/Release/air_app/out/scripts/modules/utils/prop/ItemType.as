package modules.utils.prop
{
   import com.ywxgame.models.manager.DailyTaskManager;
   import com.ywxgame.models.manager.HaloManager;
   import com.ywxgame.models.manager.RechargeManager;
   import com.ywxgame.models.manager.UnionManager;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.module.ItemVoManager;
   
   public class ItemType
   {
      
      public static const ITEM:String = "item";
      
      public static const EQUIP:String = "equipment";
      
      public static const FASHION:String = "fashion";
      
      public static const WARDROBE:String = "wardrobe";
      
      public static const AMULET:String = "amulet";
      
      public static const TITLE:String = "title";
      
      public static const WING:String = "wing";
      
      public static const FAIRY:String = "fairy";
      
      public static const FEATHER:String = "feather";
      
      public static const COIN:String = "coin";
      
      public static const EXP:String = "exp";
      
      public static const SPIRIT:String = "spirit";
      
      public static const TICKET:String = "ticket";
      
      public static const ENERGY:String = "energy";
      
      public static const ROLE:String = "role";
      
      public static const PET:String = "pet";
      
      public static const PET_EGG:String = "petEgg";
      
      public static const PET_EXP:String = "petEXP";
      
      public static const PET_ATTR:String = "petAttr";
      
      public static const ITEM_COMMON:String = "item common";
      
      public static const ITEM_USE:String = "item use";
      
      public static const ITEM_COMMON_WH:String = "item common wh";
      
      public static const ITEM_USE_WH:String = "item use wh";
      
      public static const ITEM_COMMON_WH_SP:String = "item common wh spuer";
      
      public static const ITEM_USE_WH_SP:String = "item use wh spuer";
      
      public static const RUNE:String = "rune";
      
      public static const formationFlag:String = "formationFlag";
      
      public static const MONEY_UNION:String = "unionMoney";
      
      public static const MONEY_ARENA:String = "arenaMoney";
      
      public static const MONEY_ARENA_PET:String = "petArenaMoney";
      
      public static const MONEY_FAIRY:String = "fairyMoney";
      
      public static const MONEY_RECHARGE:String = "rechargeMoney";
      
      public static const MONEY_RECHARGE2:String = "rechargeMoney2";
      
      public static const MONEY_YUANXIAO:String = "yuanxiaoMoney";
      
      public static const MONEY_WORKERS:String = "workersMoney";
      
      public static const MONEY_TEACHER:String = "teacherMoney";
      
      public static const MONEY_STUDENT:String = "studentMoney";
      
      public static const MONEY_DAILYTASK:String = "dailyTaskMoney";
      
      public static const MONEY_HOLIDAY:String = "holidayMoney";
      
      public static const MONEY_GROWTH_EXP:String = "growthExp";
      
      public static const MONEY_FREEMAZE:String = "freeMazeMoney";
      
      public static const MONEY_TRIAL:String = "trialStone";
      
      public static const EXP_DAILYTASK:String = "dailyTaskExp";
      
      public static const MONEY_YUANBAO:String = "yuanbao";
      
      public static const MONEY_SWEEP:String = "sweepEnergy";
      
      public static const MONEY_JINGSHU:String = "jingshu";
      
      public static const MONEY_LINGYU:String = "lingyu";
      
      public static const MONEY_GUTOU:String = "gutou";
      
      public static const MONEY_QUXIE:String = "quxiefu";
      
      public static const MONEY_HALO:String = "haloMoney";
      
      public static const MONEY_BAOQUAN:String = "baoquan";
      
      public static const MONEY_PET_PVP:String = "petBtlMoney";
      
      public static const PET_LEITAI_POINT:String = "petLeitaiPoint";
      
      public static const PET_JINGCAI_POINT:String = "petJingcaiPoint";
      
      public static const ACHIEVE_POINTS:String = "achievementPoints";
      
      public static const ACTIVE_POINT:String = "activePoint";
      
      public static const BUFF:String = "buff";
      
      public static const ID_DUNGEON:String = "dungeonId";
      
      public static const ID_ITEM:String = "itemId";
      
      public static const CARD:String = "card";
      
      public static const ITEM_CARD:String = "ITEM_CARD";
      
      public static const PET_ELF:String = "petElf";
      
      public static const PET_FULU:String = "petBtlFuLu";
      
      public static const PET_TIANFU:String = "petBtlTianFu";
      
      public static const WEAPON_SPIRIT:String = "weaponSpirit";
      
      public static const EMOJI:String = "emoji";
      
      public static const VIP:String = "vip";
      
      public static const MAZEPROP:String = "mazeProp";
      
      public static const jingshu:String = "jingshu";
      
      public static const teacherMoney:String = "teacherMoney";
      
      public static const studentMoney:String = "studentMoney";
      
      public static const chapterEnergy:String = "chapterEnergy";
      
      public static const duelPoint:String = "duelPoint";
      
      public function ItemType()
      {
         super();
      }
      
      public static function isSeven(param1:String) : Boolean
      {
         switch(param1)
         {
            case "item":
            case "equipment":
            case "fashion":
            case "amulet":
            case "title":
            case "wing":
            case "fairy":
            case "feather":
            case "card":
            case "rune":
            case "formationFlag":
            case "petElf":
            case "petBtlFuLu":
            case "petBtlTianFu":
            case "weaponSpirit":
            case "emoji":
               break;
            default:
               return false;
         }
         return true;
      }
      
      public static function getTypeById(param1:int) : String
      {
         var _loc2_:int = ItemVoManager.getIns().getPropClass(param1);
         switch(_loc2_ - 11)
         {
            case 0:
               return "equipment";
            case 1:
               return "fashion";
            case 2:
               return "amulet";
            case 3:
               return "title";
            case 4:
               return "wing";
            case 6:
               return "pet";
            case 8:
               return "fairy";
            case 13:
               return "petElf";
            case 17:
               return "weaponSpirit";
            default:
               return "";
         }
      }
      
      public static function get moneyData() : Array
      {
         var _loc3_:Array = [];
         var _loc5_:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         var _loc6_:int = UnionManager.getIns().unionMoney;
         var _loc2_:int = DailyTaskManager.getIns().dailyTaskMoney;
         var _loc4_:int = HaloManager.getIns().haloMoney;
         var _loc1_:int = RechargeManager.getIns().baoquanCnt;
         _loc3_.push(getMoneyData("unionMoney",_loc6_));
         _loc3_.push(getMoneyData("energy",_loc5_.energy));
         _loc3_.push(getMoneyData("ticket",_loc5_.pointTicket));
         _loc3_.push(getMoneyData("spirit",_loc5_.spirit));
         _loc3_.push(getMoneyData("fairyMoney",_loc5_.fairyMoney));
         _loc3_.push(getMoneyData("arenaMoney",_loc5_.arenaMoney));
         _loc3_.push(getMoneyData("petArenaMoney",_loc5_.petArenaMoney));
         _loc3_.push(getMoneyData("petBtlMoney",_loc5_.petBtlM));
         _loc3_.push(getMoneyData("rechargeMoney",_loc5_.rechargeMoney));
         _loc3_.push(getMoneyData("rechargeMoney2",_loc5_.rechargeMoney2));
         _loc3_.push(getMoneyData("yuanxiaoMoney",_loc5_.yuanxiaoMoney));
         _loc3_.push(getMoneyData("workersMoney",_loc5_.workersMoney));
         _loc3_.push(getMoneyData("teacherMoney",_loc5_.teacherMoney));
         _loc3_.push(getMoneyData("studentMoney",_loc5_.studentMoney));
         _loc3_.push(getMoneyData("trialStone",_loc5_.trialStone));
         _loc3_.push(getMoneyData("yuanbao",_loc5_.yuanbao));
         _loc3_.push(getMoneyData("sweepEnergy",_loc5_.yuanbao));
         _loc3_.push(getMoneyData("jingshu",_loc5_.jingshu));
         _loc3_.push(getMoneyData("lingyu",_loc5_.lingyu));
         _loc3_.push(getMoneyData("gutou",_loc5_.gutou));
         _loc3_.push(getMoneyData("petLeitaiPoint",_loc5_.petLeitaiPoint));
         _loc3_.push(getMoneyData("petJingcaiPoint",_loc5_.petJingcaiPoint));
         _loc3_.push(getMoneyData("dailyTaskMoney",_loc2_));
         _loc3_.push(getMoneyData("haloMoney",_loc4_));
         _loc3_.push(getMoneyData("baoquan",_loc1_));
         return _loc3_;
      }
      
      private static function getMoneyData(param1:String, param2:Number) : Object
      {
         return {
            "type":param1,
            "name":getMoneyName(param1),
            "count":param2
         };
      }
      
      public static function getMoneyName(param1:String) : String
      {
         return ItemVoManager.getIns().getNameByCoinType(param1);
      }
   }
}

