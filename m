From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot3: 3.6 -> 3.6.2
Date: Fri, 23 Jan 2026 16:41:38 +0000
Message-ID: <480915.c3791177112@nixpkgs.nixlore.dev>
In-Reply-To: <480915@nixpkgs.nixlore.dev>
References: <480915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480915#issuecomment-3791177112
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2026-01-23T12:31:01.9762793Z        > ***
2026-01-23T12:31:01.9763268Z        > Unfortunately, we cannot download file Brotato.pck automatically.
2026-01-23T12:31:01.9764377Z        > Please go to https://store.epicgames.com/en-US/p/brotato-ed4097 to download it yourself, and add it to the Nix store
2026-01-23T12:31:01.9765279Z        > using either
2026-01-23T12:31:01.9766175Z        >   nix-store --add-fixed sha256 Brotato.pck
2026-01-23T12:31:01.9766624Z        > or
2026-01-23T12:31:01.9767050Z        >   nix-prefetch-url --type sha256 file:///path/to/Brotato.pck
2026-01-23T12:31:01.9767592Z        >
2026-01-23T12:31:01.9767836Z        > ***
```

this is annoying... 

anyway, that seems to be unrelated to the update
