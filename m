From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gethostbyaddr and gethostbyaddr_r return invalid DNS hostnames
Date: Mon, 23 Mar 2026 21:26:35 +0000
Message-ID: <502536.c4113808242@nixpkgs.nixlore.dev>
In-Reply-To: <502536@nixpkgs.nixlore.dev>
References: <502536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502536#issuecomment-4113808242
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant patch in question landed on master about an hour ago: https://sourceware.org/git/?p=glibc.git;a=commit;h=9f5f18aab40ec6b61fa49a007615e6077e9a979b

So I'll go to sleep now and see if it was backported for me tomorrow.
