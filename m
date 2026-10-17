From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfmt: rename attribute to jfmt-rs
Date: Sat, 17 Oct 2026 19:47:41 +0000
Message-ID: <575288.c6239896394@nixpkgs.nixlore.dev>
In-Reply-To: <575288@nixpkgs.nixlore.dev>
References: <575288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575288#issuecomment-6239896394
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO, the alias should warn and work, not throw, so it isn't an immediately breaking change. It can be made to throw later.
