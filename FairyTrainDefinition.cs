internal sealed record FairyTrainDefinition(int Step, int Atk, int Critical, int Hit, int Lucky, int TrainMax)
{
	internal int Cap(string attr)
	{
		return attr switch
		{
			"atk" => Atk, 
			"critical" => Critical, 
			"hit" => Hit, 
			"lucky" => Lucky, 
			_ => 0, 
		};
	}
}
