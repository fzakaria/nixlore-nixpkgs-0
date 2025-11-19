From: "ValJed" <ValJed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wf-recorder: Option 'pix_fmts' is not a runtime option and so cannot be set after the object has been initialized
Date: Wed, 19 Nov 2025 21:50:54 +0000
Message-ID: <461996.c3554768665@nixpkgs.nixlore.dev>
In-Reply-To: <461996@nixpkgs.nixlore.dev>
References: <461996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461996#issuecomment-3554768665
X-GitHub-Login: ValJed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the version just needs to be updated to 0.6.0. See this [thread](https://github.com/ammen99/wf-recorder/issues/329) ad this [PR](https://github.com/ammen99/wf-recorder/pull/324).
