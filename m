From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rtl-sdr-*: add dev output
Date: Thu, 28 Aug 2025 20:48:43 +0000
Message-ID: <437733.c3234895326@nixpkgs.nixlore.dev>
In-Reply-To: <437733@nixpkgs.nixlore.dev>
References: <437733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437733#issuecomment-3234895326
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. Could you please clarify what prompted you to make this change?

To avoid depending on `-dev` dependencies in the runtime closure.
