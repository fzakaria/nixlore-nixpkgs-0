From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livekit-libwebrtc: use ffmpeg_9
Date: Fri, 13 Nov 2026 09:22:52 +0000
Message-ID: <586977.c6849092113@nixpkgs.nixlore.dev>
In-Reply-To: <586977@nixpkgs.nixlore.dev>
References: <586977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586977#issuecomment-6849092113
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not necessarily against this change once I have time to verify it works, but could you elaborate which ffmpeg 8 CVEs you are referring to? Inside nixpkgs, we usually patch them quickly, so this would be something to address in our ffmpeg package as well.
