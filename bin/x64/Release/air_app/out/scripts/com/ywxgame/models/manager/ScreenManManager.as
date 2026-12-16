package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import models.vo.GameDataSystemData;
   import modules.systemSet.model.SystemVo;
   
   public class ScreenManManager extends Singleton
   {
      
      private var _sceneId:int;
      
      public function ScreenManManager()
      {
         super();
      }
      
      public static function getIns() : ScreenManManager
      {
         return Singleton.getIns(ScreenManManager);
      }
      
      public function initData(param1:Object) : void
      {
      }
      
      public function get isShowUnion() : Boolean
      {
         var _loc1_:SystemVo = GameDataSystemData.systemData.readSo();
         return _loc1_.screenShowUnion == 1;
      }
      
      public function get isShowTeacherStudent() : Boolean
      {
         var _loc1_:SystemVo = GameDataSystemData.systemData.readSo();
         return _loc1_.screenShowTeacherStudent == 1;
      }
      
      public function get isShowFriend() : Boolean
      {
         var _loc1_:SystemVo = GameDataSystemData.systemData.readSo();
         return _loc1_.screenShowFriend == 1;
      }
      
      public function get isShowOther() : Boolean
      {
         var _loc1_:SystemVo = GameDataSystemData.systemData.readSo();
         return _loc1_.screenShowOther == 1;
      }
      
      public function get isShowPet() : Boolean
      {
         var _loc1_:SystemVo = GameDataSystemData.systemData.readSo();
         return _loc1_.screenShowPet == 1;
      }
      
      public function get isReceivePk() : Boolean
      {
         var _loc1_:SystemVo = GameDataSystemData.systemData.readSo();
         return _loc1_.screenReceivePK == 1;
      }
      
      public function checkSameUnion(param1:String) : Boolean
      {
         return param1 == UnionManager.getIns().myUnionId;
      }
      
      public function get showNum() : int
      {
         var _loc1_:SystemVo = GameDataSystemData.systemData.readSo();
         return _loc1_.screenShowNum;
      }
      
      public function get deActivePauseGame() : Boolean
      {
         var _loc1_:SystemVo = GameDataSystemData.systemData.readSo();
         return _loc1_.gamePause;
      }
      
      public function getLayer() : Array
      {
         return [isShowUnion ? 1 : 0,isShowTeacherStudent ? 1 : 0,isShowFriend ? 1 : 0,isShowOther ? 1 : 0];
      }
      
      public function setSceneId(param1:*) : void
      {
         this._sceneId = param1;
      }
      
      public function get sceneId() : int
      {
         return this._sceneId;
      }
   }
}

