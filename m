From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.easyjump: init at 2.0.0
Date: Wed, 03 Jun 2026 03:29:10 +0000
Message-ID: <527285.rc3345731740@nixpkgs.nixlore.dev>
In-Reply-To: <527285.patch.42f976700d06@nixpkgs.nixlore.dev>
References: <527285@nixpkgs.nixlore.dev> <527285.patch.42f976700d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527285#discussion_r3345731740
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/easyjump/default.nix b/pkgs/by-name/ya/yazi/plugins/easyjump/default.nix

I don't think [update.py](https://github.com/philocalyst/nixpkgs/blob/5fb1eb791b92a2920938684be57fb307bfc1d25d/pkgs/by-name/ya/yazi/plugins/update.py) support this syntax.

```suggestion
    tag = "v2.0.0";
```
