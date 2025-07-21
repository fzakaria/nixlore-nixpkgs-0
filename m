From: "ArcticNimbat" <ArcticNimbat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] odamex: 0.9.5 -> 11.0.0
Date: Mon, 21 Jul 2025 12:00:48 +0000
Message-ID: <426898.c3096450190@nixpkgs.nixlore.dev>
In-Reply-To: <426898@nixpkgs.nixlore.dev>
References: <426898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426898#issuecomment-3096450190
X-GitHub-Login: ArcticNimbat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you, yes that would be because we use wxGTK32 which needs a gsettings schema, I can fix that right now. However I do not use darwin so I have just assumed the build process was the same, should I just drop darwin?
