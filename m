From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickjs{,-ng}: react to CVE-2026-1144 and CVE-2026-1145
Date: Tue, 03 Feb 2026 08:16:33 +0000
Message-ID: <484886.c3839775476@nixpkgs.nixlore.dev>
In-Reply-To: <484886@nixpkgs.nixlore.dev>
References: <484886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484886#issuecomment-3839775476
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold on, why did you add the known vulnerabilities meta flag for vulnerabilities that you just patched. The package is now marked vulnerable even though it isn't.
