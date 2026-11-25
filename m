From: "robjtede" <robjtede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: opt out of telemetry by default
Date: Wed, 25 Nov 2026 14:23:46 +0000
Message-ID: <592653.c7165212226@nixpkgs.nixlore.dev>
In-Reply-To: <592653@nixpkgs.nixlore.dev>
References: <592653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592653#issuecomment-7165212226
X-GitHub-Login: robjtede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a `T3CODE_OTEL_SDK_DISABLED=true` flag which we've been recommended to set at work too. Though I've not check whether this gets disabled as part of a `T3CODE_TELEMETRY_ENABLED=false` configuration.
