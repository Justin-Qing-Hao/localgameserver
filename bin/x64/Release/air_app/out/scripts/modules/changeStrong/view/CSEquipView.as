package modules.changeStrong.view
{
   import com.ywxgame.models.manager.CSManager;
   import models.vo.module.StrongerShowVo;
   import models.vo.players.ItemVo;
   import modules.changeStrong.utils.LeftItem;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   
   public class CSEquipView extends ACSBasicView
   {
      
      public function CSEquipView()
      {
         super();
      }
      
      override protected function initData() : void
      {
         var part:String;
         var isFind:Boolean;
         var j:int;
         var itemVo:ItemVo;
         var parts:Array = CSManager.getIns().helpVo.equipment.split(";");
         var equips:Vector.<ItemVo> = userVo.equipments.realEquip;
         var i:int = 0;
         while(i < parts.length)
         {
            part = parts[i];
            isFind = false;
            j = 0;
            while(j < equips.length)
            {
               if(part == equips[j].part)
               {
                  isFind = true;
               }
               j = j + 1;
            }
            if(!isFind)
            {
               itemVo = new ItemVo(-1,0);
               itemVo.part = part;
               equips.push(itemVo);
            }
            i = i + 1;
         }
         equips.sort(function(param1:*, param2:*):int
         {
            var a:* = param1;
            var b:* = param2;
            var sort:* = function(param1:*):int
            {
               return parts.indexOf(param1.part);
            };
            return sort(a) - sort(b);
         });
         i = 0;
         while(i < 5)
         {
            j = 0;
            while(j < equips.length)
            {
               this.datas.push(equips[j]);
               j = j + 1;
            }
            i = i + 1;
         }
         createNumPage(this.datas.length);
      }
      
      override protected function onClickLeft(param1:MoonEvent) : void
      {
         var _loc4_:Object = null;
         currLeftItem = param1.data as LeftItem;
         var _loc2_:Object = param1.data.param;
         var _loc5_:StrongerShowVo = _loc2_.vo;
         var _loc3_:PropBody = PropBody(_loc2_.propBody);
         this.setShowVo(_loc5_);
         switch(_loc5_.resourcesType)
         {
            case 101:
               _loc4_ = CSManager.getIns().getEquipStrong(_loc3_);
               break;
            case 102:
               _loc4_ = CSManager.getIns().getEquipAdvance(_loc3_);
               break;
            case 103:
            case 104:
               _loc4_ = CSManager.getIns().getEquipInlay(_loc3_);
               break;
            case 105:
               if(_loc3_.prop.equipmentVo.recastAttr != "-1")
               {
                  _loc4_ = CSManager.getIns().getEquipRecast(_loc3_);
                  break;
               }
               this.cilckTip(0,_loc5_.describe3);
               return;
         }
         if(_loc4_)
         {
            this.updateRightTop(_loc4_);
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

