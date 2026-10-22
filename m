From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: use system CA certificates
Date: Thu, 22 Oct 2026 17:18:10 +0000
Message-ID: <576870.c6346799956@nixpkgs.nixlore.dev>
In-Reply-To: <576870@nixpkgs.nixlore.dev>
References: <576870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576870#issuecomment-6346799956
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also consider using https://docs.rs/rustls-platform-verifier/latest/rustls_platform_verifier/ instead of native certs
