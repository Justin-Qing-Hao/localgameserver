package modules.tenYama.view
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.ywxgame.utils.ColorConst;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.DungeonHelperVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.utils.Scale9Image;
   
   public class TenYamaTip extends BasicView
   {
      
      private var txt:TextField;
      
      private var txt2:TextField;
      
      private var tipBg:Scale9Image;
      
      public function TenYamaTip(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         tipBg = getScale9Image("tips-bg");
         tipBg.width = 167;
         tipBg.height = 137;
         this.addChild(tipBg);
         addMovieClip("tips-line",11,13);
         addMovieClip("tips-line",11,43);
         addMovieClip("tips-line",11,73);
         txt = TextManager.createTextMultiline(13,12,150,137,18,16777215,false,0,8);
         this.addChild(txt);
      }
      
      private function getScale9Image(param1:String) : Scale9Image
      {
         var _loc3_:MovieClip = getMovieClip(param1);
         var _loc2_:BitmapData = new BitmapData(_loc3_.width,_loc3_.height,true,0);
         _loc2_.draw(_loc3_);
         return new Scale9Image(_loc2_.clone());
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:DungeonHelperVo = ItemVoManager.getIns().getConfigVoById(int(param1),"DungeonHelper") as DungeonHelperVo;
         var _loc2_:Array = _loc5_.describe.split("n");
         var _loc3_:Array = ["#FF6600","#00CCFF","#099F1D"];
         var _loc4_:String = TipsManager.selectColors(_loc2_,_loc3_,true);
         txt.htmlText = _loc4_;
         txt.height = txt.textHeight + 10;
         tipBg.height = txt.textHeight + 30;
      }
      
      public function getOpen(param1:Object) : String
      {
         var _loc4_:LevelConfigVO = ItemVoManager.getIns().getLevelConfigVo(int(param1));
         var _loc3_:Array = [];
         var _loc2_:String = ItemVoManager.getIns().getLevelConfigName(int(_loc4_.prevId));
         _loc3_.push("开启条件：");
         _loc3_.push("1、通关" + Unify.getLJName(_loc2_));
         _loc3_.push("2、角色达到" + Unify.getLevelFormat(_loc4_.needLevel));
         var _loc5_:Array = ColorConst.strings(3);
         return TipsManager.selectColors(_loc3_,_loc5_,true);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

