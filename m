From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfsam-basic: fix
Date: Sat, 25 Oct 2025 15:39:23 +0000
Message-ID: <455540.c3446845313@nixpkgs.nixlore.dev>
In-Reply-To: <455540@nixpkgs.nixlore.dev>
References: <455540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455540#issuecomment-3446845313
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your investigation into the root cause. With this information, I can now reproduce the error locally by removing the files!
> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 455540` Commit: `3c6f6194be4686f4c3998e4e13507aa75cd94655`
> ### `x86_64-linux`
> ✅ 1 package built:
> 
> 
> Since `emaryn` was working on this issue, I suggest we credit their contribution by keeping their work in a separate commit or adding them as a co-author. 🙏

Oh I'd do that but it seems the account has been deleted :/. Moreover, I made some changes to the original commit (e.g. using openjfx23).
