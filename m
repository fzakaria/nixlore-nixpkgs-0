From: "pk82869" <pk82869@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swytch: init at 1.6.0
Date: Wed, 28 Oct 2026 22:07:23 +0000
Message-ID: <579327.rc4406592670@nixpkgs.nixlore.dev>
In-Reply-To: <579327.rc4406295334@nixpkgs.nixlore.dev>
References: <579327@nixpkgs.nixlore.dev> <579327.rc4406295334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579327#discussion_r4406592670
X-GitHub-Login: pk82869
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -31943,6 +31917,12 @@
>      githubId = 36118348;
>      keys = [ { fingerprint = "69C9 876B 5797 1B2E 11C5  7C39 80A1 F76F C9F9 54AE"; } ];
>    };
> +  withinboredom = {

Well, I am a genuine user of the package and use NixOS as my daily driver, hence I raised the PR when I saw that it is currently not available on Nixpkgs. I'm not sure how many of the active user base is on Nix frankly, I do not have this information.
Whether the CI minutes are worth it is really a call for Nixpkgs to make, I have no comment honestly. But I feel it'll be nice to have, do make the call however you see fit.
I did mention to the upstream author regarding adding him as a maintainer here and he's well aware, either way I can take ownership of it if it's approved.
