From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.12.10 -> 1.12.14
Date: Tue, 31 Mar 2026 09:08:59 +0000
Message-ID: <504814.r4035640786@nixpkgs.nixlore.dev>
In-Reply-To: <504814@nixpkgs.nixlore.dev>
References: <504814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504814#pullrequestreview-4035640786
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for getting this started. Personally, I would prefer to wait for the next upstream element-web release to finalize this packaging refactor. In the meantime we could suggest that upstream seshat adds a Cargo.lock file, maybe even in a PR and use that to patch the source?
