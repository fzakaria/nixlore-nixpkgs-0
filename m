From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydub: don't warn on calls to ffmpeg
Date: Fri, 31 Jul 2026 02:25:23 +0000
Message-ID: <546854.c5138544442@nixpkgs.nixlore.dev>
In-Reply-To: <546854@nixpkgs.nixlore.dev>
References: <546854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546854#issuecomment-5138544442
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spotted the warning in `nixosTests.open-webui` log and I can confirm it's no longer there.
