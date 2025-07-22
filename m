From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: avoid manual throw
Date: Tue, 22 Jul 2025 13:19:09 +0000
Message-ID: <426878.r3042973136@nixpkgs.nixlore.dev>
In-Reply-To: <426878@nixpkgs.nixlore.dev>
References: <426878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426878#pullrequestreview-3042973136
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@wolfgangwalther Your reasoning is convincing, we don't need the added complexity of a `throw` in that case.  I approve.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
