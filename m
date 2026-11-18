From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb3: fix build with system libraries
Date: Wed, 18 Nov 2026 10:50:17 +0000
Message-ID: <589390.c6976337126@nixpkgs.nixlore.dev>
In-Reply-To: <589390@nixpkgs.nixlore.dev>
References: <589390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589390#issuecomment-6976337126
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux build was successful using the community builder, that confirms the only issue was lack of memory.
