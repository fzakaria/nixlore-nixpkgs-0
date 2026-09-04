From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.native-sparse-attention-pytorch: init at 0.2.3
Date: Fri, 04 Sep 2026 01:06:18 +0000
Message-ID: <559690.rc3930017707@nixpkgs.nixlore.dev>
In-Reply-To: <559690.patch.db4f4a243746@nixpkgs.nixlore.dev>
References: <559690@nixpkgs.nixlore.dev> <559690.patch.db4f4a243746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559690#discussion_r3930017707
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix b/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix

```suggestion
```
the tests may already run without this line given that we're using `pytestCheckHook`, but I could be wrong.
