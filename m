From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 1.4.9 -> 1.5.84
Date: Sat, 06 Dec 2025 13:32:09 +0000
Message-ID: <468269.c3620385104@nixpkgs.nixlore.dev>
In-Reply-To: <468269@nixpkgs.nixlore.dev>
References: <468269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468269#issuecomment-3620385104
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the pastel update gets merged before this, it should just disappear from this PR because of how git merges work, or you can rebase on top of master. Also, this needs to target staging because of the rebuild count. We can keep this open though, 1.6 stable should hopefully be soon-ish.
