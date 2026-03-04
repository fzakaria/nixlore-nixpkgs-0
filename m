From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.bgutil-ytdlp-pot-provider: 1.2.2 -> 1.3.0
Date: Wed, 04 Mar 2026 22:24:54 +0000
Message-ID: <496700.c4000684828@nixpkgs.nixlore.dev>
In-Reply-To: <496700@nixpkgs.nixlore.dev>
References: <496700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496700#issuecomment-4000684828
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

music-assistant doesn't seem to signal any kind of version preference, they just [pass a deprecated option for a reason no longer relevant](https://github.com/music-assistant/server/blob/e5c4bbe61ed4dfb1c4ca380496beec0633f9c254/music_assistant/providers/ytmusic/__init__.py#L1017-L1019)? I don't use this program, so it would be nice if the functionality was tested by someone who does.
