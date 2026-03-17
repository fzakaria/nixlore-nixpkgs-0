From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: use isType for optionType
Date: Tue, 17 Mar 2026 11:15:19 +0000
Message-ID: <499943.r3959998501@nixpkgs.nixlore.dev>
In-Reply-To: <499943@nixpkgs.nixlore.dev>
References: <499943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499943#pullrequestreview-3959998501
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Lgtm.

The change from `or null` to `or ""` should not matter for the public api

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>
