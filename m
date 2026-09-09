From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: add updateScript, fix runtime gaps; 0.1.804-beta -> 0.1.806-beta
Date: Wed, 09 Sep 2026 14:48:56 +0000
Message-ID: <560589.c5603844926@nixpkgs.nixlore.dev>
In-Reply-To: <560589@nixpkgs.nixlore.dev>
References: <560589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589#issuecomment-5603844926
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As said, since it works on the AppImage, it can't be a connectivity issue, and I can download non-GGUF models on the Images -> Create -> Select Image page.
> 
> There are no relevant logs from what I'm seeing for the second issue. For the first one, I get, upon trying to refresh :
> 
> `12:49:44 [INFO] [backend] {"timestamp": "2026-09-09T12:49:44.634933Z", "level": "info", "event": "request_completed", "method": "GET", "path": "/api/models/gguf-variants", "status_code": 404, "process_time_ms": 27.55}`
> 
> There aren't really "reproducibility steps", I just launch the app, go to the relevant sections, and I get these issues.

Can you please let me know what version of the appImage you are using for comparison?
