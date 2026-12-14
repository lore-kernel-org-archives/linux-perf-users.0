Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262780;
	b=ILGwKEZfBrtd5lMDqPbB+SXizPgKnMGFU+vKU5K0A7//PHC/It2/x86xYL/wDhMPwL9M
	 2ExGHPUbw9CUu6AqDH4fcT58b/wOC9lzACt9/uVm9LHz/xADcvXlXYeK4Bvtt6Yd3Sb9V
	 Tw6t3X8FlOYDT8yRlc6uvXmrMazwycSw3Pr5r2DhurJ4Rd5DKE1x0SwDvkbLryx/RR3Nm
	 Z3e+P/6pQe/arOPozEHuNzxNh7kR+LX8rrcX7dTu2JFB3aLbbVoTaqtdzIbG0dRQEAcT3
	 vBEmaOAVgBwsLVe9xouSZOfi3OJAL/Pu5/ubcf+Nzmg7XnUWDzxGkis1VpH5HfhsQXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jVOofxjyR3Kpmq8XQH47IFxwjugZmMMmpv2elxvfLPw=;
	b=KUQa1x51mTqJTXuMsdElQwjiyvAbI9O091qpzqjWtO8WnaKtRUsHvteHCm5vUdrdZxyf
	 2VmGdsQH5NyA59iqcIhGW7YUbmdghqP0cgKGswiZH/t8RUwYOhl8bluaUGb6gSfDuiiqW
	 nrg9aY41goAIchE0c07nqoZqD/EYWkXsOzy+fwDoavCxf/9u8rgAnhiXVjkOip9yZNxvp
	 1SsrvDa72d2Vr5jLiaTZCqYxiAN56AOdmD5z7KpPODwalSu3QjXnqhhh5Y15XOWPEQ1wZ
	 qZGPhVkp0TLPPgVy+YI8hQDAKgsGGESOk5PXY6RI3EUwynXtvIOzMTbeTrP0olM12nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKXbKX1O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021D4606A32E
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKXbKX1O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D9A1F01568;
	Mon, 14 Dec 2026 15:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262779;
	bh=jVOofxjyR3Kpmq8XQH47IFxwjugZmMMmpv2elxvfLPw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HKXbKX1O28ncQMjyaDlF60UURtCaOmuJvpuyjAi/aKEPgq2LNCXkqgCdiiz+fqI5W
	 mLGu04xKtP+NSvehzxFiFEYbeRlKi91GVHd+lZdVCHwQaHsaPh5GxCXzCwci5P+3Hm
	 zj974CzNRqtO7e+ZCYVKZe8IoOY1/4Mkp/p6Zl8UfO3pYplOu9tmYbEcb8IINfrNiV
	 UWGGudIWgJmSo3b/cC0md40ViPh1CFd9H+Off18cBR4c57nLyExVbNDXS6cca27ovD
	 kvQg4YwoWsCztm9o0aKV6kFf5hx0xL2/ENQ7pMHrrcIXHXSUfDdt+uiUteY02MnzJe
	 JJ8C4N67aSx9A==
Message-ID: <sashiko-outbox-268903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 35/36] perf test cs-etm: Add an HHVM JIT call stack
 test
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-35-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-35-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:39:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf test: hhvm-jit.sh missing libelf and libopencsd feature
  skip checks
--

commit f4c9e44ff1ca814d8cae8072e5af0dca27059c9b
Author: James Clark <james.clark@linaro.org>

perf test cs-etm: Add an HHVM JIT call stack test

This commit adds a CoreSight shell test that records a Hack workload
under HHVM with jitdump enabled, injects the JIT symbols, and checks
that the decoded call stack matches the expected execution order.

> diff --git a/tools/perf/tests/shell/coresight/hhvm-jit.sh b/tools/perf/te=
sts/shell/coresight/hhvm-jit.sh
> new file mode 100755
> index 0000000000000..a16453c8c618e
> --- /dev/null
> +++ b/tools/perf/tests/shell/coresight/hhvm-jit.sh
> @@ -0,0 +1,99 @@
> +#!/bin/bash
> +# CoreSight HHVM JIT call stacks
> +# SPDX-License-Identifier: GPL-2.0
> +
> +set -e
> +set -o pipefail
> +
> +perf list pmu | grep cs_etm > /dev/null || exit 2
> +# Require TRBE so that the trace always has virtual timestamps.
> +if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
> +	echo "No TRBE sinks, skipping"
> +	exit 2
> +fi
> +command -v hhvm > /dev/null || { echo "SKIP: missing hhvm"; exit 2; }

[Severity: Medium]
Should the prerequisite checks also verify that perf was built with
libopencsd and libelf support?

CORESIGHT=3D1 (libopencsd) is opt-in and off in default perf builds, while
perf list pmu still reports cs_etm from sysfs.  On a default build, trace
decoding fails in cs_etm__process_auxtrace_info_full() under set -e
instead of skipping, leaving tmpdir behind.

Similarly, perf built with NO_LIBELF=3D1 omits jitdump support, causing
perf inject --jit to fail instead of skipping.  Adding perf check
feature -q libopencsd and perf check feature -q libelf guards (exiting
with 2) before creating tmpdir would handle both configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D35
