using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.IO;

public struct HashCode : IEquatable<HashCode>
{
	private const ulong EmptyCollectionPrimeNumber = 19uL;

	private readonly ulong value;

	public ulong Value
	{
		get
		{
			return value;
		}
	}

	private HashCode(ulong value)
	{
		this.value = value;
	}

	public static implicit operator ulong(HashCode hashCode)
	{
		return hashCode.value;
	}

	public static implicit operator string(HashCode hashCode)
	{
		return hashCode.ToString();
	}

	public static bool operator ==(HashCode left, HashCode right)
	{
		return left.Equals(right);
	}

	public static bool operator !=(HashCode left, HashCode right)
	{
		return !(left == right);
	}

	public override string ToString()
	{
		return value.ToString("x16");
	}

	public static HashCode Of<T>(T item)
	{
		return new HashCode(GetHashCode(item));
	}

	public static HashCode OfEach<T>(IEnumerable<T> items)
	{
		if (items != null)
		{
			return new HashCode(GetHashCode(items, 0uL));
		}
		return new HashCode(0uL);
	}

	public HashCode And<T>(T item)
	{
		return new HashCode(CombineHashCodes(value, GetHashCode(item)));
	}

	public HashCode AndEach<T>(IEnumerable<T> items)
	{
		if (items == null)
		{
			return new HashCode(value);
		}
		return new HashCode(GetHashCode(items, value));
	}

	public bool Equals(HashCode other)
	{
		return value.Equals(other.value);
	}

	public override bool Equals(object obj)
	{
		if (obj is HashCode)
		{
			return Equals((HashCode)obj);
		}
		return false;
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	public override int GetHashCode()
	{
		throw new NotSupportedException("Implicitly convert this struct to a ulong to get the hash code.");
	}

	private static ulong CombineHashCodes(ulong h1, ulong h2)
	{
		return h1 ^ (ulong)((long)h2 + -7046029254386353131L + (long)(h1 << 6) + (long)(h1 >> 2));
	}

	private static ulong GetHashCode<T>(T item)
	{
		string item2;
		if ((item2 = item as string) != null)
		{
			return GetHashCode(item2);
		}
		if (item == null)
		{
			return 0uL;
		}
		return (uint)item.GetHashCode();
	}

	private static ulong GetHashCode(string item)
	{
		if (item == null)
		{
			return 19uL;
		}
		return item.GetStableHashCode();
	}

	private static ulong GetHashCode<T>(IEnumerable<T> items, ulong startHashCode)
	{
		ulong h = startHashCode;
		IEnumerator<T> enumerator = items.GetEnumerator();
		if (enumerator.MoveNext())
		{
			h = CombineHashCodes(h, GetHashCode(enumerator.Current));
			while (enumerator.MoveNext())
			{
				h = CombineHashCodes(h, GetHashCode(enumerator.Current));
			}
		}
		else
		{
			h = CombineHashCodes(h, 19uL);
		}
		return h;
	}

	public static HashCode FileStamp(string path)
	{
		FileInfo fileInfo = new FileInfo(path);
		return Of(GamesManager.GetRelativePath(path)).And(fileInfo.Length).And(fileInfo.CreationTime.ToUniversalTime()).And(fileInfo.LastWriteTime.ToUniversalTime());
	}
}
