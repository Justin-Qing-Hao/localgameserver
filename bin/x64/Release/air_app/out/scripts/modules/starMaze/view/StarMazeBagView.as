package modules.starMaze.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.AttributeValue;
   import modules.utils.CreateComponent;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import xingdou.MazeDungeonManager;
   import xingdou.MazePropVO;
   
   public class StarMazeBagView extends BasicViewNumPage
   {
      
      protected var fightPower:NumberCom;
      
      protected var resistMc:MovieClip;
      
      protected var tm:TextAttrManager;
      
      protected var datas:Vector.<MazePropVO>;
      
      public function StarMazeBagView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("bagPanel");
         onePageNum = 25;
         super.render();
         resistMc = this.mainPanel["resistMc"];
         this.createText();
         propMessage = this.createPropBodyMessage(409,121,onePageNum,5,5,5);
         fightPower = CreateComponent.getFightNumber(322,482,this);
         resistMc.addEventListener("mouseOver",onOver);
         this.update();
      }
      
      private function createText() : void
      {
         this.createTitleText(449,445,244,"幻境秘宝仅在星斗幻境中生效");
         tm = new TextAttrManager(this);
         tm.roleStarMaze();
      }
      
      public function update() : void
      {
         var userVo:UserVO;
         var round:*;
         var roleLevel:int;
         if(propMessage)
         {
            round = function(param1:Number):String
            {
               return "" + Math.round(param1);
            };
            datas = MazeDungeonManager.getIns().GetShenQis();
            createNumPageBar(datas.length,574,480);
            userVo = MazeDungeonManager.getIns().users[0];
            tm.hpMax.text = round(userVo.allhpMax);
            tm.atk.text = round(userVo.allatk);
            tm.reHP.text = round(userVo.allreHP);
            tm.mpMax.text = round(userVo.allmpMax);
            tm.phyDef.text = round(userVo.allphyDef);
            tm.reMP.text = round(userVo.allreMP);
            tm.hit.text = round(userVo.allhit);
            tm.critical.text = round(userVo.allcritical);
            tm.lucky.text = round(userVo.alllucky);
            tm.dodge.text = round(userVo.alldodge);
            tm.toughness.text = round(userVo.alltoughness);
            tm.guardian.text = round(userVo.allguardian);
            this.fightPower.number = userVo.fightPower;
            roleLevel = MazeDungeonManager.getIns().mazeDeploy.roleLevel;
            tm.level.text = Unify.getLevelFormat(roleLevel);
            tm.removeRects();
            tm.createRect(tm.level.x,tm.level.y,tm.level.width,0,20,0,"星斗大阵的基础属性锁定为" + roleLevel + "级的属性");
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:ItemVo = null;
         this.removePropBodyAll(propMessage);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc4_ = getArrayIndex(_loc5_);
            if(_loc4_ < total)
            {
               _loc2_ = int(datas[_loc4_].config.id);
               _loc3_ = new ItemVo(_loc2_,0);
               propMessage.propBodys[_loc5_].addPropByItemVo(_loc3_);
            }
            _loc5_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         var _loc10_:int = 0;
         var _loc9_:MazePropVO = null;
         var _loc7_:Object = null;
         var _loc5_:Object = null;
         var _loc3_:String = "";
         var _loc2_:Vector.<MazePropVO> = MazeDungeonManager.getIns().GetShenQis();
         var _loc11_:Array = [];
         _loc10_ = 0;
         while(_loc10_ < _loc2_.length)
         {
            if(_loc10_ < total)
            {
               _loc9_ = _loc2_[_loc10_];
               _loc7_ = {};
               for(var _loc4_:String in _loc9_.property)
               {
                  _loc7_[_loc4_] = _loc9_.property[_loc4_].value;
               }
               _loc11_.push(_loc7_);
            }
            _loc10_++;
         }
         var _loc6_:Object = AttributeValue.getArrayObjects(_loc11_,true);
         for(var _loc8_:String in _loc6_)
         {
            _loc5_ = _loc6_[_loc8_];
            _loc3_ += _loc5_.name + _loc5_.sign + _loc5_.num + "\n";
         }
         _loc3_ = _loc3_ == "" ? "无" : _loc3_;
         TipsManager.getIns().showSimple(_loc3_,resistMc);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

