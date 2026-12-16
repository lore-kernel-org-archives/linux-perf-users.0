Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411444;
	b=WGNWWCqDnCdI9ExoUp2DNUwtBaPA1Iq6K2KE5L3/JNd/2AQKLUFMsmxDFhm0qbytrrMu
	 +4s8FnlOwYPRLzlIZXvBZGwD77BRpltcjqWbiYruyXluXKb/XYB6qEGXG8K6UT/manBCw
	 dk6Ne4onhpjNhWELBO+bdH2wuAOEPgbTAytzpTfS5fIGgZK2UIuRdyNIp4jgEXHbUZmZF
	 1e+17jY8UfSNTB3FiOYB62XLiJunQ+dO6ESAFHh82stYy+sJV/6jBVTI8id/MPBi+sPyA
	 Y1RZxenqsqceeSLyELSNyBhPl8mL6yPo4y0a9XfEucbUybWa14eW9BKJ7qxWFXDwAZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cGfmcCKmG00ZWgO8yRNu+7A3jiupWBghCPDL7ffttF0=;
	b=3mv3yWbw3AUeU2pFmJ1UwYkX/Bw6B8TzvaibA83iMZL3mQTWnIy40VOEIRubpJax0aEq
	 9nyrCL24XCKAjyDUOAKX3V/p7b/oPbYP7BIZ4ZYePQXldNY5ZPLFFl9HhimXQyt7tWZgK
	 Sr+xGOYOQKCaFcxS8YCMlJKIY4Pk3+ggtAzS/kXhNH0mAkzjwqYcLNZtWgpUjGZ9hWXjH
	 OcWDdiPq2oYAyzOCTAlwc1R/6O+kaoZa8/4qRiEfPHNL9DGaVzrIrdQVJlsWM1prdQ7Nj
	 Iah2QVCZFg4TTB32duQUKIcDT6iW2PlQKWcG0EEFeC/l60JfpLEdsLyTV2+Cp3Qmlew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TJjl9L1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D925606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJjl9L1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBEBF1F00936;
	Wed, 16 Dec 2026 08:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411443;
	bh=cGfmcCKmG00ZWgO8yRNu+7A3jiupWBghCPDL7ffttF0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TJjl9L1/BxJypiOOUO+6A/DqIKTI636+3HdxOznzGFrsUQuhQ+F0jeofc/VcMuCrt
	 yh/v8hkEw7t9wRsU489ukVIzdK+mr9eQPZcD9KlNhDirSi5BhQYUpZhJr3KgfiAhXv
	 qqhOlDdOWQWnRHmJEcc2hl/gXiBOuYDy77BzvxXg4e/uoIYAIRLRaw1t8X+iDgnVNX
	 nhxT7mNnLlzH0XcCpBdLMoDwsxyT4pbHMIC3GAkQvRQeKf4FplyOtwM5Snp6mZmoTq
	 tvYCpYPzcsu+6eEejPZ2Qu6cKjxuxkKwMGnb79hRUp0EZEcqVwKiZVu0NEdXSCnodA
	 Viv/X7YB8CRyA==
Message-ID: <sashiko-outbox-272588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/4] perf tool_pmu: Add schedstat events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216081658.1172967-4-irogers@google.com>
References: <20261216081658.1172967-1-irogers@google.com>
 <20261216081658.1172967-4-irogers@google.com>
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
Date: Wed, 16 Dec 2026 08:57:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf tool_pmu: unchecked u64 overflow in read_u64_dec() bypasses
  validation
- [Low] perf tool_pmu: unchecked snprintf() truncates procfs paths
  before open()
--

commit 4f6d58fc0aa41472fc9ed351a01c53e395eb7286
Author: Ian Rogers <irogers@google.com>

perf tool_pmu: Add schedstat events

This commit adds per-CPU tool PMU events backed by /proc/schedstat runqueue
statistics, parsing all CPUs in a single pass and tracking deltas across
enable/disable transitions and live reads.

> diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
> index c2e73b379f2b8..8fadc9cc5174e 100644
> --- a/tools/perf/util/tool_pmu.c
> +++ b/tools/perf/util/tool_pmu.c

[ ... ]

> @@ -214,6 +224,246 @@ static int read_stat_field(int fd, struct perf_cpu =
cpu, int field, __u64 *val)

[ ... ]

> +static void tool_pmu__warn_schedstat_disabled(const char *procfs)
> +{
> +	static pthread_mutex_t lock =3D PTHREAD_MUTEX_INITIALIZER;
> +	static bool warned;
> +	char path[PATH_MAX], val[4];
> +	ssize_t n;
> +	int fd;
> +
> +	pthread_mutex_lock(&lock);
> +	if (warned) {
> +		pthread_mutex_unlock(&lock);
> +		return;
> +	}
> +	snprintf(path, sizeof(path), "%s/sys/kernel/sched_schedstats", procfs);
> +	fd =3D open(path, O_RDONLY | O_CLOEXEC);

[Severity: Low]
Can snprintf() truncate path here before it is passed to open()?

procfs__mountpoint() returns PROCFS_PATH via strdup() without enforcing a
PATH_MAX bound.  When PROCFS_PATH approaches PATH_MAX, snprintf() silently
truncates the suffix and open() targets an unintended prefix path.

evsel__tool_pmu_open_one() has the same unchecked snprintf() when formatting
"%s/schedstat" into buf.  Checking for a return value less than zero or at
least the buffer size would reject truncated paths with -ENAMETOOLONG (or
skip the open).

[ ... ]

> +static int read_u64_dec(struct io *io, __u64 *val, int *term)
> +{
> +	int ch =3D io__get_char(io);
> +
> +	if (ch < '0' || ch > '9') {
> +		*term =3D ch;
> +		return -EINVAL;
> +	}
> +
> +	*val =3D ch - '0';
> +	while (true) {
> +		ch =3D io__get_char(io);
> +		if (ch >=3D '0' && ch <=3D '9') {
> +			*val =3D (*val * 10) + (ch - '0');
> +		} else {
> +			*term =3D ch;
> +			return 0;
> +		}
> +	}
> +}

[Severity: Low]
Can the digit accumulation in read_u64_dec() overflow *val and bypass
caller validation?

With PROCFS_PATH pointing to a crafted procfs directory, a value exceeding
UINT64_MAX wraps modulo 2^64.  In read_sched_stat_all(), a line like
cpu18446744073709551616 wraps cpu_num to 0, passing the SCHEDSTAT_MAX_CPU
check and overwriting snap->cpus[0].

The same wraparound lets read_sched_stat_version() accept an out-of-range
version header and silently wraps overflowing counter fields in
parse_sched_stat_cpu_line().  Checking *val > (UINT64_MAX - (ch - '0')) / 10
before multiplying would catch this and return -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081658.1172=
967-1-irogers@google.com?part=3D3
