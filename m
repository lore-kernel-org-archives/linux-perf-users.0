Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550125;
	b=4xY+O4UVFJ40FRbsOrhyzKkQaHkZBdA7Vml1WBwLBeT9T6cGoJCAZdU/W9E/TY2yASSx
	 AVp3A5ThpquMuoCWqds4cCmJCRWlgujm+4XwiUCGpyfalblWFjYltob2M0usUNKHOfbEt
	 m5GvSwDudrlAYtqm4GCC07X7qeEs7WN3GhQ5myypAbCH5L53NHyez7PFlDoPU/L01IS3+
	 khPfWgIjczc9Qo+uZcY+aPjFWVD+P1/NMV4MicMjDq5zePtYK7ctr4Izew+EG5ll+0/7D
	 83Z9no6O43YId45K8e4B3AXim0cplr46QFlEPAayIP+pCbTmAsByBCBfNtdmbxzYcdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ck2fj2GtYUp+4Y4gdbpKAL+XSNUkf2TyI0jb1kFs+7s=;
	b=5elQwXBeh4/pIIGRkIRhYDFwVeVw4SwNUOSwadYi2XMBKh0ryNzY1STIyfFwZpBbe6N4
	 PiAiQfeaCYRJF/TWaWgy26cJ39uNKLYIDL7FCPwV+z/d9HjB+353JmtIMs1pyDV7SRFkV
	 pgINHEDcLIzs2ZlqST2VeWRtKqb6PdyBd0biM0fC6+q6uBk0+c2eWBn7IZX+U3YChn5ld
	 C6zLZuX+EA9SgsJwcIYzO9hl7TimQp3bnK1oSuGhEl5r95ZlQia7zEBN6wGX1fs1BSDr+
	 GiUcKj1UA9bXzFdl5pG4GKYpIJWVfzCx9h1Eq4edP0Oz9MzanXaCHMg75jlrRBJOCsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmTuyhnS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29DF606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 23:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OmTuyhnS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EE971F000DA;
	Thu, 17 Dec 2026 23:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550124;
	bh=ck2fj2GtYUp+4Y4gdbpKAL+XSNUkf2TyI0jb1kFs+7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OmTuyhnSnHmpyUW4EIO+BatpOkODMKQxhQgXfmEf4o4dhJrglQHBXtV6Ahc7pBYZI
	 K3VWi8iCZ88SHUAN15HjiAh+H/ZHhcpn/hwwoLSD59P4VDPxys4W7s+doCcCPOXobb
	 N6K8lrSecX4/O1Fm1I77qKm6F7bUWXJ9lKDv/sCSAPmFHPvdB7SJM34COz7erBxIJO
	 uvm2BEWm8hBzuS7Jn6zoKzeOKvG3B9fv2MuvFRX2kkiBJwuO+BsPKC2I48J4sciB3B
	 jQ8+eqMYPWIgsH1LkbDjdgaI5GA9JG4gUmlK1rby9P94Z+2DHxHMrvICJDHcb5GcuU
	 SAvPHG292aXSw==
Message-ID: <sashiko-outbox-276381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/19] perf test: Add tests for multiple binary types
 in DSO data cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217231703.1736290-10-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
 <20261217231703.1736290-10-namhyung@kernel.org>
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
Date: Thu, 17 Dec 2026 23:28:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf test: unclamped fd limit in
  test__dso_data_multi_type_cache()
- [Low] perf test: unchecked open_files_cnt() error in
  test__dso_data_multi_type()
--

commit d7c8e1d0517c97e00bf28cf5c007a5e1065f2e07
Author: Namhyung Kim <namhyung@kernel.org>

perf test: Add tests for multiple binary types in DSO data cache

This commit adds two unit tests in tests/dso-data.c verifying per-binary-ty=
pe
file sizes, file descriptors, data caches, error statuses, and eviction at
the open file descriptor limit.

> diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
> index 5f1f379abc144..e454f2d06bfa0 100644
> --- a/tools/perf/tests/dso-data.c
> +++ b/tools/perf/tests/dso-data.c

[ ... ]

> @@ -413,10 +418,438 @@ static int test__dso_data_reopen(struct test_suite=
 *test __maybe_unused, int sub

[ ... ]

> +static int test__dso_data_multi_type(struct test_suite *test __maybe_unu=
sed,
> +				     int subtest __maybe_unused)
> +{
> +	char symfs[] =3D "/tmp/perf-test-symfs-XXXXXX";
> +	char bin_path[PATH_MAX], dbg_path[PATH_MAX];
> +	const char *saved_symfs =3D symbol_conf.symfs;
> +	struct machine machine;
> +	struct rlimit saved_rlim;
> +	struct dso *dso =3D NULL;
> +	long nr_end, nr =3D open_files_cnt();

[Severity: Low]
Should nr be checked for a negative return from open_files_cnt()?

When opendir() on /proc/self/fd fails, open_files_cnt() returns TEST_FAIL
(-1).  Without checking nr < 0, the test runs to out_cleanup where nr_end
also gets -1, so nr =3D=3D nr_end passes and the test returns TEST_OK witho=
ut
checking for leaked file descriptors.

[ ... ]

> +static int test__dso_data_multi_type_cache(struct test_suite *test __may=
be_unused,
> +					   int subtest __maybe_unused)
> +	__context_unsafe(/* single-threaded test */)
> +{

[ ... ]

> +	limit =3D nr * 4;
> +	if (set_fd_limit(limit))
> +		goto out_cleanup;
> +
> +	/* This is our internal dso open FDs limit (limit / 2). */
> +	dso_cnt =3D limit / 2;
> +	if (dso_cnt < 4)
> +		goto out_cleanup;

[Severity: Low]
Can limit exceed saved_rlim.rlim_max or fall below 8 here?

set_fd_limit() passes n directly as rlim_cur without capping against
rlim_max, so if the process inherits enough open descriptors that nr * 4
exceeds saved_rlim.rlim_max (e.g. rlim_max =3D=3D 1024 and nr >=3D 257),
setrlimit() fails with EINVAL and the test returns TEST_FAIL.

Similarly, if nr < 2 (for instance when stdin and stderr are closed),
dso_cnt is less than 4 and the test fails unnecessarily.  Clamping limit
between 8 and saved_rlim.rlim_max avoids both failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217231703.1736=
290-1-namhyung@kernel.org?part=3D9
