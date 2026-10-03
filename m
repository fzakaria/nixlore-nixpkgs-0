From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actions-languageserver: init at 0.3.61
Date: Sat, 03 Oct 2026 09:39:58 +0000
Message-ID: <477307.c5967865285@nixpkgs.nixlore.dev>
In-Reply-To: <477307@nixpkgs.nixlore.dev>
References: <477307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477307#issuecomment-5967865285
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi sorry, I've just noticed, commit order is wrong, actions-languageserver: init at 0.3.61 is referencing maintainer attribute that is defined in next commit, it should be the other way around
