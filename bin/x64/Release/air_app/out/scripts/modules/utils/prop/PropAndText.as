package modules.utils.prop
{
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TipsManager;

   public class PropAndText extends BasicView
   {

      protected var txt:TextField;

      protected var propBody:PropBody;

      protected var tipShow:int = 0;

      public function PropAndText(param1:int = 0)
      {
         super();
         propMessage = this.createPropBodyMessage();
         propBody = propMessage.propBodys[0];
         propBody.getPropBg().visible = false;
         if(param1 > 0)
         {
            propId = param1;
         }
      }

      public function setLeft(param1:int = 18, param2:uint = 16777215) : void
      {
         txt = this.createTextField(-100,20,100,25,"right",param1,param2);
      }

      public function setRight(param1:int = 18, param2:uint = 16777215) : void
      {
         txt = this.createTextField(56,20,100,25,"left",param1,param2);
      }

      public function commonRight() : void
      {
         this.setRight(16,6233605);
         this.setTxtXY(27,5);
         this.setPropSize(0.5);
         this.updateBag();
      }

      public function commonLeft() : void
      {
         this.setLeft(16,6233605);
         this.setTxtXY(-27,5);
         this.setPropSize(0.5);
         this.updateBag();
      }

      public function setText(param1:TextField) : void
      {
         this.txt = param1;
         this.addChild(param1);
      }

      public function setTxtXY(param1:Number, param2:Number) : void
      {
         txt.x = param1;
         txt.y = param2;
      }

      public function set propId(param1:Number) : void
      {
         propBody.addPropByItemVo(new ItemVo(param1,0));
      }

      public function get propId() : Number
      {
         if(propBody.prop)
         {
            return propBody.prop.ID;
         }
         return 0;
      }

      public function setPropSize(param1:Number) : void
      {
         propBody.scale = param1;
      }

      public function set value(param1:String) : void
      {
         txt.text = param1;
      }

      public function updateBag() : void
      {
         txt.text = "" + Unify.getItemNumById(propId);
      }

      public function showTip(param1:int = 0) : void
      {
         this.tipShow = param1;
         this.removePBEvent(propBody);
         this.addPBEvent(propBody);
      }

      override protected function showTipsManager(param1:PropBody) : void
      {
         if(this.tipShow == 0)
         {
            TipsManager.getIns().ShowPropTips(param1.prop,param1,tipType);
         }
         else if(this.tipShow == 1)
         {
            TipsManager.getIns().showSimple(param1.prop.Name + ":" + txt.text,param1);
         }
      }
   }
}
