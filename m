From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: allow user to configure state dir
Date: Sat, 11 Apr 2026 10:06:19 +0000
Message-ID: <486701.c4229238691@nixpkgs.nixlore.dev>
In-Reply-To: <486701@nixpkgs.nixlore.dev>
References: <486701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486701#issuecomment-4229238691
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR linked above this comment removes DynamcUser which already removes much of the currently required complexity and maybe after that all those things can easily live in a persons own config?

I agree, I think with #508178 this PR isn't really needed anymore, and anything further can be done in the user-side config. Thanks for the heads-up!
