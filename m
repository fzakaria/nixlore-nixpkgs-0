From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyseerr: rename jellyseerr to seerr
Date: Sun, 15 Feb 2026 20:06:08 +0000
Message-ID: <450093.c3905093633@nixpkgs.nixlore.dev>
In-Reply-To: <450093@nixpkgs.nixlore.dev>
References: <450093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450093#issuecomment-3905093633
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the PR should also include at least a deprecation notice of `jellyseerr`. Otherwise people might have a bad surprise when their `jellyseer` options do not work anymore and it results in it being removed from the system.
