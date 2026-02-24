From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libsoup: heap use-after-free in libsoup message queue handling during http/2 read completion
Date: Tue, 24 Feb 2026 18:42:53 +0000
Message-ID: <481322.c3954008240@nixpkgs.nixlore.dev>
In-Reply-To: <481322@nixpkgs.nixlore.dev>
References: <481322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481322#issuecomment-3954008240
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstable: fixed by #492048
stable: fixed by #493578
