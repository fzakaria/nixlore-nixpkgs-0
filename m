From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver-manager_6: include `watchdog`
Date: Tue, 10 Mar 2026 10:40:48 +0000
Message-ID: <498379.c4030418401@nixpkgs.nixlore.dev>
In-Reply-To: <498379@nixpkgs.nixlore.dev>
References: <498379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498379#issuecomment-4030418401
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, right.  Sounds OK to me, except that maybe we'd better just include it unconditionally; I'm not sure 🤔   The watching also applies to some policy files, e.g. RPZs, by the way.

And I personally wouldn't use the parentheses, but that's not important at all.
