From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ttf-envy-code-r: fix source, use installFonts
Date: Sun, 12 Jul 2026 15:19:15 +0000
Message-ID: <539721.c4951695241@nixpkgs.nixlore.dev>
In-Reply-To: <539721@nixpkgs.nixlore.dev>
References: <539721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539721#issuecomment-4951695241
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       Last 11 log lines:
       > structuredAttrs is enabled
       >
       > trying https://download.damieng.com/fonts/original/EnvyCodeR-PR7.zip
       > curl: (6) Could not resolve host: download.damieng.com
       > Warning: Problem : timeout. Retrying in 1 second. 3 retries left.
       > curl: (6) Could not resolve host: download.damieng.com
       > Warning: Problem : timeout. Retrying in 2 seconds. 2 retries left.
       > curl: (6) Could not resolve host: download.damieng.com
       > Warning: Problem : timeout. Retrying in 4 seconds. 1 retry left.
       > curl: (6) Could not resolve host: download.damieng.com
       > error: cannot download source from any mirror
```
