From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgit: 2.11 -> 2.12
Date: Sat, 11 Oct 2025 21:26:41 +0000
Message-ID: <448913.c3393669130@nixpkgs.nixlore.dev>
In-Reply-To: <448913@nixpkgs.nixlore.dev>
References: <448913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448913#issuecomment-3393669130
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting the following error:
> 
> ```
> Cannot mix incompatible Qt library (6.9.1) with this library (6.9.2)
> ```

Could it be that the wrong Qt version gets picked up from your local environment? I can run without problems.
