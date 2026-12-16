package modules.changeStrong.view
{
   import com.ywxgame.models.manager.CSManager;
   import models.vo.module.StrongerShowVo;
   import models.vo.players.ItemVo;
   import modules.changeStrong.utils.LeftItem;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   
   public class CSFabaoView extends ACSBasicView
   {
      
      public function CSFabaoView()
      {
         super();
      }
      
      override protected function initData() : void
      {
         var _loc2_:Array = CSManager.getIns().helpVo.equipment.split(";");
         var _loc1_:ItemVo = userVo.equipments.amulet;
         if(_loc1_ == null)
         {
            _loc1_ = new ItemVo(-1,0);
            _loc1_.part = "amulet";
         }
         this.datas.push(_loc1_,_loc1_,_loc1_,_loc1_,_loc1_);
         createNumPage(this.datas.length);
      }
      
      override protected function onClickLeft(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         currLeftItem = param1.data as LeftItem;
         var _loc2_:Object = param1.data.param;
         var _loc5_:StrongerShowVo = _loc2_.vo;
         var _loc4_:int = _loc5_.resourcesType;
         this.setShowVo(_loc5_);
         switch(_loc4_ - 201)
         {
            case 0:
               _loc3_ = CSManager.getIns().getFabaoStrong(PropBody(_loc2_.propBody));
               break;
            case 1:
               _loc3_ = CSManager.getIns().getFabaoAdvance(PropBody(_loc2_.propBody));
               break;
            case 2:
               _loc3_ = CSManager.getIns().getFabaoWash(PropBody(_loc2_.propBody),0);
               break;
            case 3:
               _loc3_ = CSManager.getIns().getFabaoInlay(PropBody(_loc2_.propBody));
               break;
            case 4:
               _loc3_ = CSManager.getIns().getFabaoWash(PropBody(_loc2_.propBody),1);
         }
         if(_loc3_)
         {
            this.updateRightTop(_loc3_);
            this.selectLight(param1.data);
         }
         else
         {
            this.hideRight();
            this.cilckTip(0,_loc5_.describe2);
         }
      }
   }
}

