package models.proxys
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.net.vo.AssetVO;
   import models.GameData;
   import models.managers.ModelManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PreloadProxy extends Proxy
   {
      
      public function PreloadProxy()
      {
         super("PreloadProxy",data);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         loadcg();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      private function loadcg() : void
      {
         var _loc1_:String = AssetsURL.PATH + "assets/data/gameresources_20261221_1.xml";
         AssetManager.getIns().loadAsset(_loc1_,"bytes",onc2);
      }
      
      private function onc2(... rest) : void
      {
         var _loc5_:AssetVO = null;
         var _loc4_:String = null;
         var _loc7_:AssetItem = rest[0];
         var _loc8_:XML = XML(_loc7_.data);
         var _loc9_:Vector.<AssetVO> = new Vector.<AssetVO>();
         for each(var _loc6_ in _loc8_.preload.item)
         {
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc6_.url,_loc6_.type,{"name":_loc6_.name.toString()});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc6_.url);
            _loc9_.push(_loc5_);
            if(_loc6_.name.toString() == "config")
            {
               ModelManager.CurrCg = _loc6_.url;
            }
         }
         for each(var _loc2_ in _loc8_.town.item)
         {
            _loc2_.url = AssetsURL.PATH + _loc2_.url;
            _loc5_ = new AssetVO(_loc2_.url,_loc2_.type,{"name":_loc2_.name.toString()});
            ResourceManager.getIns().addAssetVo(_loc5_,false,null);
         }
         for each(var _loc3_ in _loc8_.other.item)
         {
            _loc3_.url = AssetsURL.PATH + _loc3_.url;
            _loc5_ = new AssetVO(_loc3_.url,_loc3_.type,{"name":_loc3_.name.toString()});
            ResourceManager.getIns().addAssetVo(_loc5_,false,null);
         }
         if(GameData.isDebug || GameData.isTestLocal)
         {
            _loc4_ = "assets/cg/output/MAi.xml";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"MAi"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/Behavior.xml";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"Behavior"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/Common.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"Common"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/Role.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"Role"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/DungeonRole.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"DungeonRole"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/DungeonTryPlay.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"DungeonTryPlay"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/Skill.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"Skill"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/Resource.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"Resource"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/Dungeon.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"Dungeon"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/DungeonActivity.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"DungeonActivity"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/Card.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"Card"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/Landform.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"Landform"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/DungeonItem.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"DungeonItem"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/Monster.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"Monster"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/MonsterRole.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"MonsterRole"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/Npc.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"Npc"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/Buff.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"Buff"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/BuffBuy.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"BuffBuy"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/DungeonGrade.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"DungeonGrade"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/DungeonTower.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"DungeonTower"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/Pet.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"Pet"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/MazeProp.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"MazeProp"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/BuffScene.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"BuffScene"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/Magicweapon.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"Magicweapon"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/MagicweaponEffect.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"MagicweaponEffect"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/SecretSkill.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"SecretSkill"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
            _loc4_ = "assets/cg/output/FashionEffects.json";
            _loc5_ = new AssetVO(AssetsURL.PATH + _loc4_,"bytes",{"name":"FashionEffects"});
            ResourceManager.getIns().addAssetVo(_loc5_,true,_loc4_);
         }
         facade.sendNotification("nfGameResourceLoadComplete");
      }
   }
}

