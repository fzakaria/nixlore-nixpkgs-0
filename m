From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.11.1 -> 0.12.0
Date: Fri, 24 Apr 2026 10:03:22 +0000
Message-ID: <512659.c4312341207@nixpkgs.nixlore.dev>
In-Reply-To: <512659@nixpkgs.nixlore.dev>
References: <512659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512659#issuecomment-4312341207
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MiniHarinn please note that `pdfcpu`, which is used by [`gotenberg`](https://gotenberg.dev) (which you maintain), has gone through a substantial CLI rewrite. Could you please check if it still works with this version bump? (Of course a pdfcpu requiring functionality should be tested).
