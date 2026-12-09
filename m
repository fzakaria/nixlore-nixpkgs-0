From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] blender: 5.2.3 -> 5.3.1
Date: Wed, 09 Dec 2026 23:20:33 +0000
Message-ID: <583448.c7569149972@nixpkgs.nixlore.dev>
In-Reply-To: <583448@nixpkgs.nixlore.dev>
References: <583448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583448#issuecomment-7569149972
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and updated to 5.3.1, reran tests.basicRender & tests.blenderTests, verified CUDA build and basic func, and that DLSS works (with `__NV_SIGNED_LOAD_CHECK=none`).
