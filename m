From: "kugland" <kugland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] puredata: 0.55-2 -> 0.56-5
Date: Mon, 28 Sep 2026 00:01:45 +0000
Message-ID: <567538.c5861040715@nixpkgs.nixlore.dev>
In-Reply-To: <567538@nixpkgs.nixlore.dev>
References: <567538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567538#issuecomment-5861040715
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon I have an update to `pd-else` too. Actually, it was because of the new version of `pd-else` that I needed the `puredata` update. How should we do it? Since with the updated `puredata`, old `pd-else` build will fail, and with the old `puredata`, updated `pd-else` will fail?
