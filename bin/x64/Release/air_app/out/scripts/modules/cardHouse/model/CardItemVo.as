package modules.cardHouse.model
{
   import com.wdcgame.utils.VoBasic;
   import models.vo.module.CardVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   
   public class CardItemVo extends VoBasic
   {
      
      public var propVo:PropVo;
      
      public var propItemVo:ItemVo;
      
      public var cardVo:CardVo;
      
      public var cardNextVo:CardVo;
      
      public var cardItemVo:ItemVo;
      
      public var order:int = 0;
      
      public var orderConfig:int = 0;
      
      public var orderLevel:int = 0;
      
      public function CardItemVo()
      {
         super();
      }
      
      public function setPropCard(param1:ItemVo, param2:PropVo, param3:CardVo) : void
      {
         this.propItemVo = param1;
         this.propVo = param2;
         this.cardVo = param3;
         if(param1)
         {
            this.order = 2;
         }
         cardNextVo = ItemVoManager.getIns().getConfigVoById(param3.nextCardId,"Card") as CardVo;
         this.orderConfig = param3.order;
      }
      
      public function setCardItemVo(param1:ItemVo) : void
      {
         this.order = 1;
         this.cardItemVo = param1;
         this.orderLevel = this.cardItemVo.level;
      }
   }
}

