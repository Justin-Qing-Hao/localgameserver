package modules.freeMaze.view.item
{
   import modules.utils.prop.Prop;
   
   public class Prop extends BasicItem
   {
      
      public function Prop()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.addChild(new modules.utils.prop.Prop(id));
      }
   }
}

