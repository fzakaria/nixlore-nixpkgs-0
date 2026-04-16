From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.sshfs: init at 2.0.0-unstable-2026-04-15
Date: Thu, 16 Apr 2026 03:54:59 +0000
Message-ID: <510422.rc3090693481@nixpkgs.nixlore.dev>
In-Reply-To: <510422.patch.24fc869d84da@nixpkgs.nixlore.dev>
References: <510422@nixpkgs.nixlore.dev> <510422.patch.24fc869d84da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510422#discussion_r3090693481
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix b/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix

since the last version was 2.0.0, let's not truncate it
```suggestion
  version = "2.0.0-unstable-2026-04-15";
```
