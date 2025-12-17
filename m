From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noriskclient-launcher: init at 0.6.14
Date: Wed, 17 Dec 2025 08:00:25 +0000
Message-ID: <464650.rc2625991249@nixpkgs.nixlore.dev>
In-Reply-To: <464650.patch.8784eec75174@nixpkgs.nixlore.dev>
References: <464650@nixpkgs.nixlore.dev> <464650.patch.8784eec75174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464650#discussion_r2625991249
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix

```suggestion
    license = lib.licenses.gpl3Only;
```

https://github.com/NoRiskClient/noriskclient-launcher/blob/892f0efa3da5234163df41becf5569477bf3fcd7/packaging/gg.norisk.NoRiskClientLauncherV3.metainfo.xml#L9
