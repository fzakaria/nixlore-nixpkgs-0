From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] romm: fix import error
Date: Fri, 30 Oct 2026 20:09:05 +0000
Message-ID: <580640.c6532465712@nixpkgs.nixlore.dev>
In-Reply-To: <580640@nixpkgs.nixlore.dev>
References: <580640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580640#issuecomment-6532465712
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out I missed another dependency. The apprise library. I didn't bother syncing up perfectly the `pyproject.toml` libraries. I thought maybe that may be on purpose. If not, I'm more than willing to do that.
