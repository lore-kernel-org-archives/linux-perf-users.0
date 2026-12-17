Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497420;
	b=ke//0CYEr2WV5Sg5RozhknxkLGLHxWpLbwGVDILd3ARzz9vDdQJsbw5wdf6NB0/w3xXD
	 fUfr8yRsgnBSdpRWSM4gYnpR880EWcL4b1w8pyTkio61JxO+LOaPnDu7eDKelYsVZD0J2
	 YLfjzkRYfEXx+276a2xRBbbMlCErhJ/ItsDPOIRMdwxB29TJYmChnmKFNdZ1KzE4Ja9cf
	 XDh2zG1ZWMW0Q0uxEMMvMLv2yz4hLGZJXszurQTWYzsefNTgRpj9XTMlEzEtuWBUnkOoq
	 9hBg2jmAs0wZDu8ID1EJ2/O7oTSTccQTxH0CQLZjkDNImYwTWXP3DdkgyUNegUhq3SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497420;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=17JqujtAySVZ7n+hlUJaMkbMrfgU/7yjYU/ZGRJyBeU=;
	b=3erQtUsTVQFTjeK+1yrJcfiefRL6+SsycVWKuHAr1oXmff1G4OXZNbzkW4UUlZkooXiT
	 Iv1KIGLiPsKWbGYULAsiyEOBnQu+ZzOtdoufRXaTQVbiRgWTFOqjePd7cD10iiOina3De
	 PrtL1G9ybvVsUyIzQo1k8y8aTvv88uHO6VBoLOYU+AeA5LxRP01vzex2OoPbugSnQMs95
	 8zlVN3pX5dtvmdObwuR4n+s1RkCDweU06uxsqz+u67fhkuvNTWxiQhiT/rrT2iC0jpyCe
	 aKAnbH4xXWrczqn6KAlgyct55liLMoc9M+5c3as7paRUWHy753EnpcOU2ggUcasJjWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhWfSE8C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D8B606A696
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 08:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhWfSE8C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111341F00936;
	Thu, 17 Dec 2026 08:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497420;
	bh=17JqujtAySVZ7n+hlUJaMkbMrfgU/7yjYU/ZGRJyBeU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bhWfSE8CeAQo4HU32HxRk9M8zIbZivxT93DMwIq+G1zXdo9BbetRgZkT8umkoF4rI
	 y0rZXE/fNvgQpyFFT9dVBrISLwo8l9lc3DiLJG4M+ltWwnOfpeKU/gxt7j+G8jkZjL
	 vr1H0/JM3Lqy1TozA4j1rKFJyw2xt+44cSYy0x+GlFMFOCH6O3uktdbkv8UD9QbfC4
	 qqEc0/5qWzdrp2fcg4NGH8fbavgJfwnKRJloyCDVhkZud/0wju3g3xuhe8af3Ak5iZ
	 SsxVIxvMAEctJJbiXDpjnPs5BTM839QREiyiI+3WxFSLnqLXF6jyosvcQ8ZqWDb0rb
	 D2OOdeXfDoVIA==
Message-ID: <sashiko-outbox-274822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf stat: Escape cgroup names in JSON output
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ng Tian Xun" <luckilystar08@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261217084213.30781-1-luckilystar08@gmail.com>
References: <20261217084213.30781-1-luckilystar08@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:50:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] perf stat: missing Signed-off-by trailer in commit message
- [Low] perf test: ASCII /proc/mounts decoding fails on non-ASCII mounts
- [Low] perf tests: cgroup directories and tempfile leaked on timeout or
  SIGTERM
--

commit 635711dbeb3b4787288cee121e234c1bba2ffa41
Author: Ng Tian Xun <luckilystar08@gmail.com>

> perf stat: Escape cgroup names in JSON output
>
> The cgroup field in perf stat JSON output prints the name with %s.
> A systemd-style name with a literal backslash-x escape produces
> invalid JSON. A name with a literal backslash-n is valid JSON but
> decodes to a different name.
>
> Move the existing JSON string writer out of perf data convert and
> use it for the cgroup field. Treat each byte as unsigned so the
> shared writer escapes control bytes without changing UTF-8.
>
> Add a perf test that checks cgroup names round trip through JSON
> with counted CPU-clock events. It fails with an invalid escape on
> an unmodified build and passes with the fix. The existing stat
> JSON tests and JSON data converter tests also pass.
>
> Fixes: df936cadfb58 ("perf stat: Add JSON output option")

[Severity: High]
The commit message is missing a Signed-off-by trailer.

> diff --git a/tools/perf/tests/shell/stat+json_output_cgroup.sh b/tools/pe=
rf/tests/shell/stat+json_output_cgroup.sh
> new file mode 100755
> index 0000000000000..fc6cb7799ea77
> --- /dev/null
> +++ b/tools/perf/tests/shell/stat+json_output_cgroup.sh
> @@ -0,0 +1,98 @@

[ ... ]

> +def perf_cgroup_mount():
> +    unified =3D None
> +    with open("/proc/mounts", encoding=3D"ascii") as mounts:
> +        for line in mounts:
> +            _, path, fs_type, options, *_ =3D line.split()
> +            if fs_type =3D=3D "cgroup" and "perf_event" in options.split=
(","):
> +                return Path(path)
> +            if fs_type =3D=3D "cgroup2":
> +                unified =3D Path(path)
> +    return unified

[Severity: Low]
Can opening /proc/mounts with encoding=3D"ascii" raise UnicodeDecodeError on
hosts with non-ASCII mount paths?

show_vfsmnt() only escapes space, tab, newline, and backslash, emitting UTF=
-8
bytes verbatim.  On a cgroup2-only host, perf_cgroup_mount() scans to the e=
nd
looking for a v1 perf_event mount, so any unrelated non-ASCII mount fails t=
he
test.  Using encoding=3D"utf-8" with errors=3D"surrogateescape" would avoid=
 this.

[ ... ]

> +            with tempfile.NamedTemporaryFile() as stats:
> +                run =3D subprocess.run(
> +                    ["perf", "stat", "-j", "-C", cpu, "-e", "cpu-clock",
> +                     "-G", group, "-o", stats.name, "--", sys.executable,
> +                     "-c", workload, cpu, str(node / "cgroup.procs")],
> +                    stdout=3Dsubprocess.DEVNULL, stderr=3Dsubprocess.PIP=
E,
> +                    text=3DTrue, env=3Ddict(os.environ, LC_ALL=3D"C"), t=
imeout=3D10,
> +                )

[ ... ]

> +        finally:
> +            node.rmdir()
> +        print("Cgroup name round trip: " + repr(name))
> +finally:
> +    root.rmdir()

[Severity: Low]
Does a subprocess timeout or SIGTERM leak the test cgroup directories?

When timeout=3D10 expires, subprocess.run() sends SIGKILL only to perf, lea=
ving
the workload grandchild in node/cgroup.procs.  node.rmdir() then fails with
EBUSY and root.rmdir() with ENOTEMPTY, leaking both cgroups and masking
TimeoutExpired.  Tearing down a process group would stop the workload first.

Also, neither the shell wrapper nor Python handles SIGTERM, which perf test
forwards on interruption, so the finally blocks and NamedTemporaryFile clea=
nup
are skipped and both cgroup directories and the stats file leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217084213.3078=
1-1-luckilystar08@gmail.com?part=3D1
