From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fmt: fmt_11 -> fmt_12
Date: Fri, 17 Oct 2025 20:48:27 +0000
Message-ID: <452498.c3417126399@nixpkgs.nixlore.dev>
In-Reply-To: <452498@nixpkgs.nixlore.dev>
References: <452498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452498#issuecomment-3417126399
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I checked that when I was opening the PR and started the job on `nixpkgs-review-gha`.
> 
> Did you come across any build failures so far?

I'm getting timeouts and `System.IO.IOException: No space left on device`, but that's just issue with GitHub Actions runners.  As far as I know, I don't think any packages has failed yet.
