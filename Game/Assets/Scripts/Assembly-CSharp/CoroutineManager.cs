using System;
using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class CoroutineManager : MonoBehaviour
{
	public class Job
	{
		public bool isDone;

		public bool isError;

		public bool stop;

		public object result;

		public Exception exception;

		public void Stop()
		{
			stop = true;
		}
	}

	private sealed class EmptyCoroutine : IEnumerator
	{
		public static readonly EmptyCoroutine Instance = new EmptyCoroutine();

		public object Current
		{
			get
			{
				return null;
			}
		}

		private EmptyCoroutine()
		{
		}

		public bool MoveNext()
		{
			return false;
		}

		public void Reset()
		{
		}
	}

	private static Queue<Action> _actions = new Queue<Action>();

	private static CoroutineManager _instance;

	public static CoroutineManager Instance
	{
		get
		{
			if (_instance == null)
			{
				_instance = new GameObject("CoroutineManager").AddComponent<CoroutineManager>();
				UnityEngine.Object.DontDestroyOnLoad(_instance.gameObject);
			}
			return _instance;
		}
	}

	public static IEnumerator Empty
	{
		get
		{
			return EmptyCoroutine.Instance;
		}
	}

	public static Coroutine Start(IEnumerator routine)
	{
		return Instance.StartCoroutine(routine);
	}

	public static void Stop(Coroutine routine)
	{
		if (routine != null)
		{
			Instance.StopCoroutine(routine);
		}
	}

	public static void RunOnMainThread(Action action)
	{
		lock (_actions)
		{
			_actions.Enqueue(action);
		}
	}

	private void Update()
	{
		lock (_actions)
		{
			while (_actions.Count > 0)
			{
				_actions.Dequeue()();
			}
		}
	}

	public static Job StartJob(IEnumerator coroutine, Action<Exception> exceptionHandler = null)
	{
		Job job = new Job();
		Instance.StartCoroutine(TryCoroutine(coroutine, job, exceptionHandler));
		return job;
	}

	private static IEnumerator TryCoroutine(IEnumerator coroutine, Job job, Action<Exception> exceptionHandler = null)
	{
		while (!job.stop)
		{
			try
			{
				if (coroutine == null || !coroutine.MoveNext())
				{
					job.isDone = true;
					yield break;
				}
			}
			catch (Exception ex)
			{
				job.isDone = true;
				job.isError = true;
				job.exception = ex;
				if (exceptionHandler != null)
				{
					exceptionHandler(ex);
				}
				else
				{
					Debug.LogException(ex);
				}
				yield break;
			}
			yield return coroutine.Current;
		}
		job.isDone = true;
	}
}
