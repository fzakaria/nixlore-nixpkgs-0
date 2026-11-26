From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage_2: 2.5.0 -> 2.6.0
Date: Thu, 26 Nov 2026 02:15:44 +0000
Message-ID: <592639.c7180623276@nixpkgs.nixlore.dev>
In-Reply-To: <592639@nixpkgs.nixlore.dev>
References: <592639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592639#issuecomment-7180623276
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@herbetom can you open a manual PR `git cherry-pick -x` ing the necessary commits? Maybe we also just also need to backport another formatting fix to cause the trivial backport to succeed.
