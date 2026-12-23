using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Net;
using System.Text;
using System.Threading;
using Griffin.Net.Protocols.Http;
using Griffin.WebServer;
using Griffin.WebServer.Files;
using Griffin.WebServer.Modules;
using UnityEngine.Networking;

public class WebServer
{
	private class FallbackModule : IWorkerModule, IHttpModule
	{
		public void BeginRequest(IHttpContext context)
		{
		}

		public void EndRequest(IHttpContext context)
		{
		}

		public void HandleRequestAsync(IHttpContext context, Action<IAsyncModuleResult> callback)
		{
			callback(new AsyncModuleResult(context, HandleRequest(context)));
		}

		public ModuleResult HandleRequest(IHttpContext context)
		{
			string localPath = context.Request.Uri.LocalPath;
			switch (localPath)
			{
			case "/handshake":
				context.Response.StatusCode = 264;
				context.Response.ReasonPhrase = "handshake";
				return ModuleResult.Stop;
			case "/favicon.ico":
				context.Response.StatusCode = 200;
				context.Response.ContentType = "image/x-icon";
				context.Response.ContentLength = favicon.Length;
				context.Response.Body = new MemoryStream();
				context.Response.Body.Write(favicon, 0, favicon.Length);
				context.Response.Body.Position = 0L;
				return ModuleResult.Stop;
			case "/info":
				if (Settings.NetplayAllowInfoRequest >= 1)
				{
					WriteGzipResponse(context, ServerInfo.GetSessionDataJson());
					return ModuleResult.Stop;
				}
				break;
			}
			if (localPath == "/games" && Settings.NetplayAllowInfoRequest >= 2)
			{
				WriteGzipResponse(context, ServerInfo.GetGamesList());
				return ModuleResult.Stop;
			}
			string text = "/cmd-" + Settings.HeadlessCmdPassword;
			if (!string.IsNullOrEmpty(Settings.HeadlessCmdPassword) && (localPath == text || localPath.StartsWith(text + "/")))
			{
				string text2 = ((localPath == text) ? "" : localPath.Replace(text + "/", ""));
				string text3 = string.Empty;
				string empty = string.Empty;
				if (text2 == "visitors")
				{
					text3 = ServerInfo.GetRecentVisitorsList();
				}
				else if (text2 == "screenshot")
				{
					HeadlessManager.RemoteCmd(text2);
					Thread.Sleep(2000);
				}
				else if (!string.IsNullOrEmpty(text2))
				{
					HeadlessManager.RemoteCmd(text2);
					text3 = "<table border=\"1\" cellspacing=\"1\" cellpadding=\"3\"><tbody><tr><th style=\"padding: 0.2em 0.8em;\">Command received: { " + text2 + " }</th></table>";
					if (text2.StartsWith("save") || text2.StartsWith("qsave"))
					{
						HeadlessManager.RemoteCmd("screenshot");
						Thread.Sleep(800);
					}
					Thread.Sleep((text2.StartsWith("kick") || text2.StartsWith("ban") || text2.StartsWith("unban") || text2.StartsWith("save") || text2.StartsWith("load") || text2.StartsWith("qsave") || text2.StartsWith("qload") || text2.StartsWith("season ") || text2.StartsWith("time ") || text2.StartsWith("kill")) ? 1200 : 100);
				}
				empty += WebInterface.GetWebInterface();
				if (!string.IsNullOrEmpty(text3))
				{
					empty = empty.Replace("<!--beforeResponse-->", text3 + "<br/>");
				}
				WriteGzipResponse(context, empty, "text/html; charset=utf-8");
				return ModuleResult.Stop;
			}
			context.Response.StatusCode = 404;
			context.Response.ReasonPhrase = "Not found.";
			return ModuleResult.Stop;
		}

		private void WriteGzipResponse(IHttpContext context, string text, string contentType = null)
		{
			byte[] bytes = Encoding.UTF8.GetBytes(text);
			context.Response.StatusCode = 200;
			context.Response.ContentType = contentType ?? "application/json; charset=utf-8";
			string text2 = context.Request.Headers["Accept-Encoding"];
			if (text2 != null && text2.IndexOf("gzip", StringComparison.OrdinalIgnoreCase) >= 0 && bytes != null && bytes.Length != 0)
			{
				byte[] array = Utils.GzipCompress(text);
				context.Response.AddHeader("Content-Encoding", "gzip");
				context.Response.AddHeader("Vary", "Accept-Encoding");
				context.Response.ContentLength = array.Length;
				context.Response.Body = new MemoryStream(array);
			}
			else
			{
				context.Response.ContentLength = ((bytes != null) ? bytes.Length : 0);
				context.Response.Body = ((bytes != null) ? new MemoryStream(bytes) : new MemoryStream());
			}
			if (context.Response.Body != null)
			{
				context.Response.Body.Position = 0L;
			}
		}
	}

	public class FileModule : IWorkerModule, IHttpModule
	{
		private readonly IFileService _fileService;

		private readonly string _folder;

