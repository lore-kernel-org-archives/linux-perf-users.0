Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262514;
	b=05yPCZsRGF1Dg9wy7G3hCWMUoITma5YLsn2GXJ6aAV1wyl45cFA+LevL6e6Dsv2L5bhK
	 K2T7PBtOU6R9SvOZwac/fikOock+bxj77xYc/GXKAx/dVSgNrEcXbxBF11NT+6ehiPRLm
	 eMk+OqhP66crUV/45HCaYR94is5WuUa3zn9EjErM7xlCWrF4z6gWPkOQJJ19Cm9O8laYf
	 5IdYhgj0G2+WpTSMmqEOaCjR1pri9tl3KsEGC2Jb+hI3plBYnQdSNWcZucKbtOjHmIyIl
	 ndDIauDmd6ZgjOuIWy/hu6/YYIsrBmhImaJcoihYGTujSoQrJBkdZDgK5nQgrIFijJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262514;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zX7MnM4Qp57ceRzQpxdfY9Bwxd1j41cUBS99bO98+/s=;
	b=rTSxQtI48rCMKhPAKc4ihCN+xNqa1QB2lP9xjCIX3dtiecgce9iHkDE9waDirM/kUaJD
	 OIyAH96HTj22lGAwyq3KKgt2xifNUYtyYN8YNwcU/XbXqGkVGchA0Q7nmmU8dHYAZadHv
	 i9LY4byVEK6U4dZq2u+DtY+pWP07ApUJ5x+7pvfvwjWHcApCzwgEJ6Br5YDI9QGxhhrgI
	 1t2znTz++0kpdzAD3mxcfoTO1TMd4I1vDMX/jJkWa0F6L1Wo2TY48JbuOrubxmovjQE9G
	 Em1BaRDVzrAb/sHxSwe3DvgS9MRE55MHuO6XTN6KX2c+eZSiXY9ZDZN/zZ/kWd1NHug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WMJH/dFW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4981F606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMJH/dFW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57161F01564;
	Mon, 14 Dec 2026 15:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262513;
	bh=zX7MnM4Qp57ceRzQpxdfY9Bwxd1j41cUBS99bO98+/s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WMJH/dFWUJafIF90T4mbXWogDEkk8Y6xURtyPWR9M1Rx/954D30sfnMbaTfJVpr0r
	 KKpkuKeCQL0uQsN65tGav13DhRJy030l6t1BDdC8iLcPmRBmDAkZLB7h/o4vwboZ4s
	 sKaO57jSX9EZQxpUqp7xdpHHRSpkGwOj5cQcKAjFydDAlc/0kPIh/hA/KgHV1QERt0
	 D2BWm0vYx6G3HGoI3wMzOQsKcNaO871uGBbRKyAvRxvLqWotjX5F4ORai47tPZrvpe
	 TvCh1SqEUf+cLCCkd8Nl1FyUghys6/H+wLa1n+UY6cRFHX9FNN6Zn9B1MyC/aoGz6v
	 kKBOfbs8jb49g==
Message-ID: <sashiko-outbox-268889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 31/36] perf test cs-etm: Remove exclusive tag from
 per-thread-multi test
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-31-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-31-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:35:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf test: per-thread-multi.sh trbe* check allows shared-sink
  fallback
--

commit 45f811219ea824fb1631ecc2401d528bb7027f77
Author: James Clark <james.clark@linaro.org>

perf test cs-etm: Remove exclusive tag from per-thread-multi test

This commit removes the exclusive tag from the CoreSight per-thread-multi
shell test so it can run concurrently with other tests, and runs sleep 1 as
the perf record workload instead of sleeping outside perf.

> diff --git a/tools/perf/tests/shell/coresight/per-thread-multi.sh b/tools=
/perf/tests/shell/coresight/per-thread-multi.sh
> index bace76cb6a510..0040c59fa0a62 100755
> --- a/tools/perf/tests/shell/coresight/per-thread-multi.sh
> +++ b/tools/perf/tests/shell/coresight/per-thread-multi.sh
> @@ -1,5 +1,5 @@
>  #!/bin/bash -e
> -# CoreSight per-thread multiple threads (exclusive)
> +# CoreSight per-thread multiple threads
> =20
>  # SPDX-License-Identifier: GPL-2.0

[Severity: Low]
Can removing the exclusive tag expose shared-sink contention when only some
CPUs have TRBE?

The test only checks ls /sys/bus/coresight/devices/trbe*, which passes if
any single CPU has TRBE.  If CPU 0 lacks TRBE (for example, disabled in
arm_trbe_probe_cpu() due to an erratum), etm_setup_aux() falls back to a
shared TMC ETR/ETF in coresight_find_default_sink() and latches it.

Running concurrently with other non-exclusive CoreSight tests can then fail
with -EBUSY in tmc_enable_etr_sink_perf(), and multiple --per-thread events
within this test can collide on the shared ETR in tmc_update_etr_buffer()
and hit WARN_ON(drvdata->perf_buf !=3D etr_buf) or drop trace.

Checking that every ETM CPU has a corresponding trbe<cpu> device would avoid
falling back to a shared sink.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D31
