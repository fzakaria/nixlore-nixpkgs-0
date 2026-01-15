From: "greed42" <greed42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentelemetry-collector: All versions after 0.124.0 are still actually 0.124.0
Date: Thu, 15 Jan 2026 13:49:47 +0000
Message-ID: <480348.c3754968065@nixpkgs.nixlore.dev>
In-Reply-To: <480348@nixpkgs.nixlore.dev>
References: <480348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480348#issuecomment-3754968065
X-GitHub-Login: greed42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a fix working for otelcol and otelcol-contrib at <https://github.com/greed42/nixpkgs/commit/e0a2986410f053e2c8e5032b85973bf500801992> (both NixOS 25.11 and unstable); I need to get the hashes for the other two subcomponents before I can make it a PR.
