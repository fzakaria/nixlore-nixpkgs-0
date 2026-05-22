From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vnu: rename from validator-nu
Date: Fri, 22 May 2026 21:55:37 +0000
Message-ID: <523158.r4349027118@nixpkgs.nixlore.dev>
In-Reply-To: <523158@nixpkgs.nixlore.dev>
References: <523158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523158#pullrequestreview-4349027118
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks compatibility for everyone currently referencing `validator-nu` in their configuration files. We shouldn’t do that without a strong reason.
