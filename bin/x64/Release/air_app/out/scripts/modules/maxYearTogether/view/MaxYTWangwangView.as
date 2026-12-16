package modules.maxYearTogether.view
{
   import com.ywxgame.models.manager.MaxYearManager;
   import models.vo.module.ActivityVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   
   public class MaxYTWangwangView extends BasicView
   {
      
      private var vo:ActivityVo;
      
      public function MaxYTWangwangView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("wangwangPanel");
         super.render();
         this.update();
      }
      
      public function update() : void
      {
         vo = Unify.vo(MaxYearManager.getIns().getChildId(0),"Activity");
         var _loc1_:Boolean = MaxYearManager.getIns().redPointWang;
         this.getMc("icon").visible = !_loc1_;
         this.getBtn("btn_get").visible = _loc1_;
      }
      
      public function get param() : Object
      {
         return {"activeId":vo.id};
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

