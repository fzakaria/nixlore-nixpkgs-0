From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scenic-view: use Gradle 8
Date: Sun, 30 Aug 2026 04:27:05 +0000
Message-ID: <482815.c5466692536@nixpkgs.nixlore.dev>
In-Reply-To: <482815@nixpkgs.nixlore.dev>
References: <482815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482815#issuecomment-5466692536
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making the decision to mark it broken on aarch64-linux, since this is the last package that requires gradle_7.
