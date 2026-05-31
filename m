From: "nelind3" <nelind3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{greetd, ly}: substack login in PAM
Date: Sun, 31 May 2026 10:21:08 +0000
Message-ID: <526154.c4586403083@nixpkgs.nixlore.dev>
In-Reply-To: <526154@nixpkgs.nixlore.dev>
References: <526154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526154#issuecomment-4586403083
X-GitHub-Login: nelind3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hadn't seen that issue before making this PR thus the reference coming later. But yea I think that's a better long term solution, this is more of a stop gap fix. I might take a stab at implementing something generic later. Just need to think about how best to do that, and how best to do it without breaking lemurs.
