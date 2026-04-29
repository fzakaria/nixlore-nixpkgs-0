From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Wed, 29 Apr 2026 12:14:20 +0000
Message-ID: <514056.c4343547862@nixpkgs.nixlore.dev>
In-Reply-To: <514056@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#issuecomment-4343547862
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've since found that the docs build using hotdoc doesn't work in orc, most likely due to issues fixed by this PR: https://github.com/NixOS/nixpkgs/pull/431131
I'll therefore disable devdocs in orc for now.
