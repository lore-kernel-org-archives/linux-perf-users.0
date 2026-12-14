Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262682;
	b=cCS9PDxPy3EdATWyGGsRU2dfVdu/GeLgCq11sW5kTUk1nwasLpSan/aGMCyurIfGlDvq
	 cGbeKSvaZvzvSAflGv9ikDiRW3oMZLG3hzofb8jWrqtcSvNqcS6j7+cVmvFxMN/j8/uOv
	 Flx9qozlQGsPx9uZel7Z+cRbYyEJjo84Qqb5JYas7/wOCbbUi3x6qvG7DIRkYM+seYMnF
	 ZnonSY0P0vxbzu0lGj5bD9hRruajLpwnlPIss/SFB3avZKrZK6pHxPCZbJ34rmH1i6iVS
	 Abwi2/oFvAckIcp3ViH+gDxsxircqmsG0O6BvdY4iv36XnFynV7zoIuV0xn+DzmAyLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bBIgZeN8s59fSw9T+kDWH13g4Yn+UiggWCQvu3iPqJU=;
	b=WKGNVwJp9xHXqSn9DaS1sGnIXlOiDubpnAJzwXXhlzC724cEWbej+GCWbqBP09duaLlW
	 U+5wLCCWP4CAIJ0GwMLhZ/LspVTzeJ+fYHVqo9DQwarX3eHBpk3wSD6mCx4aPYrnBHxmK
	 tYsrIrP+jCc3pYmYLWVGwKp8lD6z/U9DZtwvymNs2Pc0CDPEUuCXLSlr5ISWm3XCD/jg1
	 4t0LCjtvndLOljsoYrKP2JprbH/rtgx1OcGItiXX6MViF4pruOT8O3fB9ZNEhnYx+NLfw
	 c1HVBnufiKJ3hmdahQOkx/2Kv7xHNMZ5QChJzHq7hjFDC3LxXWmi+Ht00krZc6eHuaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwIzcpMa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BB2606A329
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwIzcpMa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77DF71F01564;
	Mon, 14 Dec 2026 15:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262681;
	bh=bBIgZeN8s59fSw9T+kDWH13g4Yn+UiggWCQvu3iPqJU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XwIzcpMaILVvmczKb/UfvN5LI8+in5KOxz9scGKNBUU3Ppe6BPj4/vehNh6PvGpj/
	 hR1J5XnXEsk87eihjNThFkgiTV1ndEqLqNBozjNXW0i8TtaySOFdt33C1i6Eh/eC8b
	 qf7s754kZ60cgCl7Sr5/8Tf+qNJwqxMD+JO9SAvPjFhuTptvhML2nRiH61Y3etTc9j
	 bzk+mfSo6VLSCh1nLCvibgpHx1JZWNKDe7TEcVVInHdDYQBoNqV6FiJK4Bd1RJ2paq
	 cvgJD7E4vba78JPYuj+A9zpz/5ioU4QeDQFW2+oAnL4LATyQW8LlNYiTfBH0rVq+Th
	 tRw5Po0ECR+5Q==
Message-ID: <sashiko-outbox-268899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 34/36] perf test cs-etm: Test decoding of kernel
 modules
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-34-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-34-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:38:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf test: kernel_module.sh fails without libopencsd instead
  of skipping
- [Low] perf test: kernel_module.sh perf probe gate causes spurious
  skips
- [Low] perf test: kernel_module.sh [ -r /proc/kcore ] misses
  CAP_SYS_RAWIO/lockdown
--

commit ae39aa3eef554c872310c6706c9b09161e45ba1d
Author: James Clark <james.clark@linaro.org>

perf test cs-etm: Test decoding of kernel modules

This commit adds a shell test that records a kernel CoreSight ETM trace
with --kcore and verifies that etm4_enable and etm4_disable symbols are
decoded.

> diff --git a/tools/perf/tests/shell/coresight/kernel_module.sh b/tools/pe=
rf/tests/shell/coresight/kernel_module.sh
> new file mode 100755
> index 0000000000000..e1de96a06e7ae
> --- /dev/null
> +++ b/tools/perf/tests/shell/coresight/kernel_module.sh
> @@ -0,0 +1,59 @@
> +#!/bin/bash -e
> +# CoreSight kernel module decode (exclusive)
> +
> +# SPDX-License-Identifier: GPL-2.0
> +
> +# If CoreSight is not available, skip the test
> +perf list pmu | grep -q cs_etm || exit 2

[Severity: Medium]
Should this also skip when perf is built without libopencsd?

OpenCSD decoding is opt-in via CORESIGHT=3D1, while cs_etm recording is
built unconditionally on arm64.  Without libopencsd, perf record succeeds
but perf script hits the stub cs_etm__process_auxtrace_info_full() and
exits non-zero under bash -e, failing silently instead of skipping.

Checking "perf check feature -q libopencsd || exit 2" (as in
tools/perf/tests/shell/lib/coresight_exception.sh) would skip cleanly.

[ ... ]

> +if [ ! -r /proc/kcore ]; then
> +	echo "[Skip] /proc/kcore is not available"
> +	exit 2
> +fi

[Severity: Low]
Can [ ! -r /proc/kcore ] pass even when /proc/kcore cannot be opened?

The -r check only tests DAC permissions, which pass for uid 0 without
calling open().  open_kcore() enforces CAP_SYS_RAWIO and LOCKDOWN_KCORE
at open() time, so perf record --kcore will fail instead of skipping in
a container without CAP_SYS_RAWIO or under kernel lockdown.

Opening /proc/kcore directly (matching record__kcore_readable()) would
skip cleanly when open() is denied.

> +
> +if ! perf probe --dry-run --module coresight_etm4x \
> +	--add etm4_enable > /dev/null 2>&1 &&
> +   ! perf probe --dry-run --add etm4_enable > /dev/null 2>&1; then
> +	echo "[Skip] Kernel debug symbols for Coresight aren't available"
> +	exit 2
> +fi

[Severity: Low]
Does gating on perf probe --dry-run --add cause spurious skips when
symbols are already available in /proc/kallsyms?

Even with --dry-run, perf_add_probe_events() calls
apply_perf_probe_events() -> open_trace_file(), which opens
<tracefs>/kprobe_events and fails if CONFIG_KPROBE_EVENTS is disabled or
tracefs is not mounted.

Without -f, get_new_event_name() also fails with -EEXIST if
probe:etm4_enable already exists.

When coresight_etm4x is a module with stripped or absent .ko files,
dso__load() skips dso__load_kernel_sym() for kernel modules, so
perf probe --module cannot fall back to /proc/kallsyms even though
perf record --kcore and perf script can decode those symbols.

Checking /proc/kallsyms or perf kallsyms directly would avoid these
spurious skips.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D34
