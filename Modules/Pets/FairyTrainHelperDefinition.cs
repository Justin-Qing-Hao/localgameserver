internal sealed record FairyTrainHelperDefinition(int AttributeFix, int AttributeRandom, int SubTypeRandom, int CountRandom, int SubTypeFix0, int CountFix0, int SubTypeFix1, int CountFix1, int AtkCoefficient, int CriticalCoefficient, int HitCoefficient, int LuckyCoefficient)
{
	internal int Coefficient(string attr)
	{
		return attr switch
		{
			"atk" => AtkCoefficient, 
			"critical" => CriticalCoefficient, 
			"hit" => HitCoefficient, 
			"lucky" => LuckyCoefficient, 
			_ => 1, 
		};
	}

	internal int CountFix(int slot)
	{
		if (slot != 1)
		{
			return CountFix0;
		}
		return CountFix1;
	}

	internal int SubTypeFix(int slot)
	{
		if (slot != 1)
		{
			return SubTypeFix0;
		}
		return SubTypeFix1;
	}
}
