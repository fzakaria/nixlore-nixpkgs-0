From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-wavetable: init at 0-unstable-2025-11-14
Date: Thu, 21 May 2026 01:39:13 +0000
Message-ID: <462243.rc3278117688@nixpkgs.nixlore.dev>
In-Reply-To: <462243.patch.b25809085862@nixpkgs.nixlore.dev>
References: <462243@nixpkgs.nixlore.dev> <462243.patch.b25809085862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462243#discussion_r3278117688
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-wavetable/package.nix b/pkgs/by-name/so/socalabs-wavetable/package.nix

url is broken without trailing slash

```suggestion
    homepage = "https://socalabs.com/synths/wavetable/";
```
