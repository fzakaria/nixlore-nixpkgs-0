From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 2.10.1 -> 2.14.2
Date: Fri, 31 Jul 2026 13:14:50 +0000
Message-ID: <547458.rc3690663370@nixpkgs.nixlore.dev>
In-Reply-To: <547458.patch.da1cbfb3861d@nixpkgs.nixlore.dev>
References: <547458@nixpkgs.nixlore.dev> <547458.patch.da1cbfb3861d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547458#discussion_r3690663370
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix

```suggestion
      binaryNativeCode # bundled jpdfium inside jar
    ];
```
