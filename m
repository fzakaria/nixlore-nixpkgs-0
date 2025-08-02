From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.2.2 -> 1.3.8
Date: Sat, 02 Aug 2025 04:10:47 +0000
Message-ID: <430256.c3146195205@nixpkgs.nixlore.dev>
In-Reply-To: <430256@nixpkgs.nixlore.dev>
References: <430256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430256#issuecomment-3146195205
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just realized, I neglected to update the vscodeVersion on line 47, but it has no effect on the output. I can amend my commit if needed.

For correctness it's better to amend that.  I think it's related to extension compatibility.
