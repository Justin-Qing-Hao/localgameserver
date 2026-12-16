package modules.activityAlone.view
{
   import modules.activityAlone.iface.IActivityAlone;
   import modules.activityAlone.iface.IActivityAloneFactory;
   
   public class ActivtiyAloneFactory implements IActivityAloneFactory
   {
      
      private var product:IActivityAlone;
      
      public function ActivtiyAloneFactory()
      {
         super();
      }
      
      public function create(param1:String) : IActivityAlone
      {
         switch(param1)
         {
            case "christmas":
               product = new Christmas();
               break;
            case "nianShou":
               product = new NianShou();
               break;
            case "bullKing":
               product = new BullKing();
               break;
            case "xingTian":
               product = new XingTian();
               break;
            case "xiongShou":
               product = new XiongShou();
               break;
            case "zhongYuanJie":
               product = new ZhongYuanJie();
               break;
            case "moLong":
               product = new MoLong();
               break;
            case "catch_chick":
               product = new CatchChick();
               break;
            case "fightGm":
               product = new FightGm();
               break;
            case "fightGm2":
               product = new FightGm2();
               break;
            case "xieWukong":
               product = new XieWukong();
               break;
            case "midAutFight":
               product = new MidAutFight();
               break;
            case "xieTangSeng":
               product = new XieTangSeng();
               break;
            case "xieLongnv":
               product = new XieLongnv();
               break;
            case "xieYangjian":
               product = new XieYangjian();
               break;
            case "xieBajie":
               product = new XieBajie();
               break;
            case "xieShaseng":
               product = new XieShaseng();
         }
         return product;
      }
   }
}

