From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Mon, 24 Nov 2025 13:41:37 +0000
Message-ID: <463497.r3500442697@nixpkgs.nixlore.dev>
In-Reply-To: <463497@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#pullrequestreview-3500442697
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I helped @CrazyChaoz a few times along the way with this and we worked on getting the changes into an upstreamable shape together, so naturally I approve of these changes and adding him as a maintainer.

Since `tensorflow-lite` is broken on master I think merging this isn't a risky change, but l'd like to leave this open for a bit to give other reviewers a chance to take a look and suggest improvements.

Reviewed-by: mschwaig <mschwaig@users.noreply.github.com>
