using System.Text.Json.Nodes;

/// <summary>保存请求进入时的临时状态。失败时跟随 user、info 回滚，切档成功时清除跨角色操作。</summary>
internal sealed record RuntimeStateGuard(int Slot, JsonObject Copy, JsonObject MagicWeapon,
    string MagicWeaponId, JsonObject Rune, string RuneId)
{
    internal static RuntimeStateGuard Capture(GameState state) =>
        new(state.activeRecordIndex, state.activeCopy?.DeepClone().AsObject(),
            state.pendingMagicWeapon?.DeepClone().AsObject(), state.pendingMagicWeaponEntityId,
            state.pendingRune?.DeepClone().AsObject(), state.pendingRuneEntityId);

    internal void Restore(GameState state)
    {
        state.activeRecordIndex = Slot;
        state.activeCopy = Copy;
        state.pendingMagicWeapon = MagicWeapon;
        state.pendingMagicWeaponEntityId = MagicWeaponId;
        state.pendingRune = Rune;
        state.pendingRuneEntityId = RuneId;
    }

    internal void Complete(GameState state, string route, JsonObject result)
    {
        if (result?["code"]?.ToString() != "200" || (route != GameState.EntryRoute && state.activeRecordIndex == Slot))
            return;
        state.activeCopy = null;
        state.pendingMagicWeapon = null;
        state.pendingMagicWeaponEntityId = null;
        state.pendingRune = null;
        state.pendingRuneEntityId = null;
    }
}
