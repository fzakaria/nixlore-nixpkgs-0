From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-duo: 8.57.1 -> 8.67.0
Date: Tue, 24 Feb 2026 11:10:25 +0000
Message-ID: <493402.rc2846220816@nixpkgs.nixlore.dev>
In-Reply-To: <493402.patch.0ffc03b2d401@nixpkgs.nixlore.dev>
References: <493402@nixpkgs.nixlore.dev> <493402.patch.0ffc03b2d401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493402#discussion_r2846220816
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix

If you don't mind, please change this:

```suggestion
    maintainers = [ ];
```
