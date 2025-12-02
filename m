From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] termbook: mark vulnerable
Date: Tue, 02 Dec 2025 15:42:20 +0000
Message-ID: <466983.c3602680051@nixpkgs.nixlore.dev>
In-Reply-To: <466983@nixpkgs.nixlore.dev>
References: <466983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466983#issuecomment-3602680051
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is eligible to be backported, according to our policy? It's backwards-incompatible and none of the exceptions seem to apply. Feel free to re-open if you disagree. 

(But if it was, it should be backported to 25.11, not 25.05)
