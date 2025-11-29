From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: make deno available to python dependents
Date: Sat, 29 Nov 2025 22:58:33 +0000
Message-ID: <466381.c3592006335@nixpkgs.nixlore.dev>
In-Reply-To: <466381@nixpkgs.nixlore.dev>
References: <466381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466381#issuecomment-3592006335
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This approach can/should be extended to the other dependencies where feasible. E.g. kodiPackages.sendtokodi also complained about missing ffmpeg (might not be helpful in this case, as it only extracts links with yt-dlp).
