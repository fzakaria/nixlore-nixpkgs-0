From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Authenticated_users_can_bypass_the_Expression_sandbox_mecha?= =?utf-8?q?nism_to_achieve_full_remote_code_execution_on_n8n=E2=80=99s_mai?= =?utf-8?q?n_node.?=
Date: Fri, 06 Feb 2026 18:48:32 +0000
Message-ID: <487568.c3862046816@nixpkgs.nixlore.dev>
In-Reply-To: <487568@nixpkgs.nixlore.dev>
References: <487568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487568#issuecomment-3862046816
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unstable is on n8n v2.6.3, 25.11 is on v1.123.11. According to https://github.com/advisories/GHSA-5xrp-6693-jjx9, it's patched on unstable and stable currently vulnerable, fix is at https://github.com/NixOS/nixpkgs/pull/487375.
