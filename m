From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: leave comment why ffmpeg was pinned
Date: Wed, 28 Jan 2026 01:18:21 +0000
Message-ID: <483790.r3714178137@nixpkgs.nixlore.dev>
In-Reply-To: <483790@nixpkgs.nixlore.dev>
References: <483790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483790#pullrequestreview-3714178137
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for sticking through.

This can go as-is but if you want, you could look into making the ffmpeg version used depend on the firefox version; using newer ffmpeg in builds that support it.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
