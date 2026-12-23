using System;
using System.Text;

public static class StringBuilderExtensions
{
	private static readonly char[] ms_digits = new char[16]
	{
		'0', '1', '2', '3', '4', '5', '6', '7', '8', '9',
		'A', 'B', 'C', 'D', 'E', 'F'
	};

	private static readonly uint ms_default_decimal_places = 5u;

	private static readonly char ms_default_pad_char = '0';

	public static StringBuilder Concat(this StringBuilder string_builder, uint uint_val, uint pad_amount, char pad_char, uint base_val)
	{
		uint num = 0u;
		uint num2 = uint_val;
		do
		{
			num2 /= base_val;
			num++;
		}
		while (num2 != 0);
		string_builder.Append(pad_char, (int)Math.Max(pad_amount, num));
		int num3 = string_builder.Length;
		while (num != 0)
		{
			num3--;
			string_builder[num3] = ms_digits[uint_val % base_val];
			uint_val /= base_val;
			num--;
		}
		return string_builder;
	}

	public static StringBuilder Concat(this StringBuilder string_builder, uint uint_val)
	{
		string_builder.Concat(uint_val, 0u, ms_default_pad_char, 10u);
		return string_builder;
	}

	public static StringBuilder Concat(this StringBuilder string_builder, uint uint_val, uint pad_amount)
	{
		string_builder.Concat(uint_val, pad_amount, ms_default_pad_char, 10u);
		return string_builder;
	}

	public static StringBuilder Concat(this StringBuilder string_builder, uint uint_val, uint pad_amount, char pad_char)
	{
		string_builder.Concat(uint_val, pad_amount, pad_char, 10u);
		return string_builder;
	}

	public static StringBuilder Concat(this StringBuilder string_builder, int int_val, uint pad_amount, char pad_char, uint base_val)
	{
		if (int_val < 0)
		{
			string_builder.Append('-');
			uint uint_val = (uint)(-1 - int_val + 1);
			string_builder.Concat(uint_val, pad_amount, pad_char, base_val);
		}
		else
		{
			string_builder.Concat((uint)int_val, pad_amount, pad_char, base_val);
		}
		return string_builder;
	}

	public static StringBuilder Concat(this StringBuilder string_builder, int int_val)
	{
		string_builder.Concat(int_val, 0u, ms_default_pad_char, 10u);
		return string_builder;
	}

	public static StringBuilder Concat(this StringBuilder string_builder, int int_val, uint pad_amount)
	{
		string_builder.Concat(int_val, pad_amount, ms_default_pad_char, 10u);
		return string_builder;
	}

	public static StringBuilder Concat(this StringBuilder string_builder, int int_val, uint pad_amount, char pad_char)
	{
		string_builder.Concat(int_val, pad_amount, pad_char, 10u);
		return string_builder;
	}

	public static StringBuilder Concat(this StringBuilder string_builder, float float_val, uint decimal_places, uint pad_amount, char pad_char)
	{
		if (decimal_places == 0)
		{
			int int_val = ((!(float_val >= 0f)) ? ((int)(float_val - 0.5f)) : ((int)(float_val + 0.5f)));
			string_builder.Concat(int_val, pad_amount, pad_char, 10u);
		}
		else
		{
			int num = (int)float_val;
			string_builder.Concat(num, pad_amount, pad_char, 10u);
			string_builder.Append('.');
			float num2 = Math.Abs(float_val - (float)num);
			num2 *= 10f;
			decimal_places--;
			while (decimal_places != 0 && (uint)num2 % 10 == 0)
			{
				num2 *= 10f;
				decimal_places--;
				string_builder.Append('0');
			}
			while (decimal_places != 0)
			{
				num2 *= 10f;
				decimal_places--;
			}
			num2 += 0.5f;
			string_builder.Concat((uint)num2, 0u, '0', 10u);
		}
		return string_builder;
	}

	public static StringBuilder Concat(this StringBuilder string_builder, float float_val)
	{
		string_builder.Concat(float_val, ms_default_decimal_places, 0u, ms_default_pad_char);
		return string_builder;
	}

	public static StringBuilder Concat(this StringBuilder string_builder, float float_val, uint decimal_places)
	{
		string_builder.Concat(float_val, decimal_places, 0u, ms_default_pad_char);
		return string_builder;
	}

	public static StringBuilder Concat(this StringBuilder string_builder, float float_val, uint decimal_places, uint pad_amount)
	{
		string_builder.Concat(float_val, decimal_places, pad_amount, ms_default_pad_char);
		return string_builder;
	}
}
