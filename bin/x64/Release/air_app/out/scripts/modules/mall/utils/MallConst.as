package modules.mall.utils
{
   public class MallConst
   {
      
      public static const MALL_BUY_MEDIATOR:String = "MALL_BUY_MEDIATOR";
      
      public static const UPDATE_TAB:String = "UPDATE_TAB";
      
      public static const BTN_CZ:String = "btn_zc";
      
      public static const BTN_TJ:String = "btn_tj";
      
      public static const BTN_DJ:String = "btn_dj";
      
      public static const BTN_SZ:String = "btn_sz";
      
      public static const BTN_CW:String = "btn_cw";
      
      public static const BTN_ZK:String = "btn_zk";
      
      public static const BTN_JR:String = "btn_jr";
      
      public static const BTN_CB:String = "btn_cb";
      
      public static const LABEL_NO:int = 0;
      
      public static const LABEL_XP:int = 1;
      
      public static const LABEL_RM:int = 2;
      
      public static const LABEL_ZK:int = 3;
      
      public static const LABEL_XG:int = 4;
      
      public static const TAB_ITEM:int = 1;
      
      public static const TAB_FASHION:int = 2;
      
      public static const TAB_PET:int = 3;
      
      public static const TAB_CZ:int = 4;
      
      public static const TAB_JR:int = 5;
      
      public static const TAB_CB:int = 6;
      
      public static var moduleName:String;
      
      public static var isRecommend:Boolean;
      
      public function MallConst()
      {
         super();
      }
      
      public static function get moneyName() : String
      {
         return MallConst.moduleName == "mall" ? "点券" : "元宝";
      }
      
      public static function get isMall() : Boolean
      {
         return MallConst.moduleName == "mall";
      }
   }
}

