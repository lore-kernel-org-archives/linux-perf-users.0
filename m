Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585923;
	b=aEYnZtKag10w5W2wsgsznQ5DoKCRlvAUaLJv2glFc9dXJwlmWHERZ8lVQN3qnnbwcweB
	 McVAUQlswi4mvXa8WuGgCFcv+n83kPkEE1YDynm5paMe06jtxglyT+7bWGsPIkSlkIWMw
	 TwbnIpn6p2M9eFWLGQzlaiMVpBR8cEwVEIRXBf1cyAx+j0++N8LuAfmYHdZWngYEJHORg
	 2yfqvtTlFgyk7s1n+mvdSoOJE5IFWHu8/yoaGdkY6nQOCCa/hKCITBa5P++7LPsC0iw2I
	 XzT7z1hxDMBli3IdA1fKNoAiIEbUc6LYHChzfHeO5QqJoDaJniZ/Tc9O6swQ5djE6mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZV3KP7+3hvuo+tdrj7IDKp/ACUW/aeluwCJ9p5bnNAA=;
	b=vJODSqc4We8OJE0QMTaLj5FxMCM4Ex0V0gwHMzdtb0pHWbGjAatuXKrsio4eeNL/qE9/
	 WFhXpTbyg/NXbQIgSI911N3ImZQJYV8z7OvFk4ZC2/B33sUDW72b3P33RDcSLPUf5855h
	 hVKrkNKH4d9upUwieNo0Zjdi2pa38CNa8ILNyONUJKWw6IFnGb6czdrOdgXP9TOviJiF0
	 PzlF5PUMFQYrC50xFiShmO0yxEKkW489JFKJNwnBrHY3CavVBk9lAU5zVTUOgLOcVXnf3
	 Zz9nvOuoJPHdwWPpQRBqF1Irm5Zml7zVsQlodij+9jtMJ9NUdGYwLpFzhpX69XC75zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZXR/PnPf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73D6606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXR/PnPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37F441F0093B;
	Sun,  6 Dec 2026 19:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585923;
	bh=ZV3KP7+3hvuo+tdrj7IDKp/ACUW/aeluwCJ9p5bnNAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZXR/PnPfDvB5LkoktefS4fFZuMZA43ihUjdgMA2VjbNwLOtcbWV4EPcqJJP0i6m0t
	 8J+ZvMZKu/KKo/KbH+5GwXJ2wAmcOiledn49jAKeVDTfu+1kdc+JBxQyzXJQnfKcEd
	 5QPlOGY8xJwQWs+YH4GcgKjJQ0u6l6O2djkhnBoFKRPk0ogzGb+bTvZZxdPlj3DFL0
	 lnvy12lBT5Dn9pFD4+gHVh8n/ptkWqD9B7okHf/EyKC9L/bdctzIp+tLosSPIb3oDH
	 hU9iV4TmrlVe0BnFEEyK7+cDKA5fnU9A5nPgaxj2RA+Ozur6lrQTkffMq2fmlirjjt
	 xe4B397p9ZmVw==
Message-ID: <sashiko-outbox-252796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/13] perf test: Remove perftool-testsuite drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206192116.139444-14-irogers@google.com>
References: <20261206192116.139444-1-irogers@google.com>
 <20261206192116.139444-14-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:38:42 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf test: mixed-exclusive base_report duplicates headers in
  parallel mode
--

commit 7da92f3bb5955473ba940f454882c589c218cd3f
Author: Jakub Brnak <jbrnak@redhat.com>

perf test: Remove perftool-testsuite drivers

This commit removes the perftool-testsuite_probe.sh and
perftool-testsuite_report.sh wrapper scripts and stops skipping base_
directories in append_suites_in_dir(), exposing base_probe and base_report
as native perf test suites.

> diff --git a/tools/perf/tests/tests-scripts.c b/tools/perf/tests/tests-sc=
ripts.c
> index 3be49d6fb87ba..45017946492a4 100644
> --- a/tools/perf/tests/tests-scripts.c
> +++ b/tools/perf/tests/tests-scripts.c
> @@ -525,9 +525,6 @@ static void append_suites_in_dir(int dir_fd,
>  		if (!is_directory_fd(dir_fd, ent))
>  			continue;
> =20
> -		if (strncmp(ent->d_name, "base_", 5) =3D=3D 0)
> -			continue; /* Skip scripts that have a separate driver. */
> -
>  		/* Scan subdir for test cases */
>  		fd =3D openat(dir_fd, ent->d_name, O_PATH);
>  		if (fd < 0)

[Severity: Low]
Does exposing base_report as a native suite break parallel perf test output
formatting?

base_report mixes exclusive subtests (indices 0, 1, 2, 5, 6) with
non-exclusive ones (indices 3 and 4).  In default parallel mode,
build_suites() orders base_report after suite__basic_mmap, while
__cmd_test() runs non-exclusive subtests in pass 1 and exclusive in pass 2.

In pass 1, finish_tests_parallel() prints the base_report header and .4/.5
after suite__basic_mmap.1, out of suite order.  In pass 2, finish_test()
prints a header only for curr_test_case =3D=3D 0, leaving suite__basic_mmap
.2..5 under base_report and duplicating the base_report header at .1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206192116.1394=
44-1-irogers@google.com?part=3D13