		public FileModule(string path)
		{
			_folder = Path.GetFullPath(path).TrimEnd('\\') + "\\";
			DiskFileService diskFileService = new DiskFileService(Uri.EscapeUriString("/" + path.Replace('\\', '/') + "/").Replace("#", "%23"), _folder);
			if (diskFileService == null)
			{
				throw new ArgumentNullException("fileService");
			}
			_fileService = diskFileService;
		}

		public void BeginRequest(IHttpContext context)
		{
		}

		public void EndRequest(IHttpContext context)
		{
		}

		public void HandleRequestAsync(IHttpContext context, Action<IAsyncModuleResult> callback)
		{
			callback(new AsyncModuleResult(context, HandleRequest(context)));
		}

		public ModuleResult HandleRequest(IHttpContext context)
		{
			if (!context.Request.HttpMethod.Equals("GET", StringComparison.OrdinalIgnoreCase) && !context.Request.HttpMethod.Equals("HEAD", StringComparison.OrdinalIgnoreCase))
			{
				return ModuleResult.Continue;
			}
			string text = context.Request.Headers["If-Modified-Since"];
			DateTime browserCacheDate = ((text != null) ? DateTime.ParseExact(text, "R", CultureInfo.InvariantCulture) : DateTime.MinValue);
			FileContext fileContext = new FileContext(context.Request, browserCacheDate);
			_fileService.GetFile(fileContext);
			if (!fileContext.IsFound || !Path.GetFullPath(fileContext.Filename).StartsWith(_folder, StringComparison.OrdinalIgnoreCase))
			{
				return ModuleResult.Continue;
			}
			if (fileContext.FileStream.Length >= int.MaxValue)
			{
				context.Response.StatusCode = 415;
				context.Response.ReasonPhrase = "Not supported, file is larger than 2GB";
				return ModuleResult.Stop;
			}
			if (!fileContext.IsModified)
			{
				context.Response.StatusCode = 304;
				context.Response.ReasonPhrase = "Was last modified " + fileContext.LastModifiedAtUtc.ToString("R");
				return ModuleResult.Stop;
			}
			string text2 = MimeTypeProvider.Instance.Get(fileContext.Filename);
			if (text2 == null)
			{
				context.Response.StatusCode = 415;
				context.Response.ReasonPhrase = string.Format("File type '{0}' is not supported.", Path.GetExtension(fileContext.Filename));
				return ModuleResult.Stop;
			}
			context.Response.AddHeader("Last-Modified", fileContext.LastModifiedAtUtc.ToString("R"));
			context.Response.AddHeader("Accept-Ranges", "bytes");
			context.Response.AddHeader("Content-Disposition", "inline;filename=\"" + Path.GetFileName(fileContext.Filename) + "\"");
			context.Response.ContentType = text2;
			context.Response.ContentLength = (int)fileContext.FileStream.Length;
			string text3 = context.Request.Headers["Range"];
			if (text3 != null && text3.Equals("bytes=0-", StringComparison.OrdinalIgnoreCase))
			{
				text3 = "";
			}
			if (!string.IsNullOrEmpty(text3))
			{
				RangeCollection rangeCollection = new RangeCollection();
				rangeCollection.Parse(text3, (int)fileContext.FileStream.Length);
				context.Response.AddHeader("Content-Range", rangeCollection.ToHtmlHeaderValue((int)fileContext.FileStream.Length));
				context.Response.Body = new ByteRangeStream(rangeCollection, fileContext.FileStream);
				context.Response.ContentLength = rangeCollection.TotalLength;
				context.Response.StatusCode = 206;
			}
			else
			{
				context.Response.Body = fileContext.FileStream;
			}
			if (context.Request.HttpMethod.Equals("HEAD", StringComparison.OrdinalIgnoreCase) && context.Response.Body != null)
			{
				context.Response.Body.Dispose();
				context.Response.Body = null;
			}
			return ModuleResult.Stop;
		}
	}

	public static float restartWaitTime = 1f;

	private static HttpServer server;

	private static HttpServer serverIPv6;

	private static ModuleManager moduleManager;

	private static List<string> folders = new List<string>();

	private static byte[] favicon;

