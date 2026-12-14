Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262987;
	b=J78rXEfUK8O9rY3m0up+v5qT8fNqy6OdOFcpnuLlJywPNUWZbvA9ay8vfxNGpKAEsf3e
	 yfIQBoJvSb4pH2Pn9mUi7U3wIMyMp7Jk8vuj7ANprvIIe3TsMIT7lT889ZaNsCUCqT0xV
	 cGnqh1jLFmE+gsulPaBneFR7AFwjHZWD041gpyEHKLRbGV3lqcyA9I7rrlis63o0NepRR
	 t5nVMrpi0lkB36KPjPIb6PuqryYJjZsHs4HDQZKFAZqPaSPYRhiVsiTJxk2D8pNxDhGLH
	 twI4J2Xs2C55wKrKpP8UYp8aP3xgzyAASniMndii8csxR1UAqC/+7zOgXQ7ul627T+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jKJYdGz8Pgllkvp5q2pw9SKduxR378hLXvuFCQksATc=;
	b=jBXqfYnlL+MXKtU9ZNUH8XPr8tPT7haJzW1bRFy7B3ZcclRSLZUrrMi5WAWEKvxDKzY9
	 N6gfkNrBW5MN9FQFt15TYlpR2cK/ycNDj/MDXhduVJ0lMHYN2PhOvfgoaGAZQWAtKcWGY
	 +dhsYqdzc3XSkqusJ/jWL24ibn0tnZVog3cLBGBIb1omTooG2kd0mhMmXVZTAPahhqmhe
	 lNogsrllA7GpihcUbmMBRrDlcnM69A21/E1DRkCjGeWpviqRZ9Wy5V6qW1SsFNgdBr/Y2
	 IyuIZXZW/R97YpYWFZrZdKtGYBjkB+8o8T23nbbsSHVwmeAl98fp4oBscIkfotYW1dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qprd9AQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E765F606A32C
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qprd9AQW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650B91F00936;
	Mon, 14 Dec 2026 15:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262986;
	bh=jKJYdGz8Pgllkvp5q2pw9SKduxR378hLXvuFCQksATc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qprd9AQWISZ/IE2czNcRBZhXNd2KYvIHxN/rTW/C943L1Ufhg3+frDvY6dtWDi2bi
	 AjA1xBCVtmMEBG7j3NmLoAGc1c4C9T8UniEuB0XilIl/gABbC+TLOWsFCCmMYkHt4O
	 32aE3qZwsKlIytC2WP2KQbA8QNxJSnZBOxrMjEfI35tMsUgjFfkH8PTJQM1vTO4XCA
	 dKjhfE86qlKW0XQPiCYKYa5Dmxv4hOVP/43/cDPK6C6HyDd++1PQUeN/uc8e5wN1X0
	 IaDkLduH1B/SFqVbDScGl3H2AMsiDc1sFB1G6qMBB5m7ovug5UfLW8M9weNtTRpNGV
	 OlyKcYL5PK2uQ==
Message-ID: <sashiko-outbox-268907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 32/36] perf test cs-etm: Add a Java JIT source-line
 test
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-32-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-32-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:43:05 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf test cs-etm: missing libopencsd feature check in
  java-jit.sh
- [Low] perf test cs-etm: missing JDK 11+ version check in java-jit.sh
- [Low] perf test cs-etm: incomplete TRBE and ts_source checks in
  java-jit.sh
- [Low] perf test: unsynchronized JVMTI callback race in PerfJit.phase()
- [Low] perf test: java-jit.sh manually exports
  JITDUMP_USE_ARCH_TIMESTAMP
--

commit d837adcc0b150f473eec37473d06f4a352aeb543
Author: James Clark <james.clark@linaro.org>

perf test cs-etm: Add a Java JIT source-line test

This commit adds a CoreSight shell test and Java workload that record a
JIT-compiled workload with the JVMTI agent, alternate fresh class loaders
to encourage code-cache address reuse, and verify the decoded source lines.

> diff --git a/tools/perf/tests/shell/coresight/java-jit.sh b/tools/perf/te=
sts/shell/coresight/java-jit.sh
> new file mode 100755
> index 0000000000000..dde0986af077c
> --- /dev/null
> +++ b/tools/perf/tests/shell/coresight/java-jit.sh

[ ... ]

