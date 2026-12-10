Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922043;
	b=Eh8DPRMfwrNXXjKUSVrm0WzoKDKe8JM/JP2h+XeA9DLEw2GPDx95sgn4BqYEBelM1B3D
	 wbjTXsMEusW2ipVPqZ6xViCElHmQV+G01mHBgvx5KCtIoFUHj3xUJGfpS/J9PnOPOCMDa
	 vEkAP6weGCMWi+ac7yobAjdlb0pJtUsRoZ3wUiXmv4fpjP9RHPGQGh3cfZuTsaMHfX+i4
	 CC02KOdGizzDUrGoRIEVyCBxjO16t9lMTtcd1x0Uz6Khx8wJPNkwhx/n5Yw1fGI96uY6A
	 AcBlqA7Ia92WkgVGMTyalx5RLxnB3qGRazdem7Ep+hPAIz6sGXWben3RlS/YoKI2ghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=doSriSY+TuytQ9QC5ehGEYwisAyLYkZIm5Q9QFV99fc=;
	b=Jb5ToT84EnVtCvukZfy3F5ebOKIyXipWYYdsxw2n5E/mJkidBm+zQQAC99rDUpI5cwd3
	 LeY8xFrjDaIVPprXsPdqs3++RfUpaVchxgxKYxXkSAKG2r/mB5lro4B2jntnSeDh/PShf
	 vNiJSZXIYmjCk/XbAjaaV2lNDA/BMB2YgpwxUD+xi4FawF/7kvzxKs2Tu8PZPBGIPYvzp
	 w0BpyIVd0pl2hKfkB0GepbLrGxvt5Hi0zNHrnE+Bh1FXgbjW6Egi0Dd70/clRKdyt+s6H
	 w/KBJVOuEOye52M7FPT+gLL0/AmKVw+oVlUobNq9ZlSBX5eB3PDNDPphbyCjOz35OmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNCaog4n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820F4606A681
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNCaog4n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39051F0092B;
	Thu, 10 Dec 2026 17:00:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922043;
	bh=doSriSY+TuytQ9QC5ehGEYwisAyLYkZIm5Q9QFV99fc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jNCaog4nH1HLbDq245Wf3xvXeSz5yW1cS+9MgamIKUsrvYx6O2CHATD4crGG6rQOx
	 jnm1j7Y8ZiqT22yfyOKyaBvQgUgijs3+KRdh60klmPIihSrxWkIpD7s+9RMgSbSeoc
	 H4yDARlAatJ66J1KIJVIskyY6hXhe8XcCMvaEA7yDhFAgIpqZSqHj4xGJWwOe0ydbA
	 I7vWLFTmVNM43DBek6hNsuanmKVwDhlC1C4mlaIaVXGGYDypg0vUmu1u784SmSK/lf
	 dtYB7DTnOrUEgYxJU5HGDdA+g2j3ktJ7QUUEY1enDyGiMI+i0TZLdeyRq2niZHF42v
	 UTVU93i1G30LQ==
Message-ID: <sashiko-outbox-261695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 33/35] perf test cs-etm: Test decoding of kernel
 modules
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-33-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-33-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 17:00:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf test: kernel_module.sh fails without libopencsd instead
  of skipping
- [Low] perf test: kernel_module.sh [ -r /proc/kcore ] misses
  CAP_SYS_RAWIO/lockdown
- [Low] perf test: kernel_module.sh perf probe gate causes spurious test
  skips
--

commit e708752a20df68b2463dc65226cc4d9671f6120e
Author: James Clark <james.clark@linaro.org>

perf test cs-etm: Test decoding of kernel modules

This commit adds a CoreSight shell test that records kernel ETM trace with
--kcore and verifies that perf script decodes branches in etm4_enable and
etm4_disable.

> diff --git a/tools/perf/tests/shell/coresight/kernel_module.sh b/tools/pe=
rf/tests/shell/coresight/kernel_module.sh
> new file mode 100755
> index 0000000000000..eb767bb13be01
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
Should this also check that perf was built with libopencsd support?

On arm and arm64, cs_etm recording is built unconditionally, so perf list
pmu and perf record --kcore succeed even without CORESIGHT=3D1.  perf script
then returns -1 from cs_etm__process_auxtrace_info_full(), and bash -e
turns that into a silent test failure (exit 1) instead of a skip (exit 2).

Adding "perf check feature -q libopencsd || exit 2" would skip cleanly on
default builds.

> +
> +if [ "$(id -u)" !=3D 0 ]; then
> +	# Requires root for kernel trace and symbols
> +	echo "[Skip] No root permission"
> +	exit 2
> +fi
> +
> +if [ ! -r /proc/kcore ]; then
> +	echo "[Skip] /proc/kcore is not available"
> +	exit 2
> +fi

[Severity: Low]
Can [ ! -r /proc/kcore ] miss CAP_SYS_RAWIO or kernel lockdown
restrictions?

For uid 0, [ -r /proc/kcore ] only checks DAC permissions and never invokes
open_kcore().  When CAP_SYS_RAWIO is dropped or LOCKDOWN_KCORE is active,
perf record --kcore fails to open /proc/kcore and exits 1 instead of
skipping with exit 2.

Checking that /proc/kcore can actually be opened for reading would match
record__kcore_readable() and skip cleanly.

> +
> +if ! perf probe --dry-run --module coresight_etm4x \
> +	--add etm4_enable_trace_unit > /dev/null 2>&1 &&
> +   ! perf probe --dry-run --add etm4_enable_trace_unit > /dev/null 2>&1;=
 then
> +	echo "[Skip] Kernel debug symbols for Coresight aren't available"
> +	exit 2
> +fi

[Severity: Low]
Will gating on perf probe --dry-run --add cause spurious skips on systems
where kcore decoding would work?

perf record --kcore and perf script resolve module symbols from
/proc/kallsyms, but perf probe --module coresight_etm4x cannot fall back to
kallsyms in dso__load(), so the test skips whenever the .ko file is
stripped or absent.

Even with --dry-run, perf probe --add opens <tracefs>/kprobe_events in
open_trace_file() and fails without -f if the probe already exists,
skipping when CONFIG_KPROBE_EVENTS is disabled or tracefs is unmounted.

In addition, etm4_enable_trace_unit is a static helper that the compiler
may inline or clone, whereas etm4_enable and etm4_disable are referenced in
etm4_source_ops and are the symbols actually checked below.

Checking /proc/kallsyms directly for etm4_enable and etm4_disable would
avoid all three issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D33
