From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] various: remove from xorg namespace
Date: Sat, 10 Jan 2026 16:58:50 +0000
Message-ID: <478700.c3733221615@nixpkgs.nixlore.dev>
In-Reply-To: <478700@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700#issuecomment-3733221615
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why these packages specifically? For example, `xorg.bitmap` has been virtually unchanged in 30 years, I don't really see the point of moving it outside, certainly we don't care about faster release cycles.
