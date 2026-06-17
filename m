From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sprite: 0.0.1-rc43 -> 0.0.1-rc44
Date: Wed, 17 Jun 2026 13:49:13 +0000
Message-ID: <532217.c4730950674@nixpkgs.nixlore.dev>
In-Reply-To: <532217@nixpkgs.nixlore.dev>
References: <532217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532217#issuecomment-4730950674
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work! Just a nit, but could you actually split your change into two commits?
- `sprite: 0.0.1-rc43 to 0.0.1-rc44`
- `sprite: disable upgrade check warning`

---

*Also, I am a bit confused, you have checked that you ran `nixpkgs-review`, but did not published the result; 
Anyway I'll run it again just to make sure it builds on other systems that I cannot test.*
