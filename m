From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-{builder,releases}: 0.155.0 -> 0.164.0
Date: Thu, 12 Nov 2026 11:22:29 +0000
Message-ID: <581121.r5873442671@nixpkgs.nixlore.dev>
In-Reply-To: <581121@nixpkgs.nixlore.dev>
References: <581121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581121#pullrequestreview-5873442671
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

package compiles but panics on run, related: https://github.com/open-telemetry/opentelemetry-collector-contrib/issues/51868
fix is included in v0.165.0 please bump:
https://github.com/open-telemetry/opentelemetry-collector-releases/pull/1742