	public static void ServerStart()
	{
		ServerStop();
		if (moduleManager == null)
		{
			AddFolder("Saved Data/Cache/Local");
			AddFolder("Custom/UGC");
			moduleManager = new ModuleManager();
			foreach (string folder in folders)
			{
				moduleManager.Add(new FileModule(folder));
			}
			moduleManager.Add(new FallbackModule());
		}
		if (favicon == null)
		{
			favicon = Convert.FromBase64String("AAABAAEAEBAAAAEAIABoBAAAFgAAACgAAAAQAAAAIAAAAAEAIAAAAAAAQAQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAIyMjACMjIwAjIyMAIyMjACMjIwAjIyMAIyMjACMjIwAjIyMAIyMjACMjIwAjIyMAIyMjACMjIwAjIyMAIyMjAEY8NCVFPzNRT0QwS1dJLDRdQTUlbj8jHHNRJRdrYyYUcDkkFGZZJRZvRiMbY0kyJFFBJjJWQChISzkvPVE9LxFBNy/CPjQu7kMzLPc/NSzuNzMq5DI3I9sjMiPUIysj0SMuI9EoNCfUKjMp2iwzJeIyNTLsNzgx9jU3Md85NS6jIyMp4CMjJP8jIyb/IyMm/yMjI/8jIyP/aR6A/0oYZP8jNSP/IzEj/1s6c/8jLiP/LTUn/zQyMf8tMDP/LS4t35xtKeD//wD//9QA///OAP//0QD/Kzcj/7oT///ODv//Izcj/yMzI//2Tv//JTcj/yM7I/8pPCP/MUAj/zk9I99zSC7g//8A////BP///wr///8A/760AP+uLf//zgv//yMzI/8jLyP/+z3//2c6hP8vOjb/TTZY/zozRf8tLijfVCMx4P//Bf/9pwD/9pQB//+2AP9uXwD/ogz//7Yd9v99E6v/Iz0j/6QY////AP///wD//+wW///LPP//b0dr3yMjL+D//wX///8A////AP///wD/7b91/64A//9SOkf/7gr//yM7I/+WGvD/6gD//6oQ//8jPSb/IzEj/yMqI983Iy/g//8F//2nAP/2lAH//7YA/49GZf/mFP//Q0pL/+8Y//9OQVv/mxjo/38irP+FJMD/nhX//yM8I/8pNyPfNSMv+///Bf///wD///8A////AP/gkZz/mjK2/0E+S/9SHnT/4hr//4oa8///BP//2A////kG//90FsT/Izcj3ycjLfudWjL/r1cz/6VNM/+zTyP/0mZ4/2c8bP8jOyP/Iz8j/8Ql//9FSUX/Qko0/5gms//iGv//XiOZ/yM0I98kJS/SJSsz/yMnMf8jIzT/Iygt/yQvI/8jOyP/Izsj/yM7I/9BPEv/Izsj/yM7I/8jOyP/QTxL/0E8S/8jMCPJLDMtkSYqNc8lLTTbIykyyCQuK7csMyqpNDkmnzhAI5ojRSOaO0YjniNGI6cjQCO1I0AjxiNBI9kjOCPPJTcjhTczMyBFPjMxT0QwS1hKLDRaPjclaz4jHHBPIxdvYiMUbzwjFGhcIxZuSCMbYkYxJFBBKDJUPyZISzgvListMhAjIyMAIyMjACMjIwAjIyMAIyMjACMjIwAjIyMAIyMjACMjIwAjIyMAIyMjACMjIwAjIyMAIyMjACMjIwAjIyMA//8AAP//AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA//8AAA==");
		}
		server = new HttpServer(moduleManager);
		serverIPv6 = new HttpServer(moduleManager);
		if (Settings.IPv6Host)
		{
			serverIPv6.Start(IPAddress.IPv6Any, NetworkManager.Port);
			try
			{
				server.Start(IPAddress.Any, NetworkManager.Port);
				return;
			}
			catch
			{
				return;
			}
		}
		server.Start(IPAddress.Any, NetworkManager.Port);
		try
		{
			serverIPv6.Start(IPAddress.IPv6Any, NetworkManager.Port);
		}
		catch
		{
		}
	}

	public static void ServerStop()
	{
		try
		{
			server.Stop();
			serverIPv6.Stop();
		}
		catch (Exception)
		{
		}
	}

	public static void ServerRestart()
	{
		NetworkManager.NetworkLog("Attempting TCP port restart...");
		ServerStop();
		CoroutineManager.Instance.Invoke(() =>
		{
			ServerStart();
			NetworkManager.NetworkLog("TCP port restarted.");
		}, restartWaitTime);
	}

	public static void AddFolder(string folder)
	{
		if (!folders.Contains(folder))
		{
			folders.Add(folder);
		}
	}

	public static void PlayerJoinedWebhook(string name)
	{
		if (GameManager.isHeadless && NetplayMenu.isExternal && !string.IsNullOrEmpty(Settings.HeadlessWebhookURL) && SessionPlayer.PlayersCount >= Settings.HeadlessWebhookMinPlayers && !(name == "Emu"))
		{
			int playersCount = SessionPlayer.PlayersCount;
			string text = ((Settings.MaxPlayers != 99) ? string.Format("{0:00}/{1:00}", playersCount, Settings.MaxPlayers) : (playersCount + ((playersCount == 1) ? " player" : " players")));
			string s = "{\"embeds\":[{\"title\":\"" + NetworkManager.ServerName + "\",\"description\":\"**" + name + "** has joined room **" + NetplayMenu.roomAddress + "** [" + text + "]\"}]}";
			byte[] bytes = new UTF8Encoding().GetBytes(s);
			string[] array = Settings.HeadlessWebhookURL.Split(',');
			for (int i = 0; i < array.Length; i++)
			{
				UnityWebRequest unityWebRequest = new UnityWebRequest(array[i], "POST");
				unityWebRequest.uploadHandler = new UploadHandlerRaw(bytes);
				unityWebRequest.SetRequestHeader("Content-Type", "application/json");
				unityWebRequest.SendWebRequest();
			}
		}
	}
}
