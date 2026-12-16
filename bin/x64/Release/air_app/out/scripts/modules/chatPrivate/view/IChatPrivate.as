package modules.chatPrivate.view
{
   import com.ywxgame.face.IData;
   
   public interface IChatPrivate extends IData
   {
      
      function update() : void;
      
      function setProduct(param1:ChatPrivateProduct) : void;
   }
}

