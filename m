From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: remove unused pcre dependency
Date: Sun, 26 Jul 2026 08:19:58 +0000
Message-ID: <545764.r4781270253@nixpkgs.nixlore.dev>
In-Reply-To: <545764@nixpkgs.nixlore.dev>
References: <545764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545764#pullrequestreview-4781270253
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

pcre in a script runtime input is almost never necessary, and certainly not here. ty

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
