package modules.jieQiActivity.view
{
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class QiuFenView extends ChuShuView
   {
      
      public function QiuFenView(param1:String)
      {
         super(param1);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("qiuFenPanel");
         this.initView(362,217,362,348);
      }
      
      override protected function createText() : void
      {
         this.createtTitleTextMultiline(234,124,540,60,TipsManager.align(Unify.tip(1220)),0,20,16773843,true,9191168);
         this.createTextField(309,446,364,25,"center",18,16773843,true,9191168).text = Unify.getEndTime(vo);
         txt1 = this.createTextField(671,211,90,23,"center",16,11096091);
         txt2 = this.createTextField(671,346,90,23,"center",16,11096091);
         txt1.text = Unify.tip(1221);
      }
   }
}

