package modules.mall.view
{
   import modules.mall.iface.IMall;
   import modules.mall.iface.IMallFactory;
   
   public class MallFactory implements IMallFactory
   {
      
      private var mall:IMall;
      
      public function MallFactory()
      {
         super();
      }
      
      public function create(param1:String) : IMall
      {
         switch(param1)
         {
            case "btn_zc":
               mall = new MallCz();
               break;
            case "btn_sz":
               mall = new MallSz();
               break;
            default:
               mall = new MallPt();
         }
         return mall;
      }
   }
}

