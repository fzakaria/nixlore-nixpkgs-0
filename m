From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: allow multiple specifications of extraConfig
Date: Sun, 28 Dec 2025 13:35:36 +0000
Message-ID: <465121.r3614687369@nixpkgs.nixlore.dev>
In-Reply-To: <465121@nixpkgs.nixlore.dev>
References: <465121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465121#pullrequestreview-3614687369
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This shouldn't break existing configurations, as they would have had eval errors before. LGTM

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>
