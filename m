From: "DannyDannyDanny" <DannyDannyDanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] plane: init at 1.4.3
Date: Mon, 16 Nov 2026 14:29:48 +0000
Message-ID: <538373.c6919274144@nixpkgs.nixlore.dev>
In-Reply-To: <538373@nixpkgs.nixlore.dev>
References: <538373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538373#issuecomment-6919274144
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto current master and moved this from 1.3.1 to 1.4.3. `plane` and `plane.frontend` build, and `services.plane` evaluates with local PostgreSQL and Valkey.

@SuperSandro2000 could you review this, or point it at someone who should? It is still labeled `9.needs: reviewer` and `7.no default reviewers`, and I cannot request a reviewer through the API from this account.
