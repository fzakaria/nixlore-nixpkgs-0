From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: package abandoned by upstream
Date: Mon, 13 Apr 2026 17:38:48 +0000
Message-ID: <490996.c4238420241@nixpkgs.nixlore.dev>
In-Reply-To: <490996@nixpkgs.nixlore.dev>
References: <490996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490996#issuecomment-4238420241
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, we could make it incus only. Or I'd probably suggest leaving it in place and marking it as insecure. Then providing a flag for Incus users to toggle it off (or on depending on what is best for users).
