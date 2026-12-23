using Obi;
using UnityEngine;

public class RopeIniter : MonoBehaviour
{
	private void Awake()
	{
		Rigidbody component = GetComponent<Rigidbody>();
		if ((bool)component)
		{
			Object.Destroy(component);
			ObiRope component2 = GetComponent<ObiRope>();
			if ((bool)component2)
			{
				component2.Solver = Object.FindObjectOfType<ObiSolver>() ?? Object.Instantiate(Resources.Load<GameObject>("CableContainer")).GetComponent<ObiSolver>();
			}
		}
		else
		{
			Object.Destroy(base.gameObject);
		}
	}
}
