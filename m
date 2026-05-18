From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse2: drop
Date: Mon, 18 May 2026 12:32:03 +0000
Message-ID: <521536.c4477688859@nixpkgs.nixlore.dev>
In-Reply-To: <521536@nixpkgs.nixlore.dev>
References: <521536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521536#issuecomment-4477688859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the ideas that where shared yesterday in the Security Discussion Matrix Chat are a good requirement for this:

Make fuse2 opt-in and enable it explicitly for every module and than work with upstream to migrate those away. So fuse2 will probably not go for a while...
