public class FingerGestureMessage
{
	public FingerGesture fingerGesture;

	public GestureActionType actionType;

	public bool forward;

	public string stringValue;

	public float floatValue;

	public bool success;

	public bool Validate(GestureActionType actionType)
	{
		if (this.actionType == actionType)
		{
			return fingerGesture.CheckMessage();
		}
		return false;
	}

	public void Fail()
	{
		success = false;
	}
}
