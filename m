Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262555;
	b=WopKwzxN1EL4HKtUgMCz9BB4Ub7G7rSJT/VR4+Dv4naVWgjfvkptTzi/vL7HnM+Y0wrT
	 Updocuzcm6u/szf0bFhNPcTJqpBgZuaDQv+z5sjLHWEZC9Jo9NhauHr0soxRH63MZGrlU
	 ij3x4nInPCCN2AFJOIR1ONnQNJZ+P0xAj5/RauW62XwNEEeydHSR/6NcD4IYcVne96ZIk
	 N+BE9jt5nRyGJHN8FGsR3048Yp06AtXe5YKNFGsY1jZ53bLLyhsa3rCkre9qJ82W2+zi2
	 bA3psjpiHhPXNTQIKm9d7cxdmmaAVAToVXzPjD3/535LGWuN8FlROr7x9c30W1w9Chw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262555;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A2Uc7d7ljcmddnRk98AhpNuO4dobxk6wdYbP9oz9FgA=;
	b=rLbr/v4ebjDmf1TTKuYyVfUbB1VXkANOA/fELFOk6Gi99r5xdsKIBWQmDmOk0sJsTkta
	 q7czrQiC9sI8AbuLg7Cuoapb2IpFn+zu+OmNjj6veAT8Rc9FripRLRk1iJ6Arlkk+jQ5C
	 bb9jYiTUPQsUk3QAMPJX+xlgawGnfZZF4O4uNMZT4l1ZpzA4bEKiiJF0LfyiyXGL8Ke8O
	 /biUb9Bjjl4d0TJJXgl/IaH1JdpaEDSS1507udYx7o80KvUOAHumRK5yTpK6VXX8CowcC
	 nKlevgIxzjWHFrZ1jSTurUwcmyp5l/F0k/falYiqJToIUR3rRAQkl6l5rdFnUpJUH2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf9ZGYXt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99AE606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf9ZGYXt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 669DE1F01566;
	Mon, 14 Dec 2026 15:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262554;
	bh=A2Uc7d7ljcmddnRk98AhpNuO4dobxk6wdYbP9oz9FgA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pf9ZGYXtfIOzKHSOT5AB573TCy74ccA2fplNPf7eQCbO7ovh8W+avyqRhsOQhQiVN
	 8B4DmGnFNsLeZD11wv085/SJhYGpiYnBCWJj70bN7ZONON9HRUw1S55uRk6+vZQbx+
	 HK0R/srv6nLKeskStIE47W/T79rj3SRdhVpWeWgC0feJzOXbH4bEGO5QEnHWfKiNvE
	 cYcs6Or4mVQfBBpwKXaPVilcKfKayB07cXtbuzGgqm/pvOCHvY1+gsBAmnh0VkXzrn
	 4xWbgv2SzACJcA+6qoLa+ddOOAzQnrMrNv+5+xFsC463Lv/P1kIgs1EDO2A0hOENvU
	 0kJslgqvILclw==
Message-ID: <sashiko-outbox-268892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 36/36] perf test cs-etm: Test decoding with a CPU
 filter
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-36-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-36-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:35:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf test: cpu_filter.sh hardcodes CPUs 0 and 1 without topology
  check
- [Low] perf test: cpu_filter.sh missing libopencsd feature skip check
--

commit 885a27d045ab13e413208695ea61e6b90bf183b3
Author: James Clark <james.clark@linaro.org>

perf test cs-etm: Test decoding with a CPU filter

This commit adds a CoreSight shell test that records cs_etm trace on CPU 0
and verifies that perf script with -C 1 produces no samples while -C 0
produces samples only on CPU 0.

> diff --git a/tools/perf/tests/shell/coresight/cpu_filter.sh b/tools/perf/=
tests/shell/coresight/cpu_filter.sh
> new file mode 100755
> index 0000000000000..2758b917acb5f
> --- /dev/null
> +++ b/tools/perf/tests/shell/coresight/cpu_filter.sh
> @@ -0,0 +1,48 @@
> +#!/bin/bash -e
> +# CoreSight CPU filter (exclusive)
> +
> +# SPDX-License-Identifier: GPL-2.0
> +
> +# If CoreSight is not available, skip the test
> +perf list pmu | grep -q cs_etm || exit 2

[Severity: Low]
Should this also check that perf was built with libopencsd support?

In a default perf build without CORESIGHT=3D1, perf list pmu and perf record
succeed on CoreSight hardware, but perf script fails in the
cs_etm__process_auxtrace_info_full() stub and aborts the test under bash -e
instead of skipping.

Adding "perf check feature -q libopencsd || exit 2" (as in
tools/perf/tests/shell/lib/coresight_exception.sh) would skip when OpenCSD
decoding is unavailable.

[ ... ]

> +echo "Recording..."
> +taskset --cpu-list 0 perf record -o "$tmpdir/data" -C 0 -e cs_etm//u -- \
> +	true > /dev/null 2>&1
> +
> +# Only CPU 0 has trace, so -C 1 filters out every buffer
> +echo "Decoding CPU 1..."
> +perf script -i "$tmpdir/data" -C 1 -F cpu > "$tmpdir/cpu1"

[Severity: Low]
Can hardcoding CPUs 0 and 1 cause false failures on single-CPU or sparse
topologies?

On a single-CPU system, perf_session__cpu_bitmap() rejects -C 1 because
nr_cpus_avail is 1, so perf script fails and aborts the test under bash -e
instead of skipping with exit 2.  Pinning and recording on CPU 0 also fails
if CPU 0 is offline, excluded from the current cpuset, or has no ETM.

Enumerating available CoreSight CPUs (for example via
/sys/bus/event_source/devices/cs_etm/cpu*, as in test_arm_coresight.sh) and
skipping if fewer than two are available would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D36
