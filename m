From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] keycloak.plugins: unbreak maven 3.9.16 builds, modernize, add MFA authenticators
Date: Tue, 14 Jul 2026 19:31:24 +0000
Message-ID: <541744.c4973162203@nixpkgs.nixlore.dev>
In-Reply-To: <541744@nixpkgs.nixlore.dev>
References: <541744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541744#issuecomment-4973162203
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 541744 -p keycloak.plugins.keycloak-2fa-sms-authenticator -p keycloak.plugins.keycloak-2fa-app-authenticator -p keycloak.plugins.keycloak-2fa-email-authenticator -p keycloak.plugins.keycloak-enforce-mfa-authenticator -p keycloak.plugins.keycloak-magic-link -p keycloak.plugins.keycloak-orgs -p keycloak.plugins.keycloak-discord -p keycloak.plugins.keycloak-metrics-spi -p keycloak.plugins.keycloak-remember-me-authenticator -p keycloak.plugins.keycloak-restrict-client-auth -p keycloak.plugins.keycloak-secrets-vault-provider`
Commit: [`f5dc93ea40fc7f7c8954ebbd4f57b929aa151583`](https://github.com/NixOS/nixpkgs/commit/f5dc93ea40fc7f7c8954ebbd4f57b929aa151583) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5dc93ea40fc7f7c8954ebbd4f57b929aa151583..pull/541744/head))
Merge: [`86c08fca270d2f716bd12d6dbaf8b69371e010b4`](https://github.com/NixOS/nixpkgs/commit/86c08fca270d2f716bd12d6dbaf8b69371e010b4)

Logs: https://github.com/ap-1/nixpkgs-review-gha/actions/runs/29361465205/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- keycloak.plugins.keycloak-2fa-app-authenticator
- keycloak.plugins.keycloak-2fa-email-authenticator
- keycloak.plugins.keycloak-2fa-sms-authenticator
- keycloak.plugins.keycloak-discord
- keycloak.plugins.keycloak-enforce-mfa-authenticator
- keycloak.plugins.keycloak-magic-link
- keycloak.plugins.keycloak-metrics-spi
- keycloak.plugins.keycloak-orgs
- keycloak.plugins.keycloak-remember-me-authenticator
- keycloak.plugins.keycloak-restrict-client-auth
- keycloak.plugins.keycloak-secrets-vault-provider

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- keycloak.plugins.keycloak-2fa-app-authenticator
- keycloak.plugins.keycloak-2fa-email-authenticator
- keycloak.plugins.keycloak-2fa-sms-authenticator
- keycloak.plugins.keycloak-discord
- keycloak.plugins.keycloak-enforce-mfa-authenticator
- keycloak.plugins.keycloak-magic-link
- keycloak.plugins.keycloak-metrics-spi
- keycloak.plugins.keycloak-orgs
- keycloak.plugins.keycloak-remember-me-authenticator
- keycloak.plugins.keycloak-restrict-client-auth
- keycloak.plugins.keycloak-secrets-vault-provider

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 11 packages built:

- keycloak.plugins.keycloak-2fa-app-authenticator
- keycloak.plugins.keycloak-2fa-email-authenticator
- keycloak.plugins.keycloak-2fa-sms-authenticator
- keycloak.plugins.keycloak-discord
- keycloak.plugins.keycloak-enforce-mfa-authenticator
- keycloak.plugins.keycloak-magic-link
- keycloak.plugins.keycloak-metrics-spi
- keycloak.plugins.keycloak-orgs
- keycloak.plugins.keycloak-remember-me-authenticator
- keycloak.plugins.keycloak-restrict-client-auth
- keycloak.plugins.keycloak-secrets-vault-provider
