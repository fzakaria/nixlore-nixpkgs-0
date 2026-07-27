From: "telometto" <telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave-origin: on-boarding at each start-up
Date: Mon, 27 Jul 2026 09:41:43 +0000
Message-ID: <546226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546226
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Each time the browser is closed, opening it up again shows the whole on-boarding process: set as default browser and import settings etc. from another browser.

### Steps to reproduce

1. Close all tabs/shut down the browser
2. Reopen the browser

### Expected behaviour

1. Close the browser
2. Reopen and, if the browser has previously undergone the on-boarding process at least once, show the home page

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.39, NixOS, 26.05 (Yarara), 26.05.20260724.597283a`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.8`
- channels(root): `"nixos-24.05"`
- nixpkgs: `/nix/store/8f0lb3wmc172l9zk9rpcwlz39hxzqdxp-source`

### Notify maintainers

@JeffLabonte 
@uskudnik 
@buckley310 
@SuperSandro2000 
@Jappie3 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546226
