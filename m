From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 9.0 -> 9.2
Date: Thu, 26 Feb 2026 00:38:07 +0000
Message-ID: <494059.c3963132713@nixpkgs.nixlore.dev>
In-Reply-To: <494059@nixpkgs.nixlore.dev>
References: <494059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494059#issuecomment-3963132713
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pyrotek45 I asked the Ardour developers and they said that ideally, the plugin statically links libGL.
Which plugins have this issue?
Can we change *them* instead?
