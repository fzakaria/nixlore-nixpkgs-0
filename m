From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ikwiki,ikiwiki-full,imagemagick_light}: migrate to by-name
Date: Fri, 17 Apr 2026 08:36:27 +0000
Message-ID: <509652.r4127268719@nixpkgs.nixlore.dev>
In-Reply-To: <509652@nixpkgs.nixlore.dev>
References: <509652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509652#pullrequestreview-4127268719
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Cannot you use the same pattern as in #510583? AFAICS this would remove the duplication of `*Support` attributes at multiple places.
