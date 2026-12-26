package modules.refineEquip.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;

   public class REAStart extends BasicView
   {

      private var txt:TextField;

      private var _value:int;

      public function REAStart(param1:String)
      {
         super();
         this.moduleName = param1;
      }

      override protected function render() : void
      {
         mainPanel = addMovieClip("star");
         super.render();
         txt = this.createTextField(17,-1,13,21,"center",15,16777215,true,5905925);
      }

      public function set value(param1:int) : void
      {
         _value = param1;
         txt.text = String(param1);
      }

      public function get value() : int
      {
         return _value;
      }
   }
}