> +# perf inject needs libdw to add source lines to the JIT ELF files.
> +perf check feature -q dwarf || exit 2
> +perf list pmu | grep cs_etm > /dev/null || exit 2

[Severity: Medium]
Should this also check perf check feature -q libopencsd || exit 2?

On arm64 builds without CORESIGHT=3D1, cs-etm recording is still built in,
so perf list pmu reports cs_etm and perf record succeeds.  perf inject or
perf script then hits the cs_etm__process_auxtrace_info_full() stub and
fails with exit 1 instead of skipping, unlike coresight_exception.sh.

> +
> +# Require TRBE so that the trace always has virtual timestamps.
> +if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
> +	echo "No TRBE sinks, skipping"
> +	exit 2
> +fi

[Severity: Low]
Does checking for any trbe* device guarantee virtual timestamps and TRBE
support on every online CPU?

On TRBE kernels older than 5.19 without the ts_source sysfs file,
cs_etm_save_ete_header() records CS_ETE_TS_SOURCE as -1, causing
cs_etm__has_virtual_ts() to return false and breaking JIT address-reuse
correlation during decode instead of skipping.

Also, on heterogeneous or errata-affected systems where
arm_trbe_probe_cpu() disables TRBE on a subset of CPUs, per-CPU perf
record opens events on every online CPU and can fail AUX setup in
etm_setup_aux() or fall back to a shared sink.

> +command -v java > /dev/null || exit 2
> +command -v javac > /dev/null || exit 2

[Severity: Low]
Should this also verify that javac and java support Java 11 or newer?

The script invokes javac -g --release 11 and PerfJit.java uses Java 9+
InputStream methods, while tools/perf/Makefile.config still supports
building libperf-jvmti.so with OpenJDK 8.  On a pre-JDK 11 host, javac
fails under set -e after trap_cleanup is armed, exiting 1 instead of 2.

[ ... ]

> +export JITDUMPDIR=3D"$tmpdir" JITDUMP_USE_ARCH_TIMESTAMP=3D1

[Severity: Low]
Does manually exporting JITDUMP_USE_ARCH_TIMESTAMP=3D1 mask regressions in
perf record's automatic setup?

cs_etm_record_init() already sets JITDUMP_USE_ARCH_TIMESTAMP=3D1 on
__aarch64__ before cmd_record() spawns the workload, so exporting it here
leaves that automatic propagation untested.

On 32-bit ARM compat userspace running on an arm64 TRBE kernel, forcing it
in the environment also bypasses the __aarch64__ guard in
cs_etm_record_init(), causing get_arch_timestamp() in jvmti_agent.c to
return 0 for every jitdump record.

> diff --git a/tools/perf/tests/shell/coresight/lib/PerfJit.java b/tools/pe=
rf/tests/shell/coresight/lib/PerfJit.java
> new file mode 100644
> index 0000000000000..30b22e952bd4c
> --- /dev/null
> +++ b/tools/perf/tests/shell/coresight/lib/PerfJit.java

[ ... ]

> +        for (int i =3D 0; i < 20000; i++)
> +            work.run();
> +        command("enable");
> +        for (int i =3D 0; i < repeats; i++)
> +            work.run();
> +        command("disable");

[Severity: Low]
Can PerfJit.phase() race with HotSpot's asynchronous JVMTI
CompiledMethodLoad callback?

In HotSpot, -Xbatch only blocks the calling thread until C2 installs the
nmethod; CompiledMethodLoad is still dispatched asynchronously on a
separate JVM thread, and jvmti_write_code() captures perf_get_timestamp()
when that callback runs rather than at compile time:

Main thread                       HotSpot JVMTI thread
work.run() warmup (C2 compiles)
  enqueue CompiledMethodLoad
command("enable")
work.run()  (TRBE trace at T1)
command("disable")
                                  compiled_method_load_cb()
                                    jvmti_write_code()  <-- T2 > T1

jit_repipe_code_load() copies that timestamp into the synthesized
PERF_RECORD_MMAP2 event, and cs_etm__process_event() decodes trace up to
sample->time before installing the new JIT map.

If scheduling delays the JVMTI thread (likely when java-jit.sh runs
without an exclusive tag alongside other tests), the MMAP2 lands after the
trace and diff -u fails on unresolved PCs or stale DWARF lines.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D32
