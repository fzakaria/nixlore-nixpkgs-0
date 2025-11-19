From: "PukPukov" <PukPukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle: does not respect JAVA_HOME
Date: Wed, 19 Nov 2025 08:29:51 +0000
Message-ID: <453296.c3551409428@nixpkgs.nixlore.dev>
In-Reply-To: <453296@nixpkgs.nixlore.dev>
References: <453296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453296#issuecomment-3551409428
X-GitHub-Login: PukPukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whats the point of limiting functionality intentionally? Its literally "I need feature X (and use it all the time) — no u dont (and we are gonna take it from you)". In the best case scenario it would be just pointless compatibility breakage (if there is some alternative), realistically toolchains most likely would not cover all needs because its a different solution to a different, albeit similar problem (I always just used JAVA_HOME).
