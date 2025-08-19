From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Tue, 19 Aug 2025 19:20:39 +0000
Message-ID: <434890.c3201941590@nixpkgs.nixlore.dev>
In-Reply-To: <434890@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#issuecomment-3201941590
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This feels cleaner! Made a few extra suggestions.

resolved the comments and was also able to make this a bit smaller as we don't need the extra nativeBuildInputs
