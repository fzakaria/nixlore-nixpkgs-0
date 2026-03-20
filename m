From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: use structuredAttrs instead of passAsFile
Date: Fri, 20 Mar 2026 14:31:25 +0000
Message-ID: <498304.r3981911957@nixpkgs.nixlore.dev>
In-Reply-To: <498304@nixpkgs.nixlore.dev>
References: <498304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498304#pullrequestreview-3981911957
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on aarch64-darwin: built `google-cloud-sdk-gce.components.alpha`, snapshot JSON is correctly written to `.install/alpha.snapshot.json`.

Reviewed-by: ryan4yin <ryan4yin@users.noreply.github.com>
