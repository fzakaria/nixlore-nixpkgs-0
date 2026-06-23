From: "blm768" <blm768@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.124.2 -> 1.125.0
Date: Tue, 23 Jun 2026 19:21:32 +0000
Message-ID: <534610.c4782671475@nixpkgs.nixlore.dev>
In-Reply-To: <534610@nixpkgs.nixlore.dev>
References: <534610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534610#issuecomment-4782671475
X-GitHub-Login: blm768
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to update the hashes for all platforms when bumping the version.

Ah, good catch. I initially built this commit on a personal fork that patched things to only update systems I use myself, and another mess distracted me from fixing that as I was rebasing this onto `master`. I'll get that updated shortly.
