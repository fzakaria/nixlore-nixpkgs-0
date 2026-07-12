From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: build with webui
Date: Sun, 12 Jul 2026 12:44:04 +0000
Message-ID: <487449.r4680057855@nixpkgs.nixlore.dev>
In-Reply-To: <487449@nixpkgs.nixlore.dev>
References: <487449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487449#pullrequestreview-4680057855
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can't fully test it, but `kluctl webui run` no longer prints `✗ this build of Kluctl does not have the webui embedded`, but instead complains about missing configuration. So it should be good.

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
