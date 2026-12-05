From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.2 -> 1.4.0
Date: Sat, 05 Dec 2026 21:49:27 +0000
Message-ID: <596128.c7446041064@nixpkgs.nixlore.dev>
In-Reply-To: <596128@nixpkgs.nixlore.dev>
References: <596128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596128#issuecomment-7446041064
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My problem is that i'm a bit unsure about the timeline when the problem with the tpm-plugin will be resolved. From the issue i'm not that confident it will be that soon.

What i know: I'm quite against introducing an `age_1_3` in master. On the release branch i would be somewhat willing to compromise here (if it can't be avoided). But i definitely wouldn't want something we have to rip out again on master.

No objection if someone decides to go for it. But i'm also, just for right now, not willing to do it myself.
