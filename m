From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] iproute2: add patch for redefinition error musl
Date: Sat, 25 Oct 2025 13:07:00 +0000
Message-ID: <451397.c3446684446@nixpkgs.nixlore.dev>
In-Reply-To: <451397@nixpkgs.nixlore.dev>
References: <451397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451397#issuecomment-3446684446
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we can squash it now. It originally used the revert to have two different patches in staging-next ("hacky" patch, #451338 ) and staging ("proper" patch, this PR) at the same time.
