package modules.jobRank.view
{
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicListItem;
   import modules.jobRank.model.JobRankProxy;
   import modules.utils.MenuManager;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class RankItem extends BasicListItem
   {
      
      protected var rankIcon:MovieClip;
      
      protected var head:MovieClip;
      
      protected var txtFeat:TextField;
      
      protected var txtBattle:TextField;
      
      protected var colors:Array = ["#FF0000","#FF6600","#CC6633","#5F1E05"];
      
      protected var txtTip:TipEvent;
      
      protected var rid:String;
      
      protected var uid:Number;
      
      protected var index:int = 0;
      
      protected var color:String;
      
      public function RankItem(param1:Sprite, param2:String)
      {
         super(param1,0,0,param2);
      }
      
      override protected function initialization() : void
      {
         mainPanel = addMovieClip("rankItem");
         rankIcon = mainPanel["rankIcon"];
         head = mainPanel["head"];
         rankIcon.gotoAndStop(1);
         this.initText();
         txtTip = new TipEvent(mainPanel);
      }
      
      protected function initText() : void
      {
         txtName = createTextField(99,9,138,25,"left",18);
         txtUnion = createTextField(248,9,117,25,"center",18);
         txtFight = createTextField(390,9,110,25,"center",18);
         txtRank = createTextField(-7,9,50,25,"center",18);
         txtName.text = txtUnion.text = txtFight.text = txtRank.text = "999999";
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = int(param1.rank);
         rankIcon.visible = false;
         txtRank.visible = false;
         if(JobRankProxy.isFristFight(param1.score,param1.charId))
         {
            _loc2_ = 0;
         }
         if(_loc2_ < 3)
         {
            color = colors[_loc2_];
            rankIcon.gotoAndStop(_loc2_ + 1);
            rankIcon.visible = true;
         }
         else
         {
            color = colors[3];
            txtRank.text = String(_loc2_ + 1);
            txtRank.visible = true;
         }
         txtName.htmlText = TipsManager.selectColor(Unify.getSimpleString(param1.name),color);
         txtFight.htmlText = TipsManager.selectColor(param1.score,color);
         head.head.removeChildren();
         this.setValue(param1,color);
         txtTip.removeAll();
         if(isPetRank(param1) == false)
         {
            rid = param1.id;
            index = rid.split("_c")[1];
            rid = rid.split("_c")[0];
            uid = rid.split("_")[0];
            if(rid.split("_a").length >= 2)
            {
               index = 0;
               rid = rid.split("_a")[0];
               uid = rid.split("_")[0];
            }
            else if(rid.split("_n").length >= 2)
            {
               index = rid.split("_c")[1].split("_")[0];
            }
            else
            {
               _loc3_ = rid.split("_");
               rid = _loc3_[0] + "_" + _loc3_[1];
            }
            txtTip.addRectEvent("2",TipEvent.getRect(txtName),0,"UID：" + uid + "\n单击查看个人资料");
            txtTip.addClickEvent("2",this.createMenu,1);
         }
      }
      
      protected function createMenu() : void
      {
         MenuManager.getIns().lookPersonMenu(txtName);
         MenuManager.getIns().backFunction = (function():*
         {
            var callBack:Function;
            return callBack = function(param1:Object):void
            {
               if(param1 == 0)
               {
                  Unify.sendNotification("CMD_PERSON_SHOW",{
                     "uid":uid,
                     "rid":rid,
                     "index":index
                  },"person");
               }
               else if(param1 == 1)
               {
                  Unify.sendNotification("CMD_PERSON_SHOW",{
                     "uid":uid,
                     "rid":rid,
                     "index":index
                  },"personalShow");
               }
            };
         })();
         TipsManager.getIns().removeTips();
      }
      
      protected function setValue(param1:Object, param2:String) : void
      {
         var _loc6_:String = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:String = null;
         if(isPetRank(param1))
         {
            _loc6_ = param1.petNickName;
            _loc6_ = _loc6_ != "" ? _loc6_ : ItemVoManager.getIns().getConfigVoById(param1.petId,"Pet").name;
            _loc6_ = Unify.getSimpleString(_loc6_);
            txtUnion.htmlText = TipsManager.selectColor(_loc6_ || "------",param2);
            _loc3_ = int(param1.facadeId || 0);
            if(_loc3_ > 0)
            {
               _loc5_ = PetHorseManager.getIns().getResourceId(_loc3_,param1.sex);
               getPetHeadByRid(head.head,_loc5_);
            }
            else
            {
               getPetHead(head.head,param1.petId,param1.sex);
            }
            head.head.scaleX = head.head.scaleY = 0.8;
         }
         else
         {
            _loc4_ = Unify.getSimpleString(param1.leagueName);
            txtUnion.htmlText = TipsManager.selectColor(_loc4_ || "------",param2);
            getRoleHead(head.head,param1.charId);
            head.head.scaleX = head.head.scaleY = 0.53;
         }
      }
      
      protected function isPetRank(param1:Object) : Boolean
      {
         return param1.hasOwnProperty("petNickName");
      }
      
      override public function dispose() : void
      {
         if(txtTip)
         {
            txtTip.dispose();
            txtTip = null;
         }
         super.dispose();
      }
   }
}

