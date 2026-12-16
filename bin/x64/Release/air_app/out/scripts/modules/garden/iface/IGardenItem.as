package modules.garden.iface
{
   public interface IGardenItem
   {
      
      function playAction() : void;
      
      function playEffect() : void;
      
      function setData(param1:Object) : void;
      
      function updateData(param1:Object) : void;
      
      function removeData() : void;
      
      function get remainTime() : Number;
   }
}

