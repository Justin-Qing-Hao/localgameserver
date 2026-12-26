internal sealed record FairyTrainHelperDefinition(int AttributeFix, int AttributeRandom, int SubTypeRandom, int CountRandom, int SubTypeFix0, int CountFix0, int SubTypeFix1, int CountFix1)
{
	internal int CountFix(int slot) => slot == 1 ? CountFix1 : CountFix0;
	internal int SubTypeFix(int slot) => slot == 1 ? SubTypeFix1 : SubTypeFix0;
}
