Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921813;
	b=fXiSRz/S5byRtwxngbEySQsyxuSCZFnAj+AYsVEzsZmiBhhzTRiwDrXBS7w9hrBMFhx9
	 kQgwi+2PGwgYSwHam2/eKLjyVMXKkV4LBDCB4aR7hLEH7pNxj66VzE1tILbbKiXJtOxsl
	 u4QY5BswdEIpFmRaNqcGy0gscrjUuhrcmp/HsQXSUnXUbfhGmzqJyNsoez1AtA7TgPeHs
	 ZbJ5maxh11yFDnfFAdtWgf4RjcWavue1hmwPm5GsIZBwLo8NZuraaWJCX1/EMC9nXgmvc
	 mtAh6FSQVTBC8AT6IbN+qKYIx8qOW5ol6BJoytR5iaQvdB4Fjyb3EGk3BTOcQFj9VQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GqNk7wVGQyNEc3qqTzF86Wt9HtyIC6Fy5M9ac2pji1E=;
	b=vGI5FuB/Li9HZAuIGq8e4/t0S8fiQZvatM/wSrjcUpdtLrvXe+vvmlHGErab4/Avy9HG
	 kTaOUJTbme7JcmdlwIkNyuUr2zkiPhyr75n+4VBaMa2xvl5yEUn26x8eDGyjyhyBO/bZr
	 wAEAvRbZn9BMVpVtEploUXEWzXe7gIDGUEFAPW85ql2DMRZkdV9vpgBF9rQiYU3p3y6M1
	 nzYKb7w+19RnHF7dluC3JY2DteZBk//c9zjQzAfp8LSuydPiIOshe3ndBEwyQ6eU3RLew
	 WYqTiuhoDOoCd/iHcuvvvTS/B3lT1sgeG6bcGtEepKWpD6AMFDlti/BofnwehKNfgPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mt6uhT2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6962606A325
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mt6uhT2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C9891F0092B;
	Thu, 10 Dec 2026 16:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921813;
	bh=GqNk7wVGQyNEc3qqTzF86Wt9HtyIC6Fy5M9ac2pji1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mt6uhT2W4TgQBoMOdZ7WulhE3URlY1xijnNF/5WSZVwJJYog/O/sJoY3dgs30DXUB
	 joK6ObGSwmkNKTcO3fCKrXj0CD3eEHWL9NK0kh9kaTEjB7aMFncNjrWL2rBPbRmLxm
	 ogTocFsuQ0guRcA1h/OsGhS2Znm2YLbGYRfb7TjUhcy1lhwuYwWYUuBkPpWQoH7Owg
	 VoRb4sbfaJ6IV7bwaFeMlCFQy/kIJIWgyDOKv4lQh/WlLTkjBEaScTYAtzWx7vIeBX
	 YWWlLqM1Fd8O0HlLg4tjgExz72MJmIOdfaRDcSBhM2WyWiNJNU74pwbGldCX+AjZ0u
	 Vj9r3llqZftTw==
Message-ID: <sashiko-outbox-261684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 30/35] perf test cs-etm: Remove exclusive tag from
 per-thread-multi test
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-30-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-30-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:56:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf test: unsynchronized perf record startup race in
  per-thread-multi.sh
- [Low] perf test: per-thread-multi.sh trbe* check allows shared-sink
  fallback
--

commit 446f363ca6e3216b0af3225fae6729cbc5ab69bb
Author: James Clark <james.clark@linaro.org>

perf test cs-etm: Remove exclusive tag from per-thread-multi test

This commit removes the (exclusive) marker from the per-thread-multi
CoreSight shell test so it runs in parallel with other non-exclusive
perf tests.

> diff --git a/tools/perf/tests/shell/coresight/per-thread-multi.sh b/tools=
/perf/tests/shell/coresight/per-thread-multi.sh
> index bace76cb6a510..e4e3a8d01a5e2 100755
> --- a/tools/perf/tests/shell/coresight/per-thread-multi.sh
> +++ b/tools/perf/tests/shell/coresight/per-thread-multi.sh
> @@ -1,5 +1,5 @@
>  #!/bin/bash -e
> -# CoreSight per-thread multiple threads (exclusive)
> +# CoreSight per-thread multiple threads
> =20
>  # SPDX-License-Identifier: GPL-2.0
> =20

[Severity: Low]
Can running per-thread-multi.sh in parallel make its perf record startup
racy?

Removing (exclusive) moves this test from sequential pass 2 into parallel
pass 1 in perf test, where all non-exclusive tests start at once.  With
CAP_IPC_LOCK or perf_event_paranoid <=3D -1, mlock_budget serialization is
disabled and perf record startup competes with the rest of the suite:

tools/perf/tests/shell/coresight/per-thread-multi.sh:
  perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -Se -m,128K --pid=
 $parent > /dev/null 2>&1 &
  perf=3D$!

  sleep 1

  kill $parent

If perf record takes longer than a second to attach under load, kill
$parent can terminate the target before both worker threads are traced,
making wait $perf fail under bash -e or triggering "Error: threadN
missing".

Running sleep 1 synchronously as the workload passed to perf record (as
test_per_thread() in tools/perf/tests/shell/record.sh does) avoids the
race because __cmd_record() calls evlist__enable() before starting the
workload.

[Severity: Low]
Does the trbe* check in per-thread-multi.sh actually guarantee that no
shared sink is used?

The script skips only when ls /sys/bus/coresight/devices/trbe* finds no
entries at all.  On a heterogeneous system where arm_trbe_probe_cpu()
disables TRBE on CPU 0 (for instance due to ARM64_WORKAROUND_1902691)
while other CPUs still register trbe*, the check still passes.

When perf record runs with --per-thread, etm_setup_aux() walks
cpu_present_mask starting at CPU 0.  coresight_find_default_sink() then
falls back to a shared ETR/ETF sink, and etm_setup_aux() latches that
shared sink for the session and drops all TRBE CPUs.

Without (exclusive), concurrent non-exclusive CoreSight tests on that
sink fail with -EBUSY in tmc_enable_etr_sink_perf().  Multiple
--per-thread events on a shared ETR can also hit
WARN_ON(drvdata->perf_buf !=3D etr_buf) in tmc_update_etr_buffer().

Checking that every ETM CPU under /sys/bus/event_source/devices/cs_etm/
has a matching /sys/bus/coresight/devices/trbe<cpu> device would avoid
shared-sink fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D30
