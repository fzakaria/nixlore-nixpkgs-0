From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: init split-tabs
Date: Sat, 11 Apr 2026 08:43:28 +0000
Message-ID: <508742.rc3067803895@nixpkgs.nixlore.dev>
In-Reply-To: <508742.patch.65e12b960f55@nixpkgs.nixlore.dev>
References: <508742@nixpkgs.nixlore.dev> <508742.patch.65e12b960f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508742#discussion_r3067803895
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix b/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix

```suggestion
    description = "Yazi plugin that provides a dual-pane view by splitting the screen between two tabs";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

> * `meta.description` must:
>   * Not start with the definite or an indefinite article.
