From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix tests after notify_push changes
Date: Sat, 25 Oct 2025 14:26:57 +0000
Message-ID: <455371.c3446766208@nixpkgs.nixlore.dev>
In-Reply-To: <455371@nixpkgs.nixlore.dev>
References: <455371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455371#issuecomment-3446766208
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Regardless of whether we switch to mkDefault, I think we should remove it from the tests. I don't have a strong opinion about the mkDefault change.
