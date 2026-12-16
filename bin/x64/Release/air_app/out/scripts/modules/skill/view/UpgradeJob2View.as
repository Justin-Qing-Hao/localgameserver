package modules.skill.view
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.net.AssetsURL;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.net.URLRequest;
   import flash.text.TextField;
   import models.vo.module.ChangeJobVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class UpgradeJob2View extends BasicView
   {
      
      private var txtTip:TextField;
      
      private var txtName:TextField;
      
      protected var skillZD:PropMessage;
      
      protected var vo:ChangeJobVo;
      
      protected var cartoon:MovieClip;
      
      protected var loader:Loader;
      
      public function UpgradeJob2View()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("upradeJob2");
         super.render();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(849);
         loader = new Loader();
         txtName = this.createTextField(282,133,133,28,"center",20);
         txtTip = TextManager.createTextMultiline(569,209,159,60,18);
         this.addChild(txtTip);
         var _loc1_:TextField = TextManager.createTextMultiline(530,404,252,300,16);
         this.addChild(_loc1_);
         _loc1_.text = Unify.tip(838);
         skillZD = createPropBodyMessageSkill(279,430,2,2,25,0,"skill_main");
         propMessage = this.createPropBodyMessage(618,271,1);
         this.update();
      }
      
      protected function createPropBodyMessageSkill(param1:int = 0, param2:int = 0, param3:int = 1, param4:int = 0, param5:Number = 0, param6:Number = 0, param7:String = null) : PropMessage
      {
         var _loc8_:PropMessage = new PropMessage(MaterialManager.getIns().getClass(param7),param3,param4,param5,param6);
         mainPanel.addChild(_loc8_);
         _loc8_.x = param1;
         _loc8_.y = param2;
         return _loc8_;
      }
      
      private function addCartoon() : void
      {
         var _loc1_:String = null;
         if(vo.showSkill != "-1")
         {
            _loc1_ = AssetsURL.getAssetsUrl(vo.showSkill);
            loader.load(new URLRequest(_loc1_));
            loader.x = 344;
            loader.y = 355;
            mainPanel.addChild(loader);
         }
      }
      
      public function setData(param1:Object) : void
      {
         this.vo = param1 as ChangeJobVo;
         this.addCartoon();
         this.update();
      }
      
      protected function update() : void
      {
         var _loc1_:Array = null;
         var _loc9_:int = 0;
         var _loc7_:Prop = null;
         var _loc6_:SkillConfigVO = null;
         var _loc8_:ItemVo = null;
         var _loc3_:PropBody = null;
         var _loc4_:ConsumeVo = null;
         var _loc2_:Number = NaN;
         var _loc5_:String = null;
         if(vo && mainPanel)
         {
            txtName.text = vo.targetName;
            removePropBodyAll(skillZD);
            removePropBodyAll(propMessage);
            _loc1_ = vo.skillId.split(";");
            _loc9_ = 0;
            while(_loc9_ < _loc1_.length)
            {
               _loc7_ = new Prop(_loc1_[_loc9_]);
               _loc6_ = ItemVoManager.getIns().getSkillVo(_loc1_[_loc9_]);
               _loc7_.skillVo = _loc6_;
               skillZD.propBodys[_loc9_].addProp(_loc7_);
               _loc9_++;
            }
            _loc8_ = new ItemVo(Number(vo.consume_subType),Number(vo.consume_count));
            _loc3_ = propMessage.propBodys[0];
            _loc3_.addPropByItemVo(_loc8_);
            _loc4_ = ConsumeManager.getIns().getShowValues(vo)[0];
            _loc3_.addFenShu(_loc4_.numFormat,_loc4_.colorItem);
            addPropBodyEvent(skillZD);
            addPropBodyEvent(propMessage);
            _loc2_ = vo.roleLev;
            _loc5_ = LevelModelManager.getIns().getLevelByID(vo.dungeonId).name;
            txtTip.htmlText = TipsManager.align(Unify.tip(839,[_loc2_,_loc5_]));
         }
      }
      
      public function get targetId() : Number
      {
         return Number(vo.targetId);
      }
   }
}

