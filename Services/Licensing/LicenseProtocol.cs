using System;
using System.Security.Cryptography;
using System.Text;

namespace Licensing;

// 签名绑定机器、凭据和一次性随机数，不能重复使用以前的成功结果。
internal sealed record LicenseQuery(string Machine, string Proof, string Nonce)
{
    internal static string Digest(string text) =>
        Convert.ToHexString(SHA256.HashData(Encoding.UTF8.GetBytes(text)));
    internal static bool Hex(string text, int length) =>
        text != null && text.Length == length && text.AsSpan().IndexOfAnyExcept("0123456789ABCDEF") < 0;
    internal bool Valid => Hex(Machine,32) && Hex(Proof,64) && Hex(Nonce,32);
    internal byte[] Message(string status) =>
        Encoding.ASCII.GetBytes($"ZM5/v1|{Machine}|{Proof}|{Nonce}|{status}");
}

internal sealed record LicenseReply(string Status, string Signature);
