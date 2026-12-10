Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921583;
	b=dFRglKPnJq1R24HTMEgeTFaeUxFcDrMYQTwlOY61FI5swarmz60ngnuD3glVGhONCSrj
	 y6jZi1KTr4/dine8efQ9mRkD3mRAioOe8pxXCDfFpzA64SvLl4B5a36EiDzqzEEgsY34K
	 rjLnwr1wGi88Bw5JtUifUzSxbk/63psZT8+wiS8jXjOUv50TRUBuCQQOq2zkAniEJqKMX
	 3KT+MfC8v+nJ6HR6uyb7iZH+c0Ev/pnco+333fNbZW0d3er/R6hsN58DJJUgK43dAgJW0
	 r4bCBsPiFfwiZ14VnYtKJEZkg8AbcD43u6DCfJsq83kNEbN+SYOWbHTcwvOcFFtom5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IkA6Fy+2A4oxBwG6nq9Yiuu2tyLUtzCd5J8jYLEjAS4=;
	b=xqJB0vhr2Tphn48KPjSLO94XXJ5UuO1b5X4OcX8Zhm5D5YrdSwh2UgLJkjf2tqraUQdP
	 G0VC+K7r4oGszZvVVR/KLm8ACiGytCr6slPAVWXpwqdzAJa4/d3eh6SXHU5j9VQykHXuD
	 hLeczs1aidYfl1jt93+oBbpxrqNIM+S2UIwNU0Cn7loehg8497IZXAmhaXqgn6KAbScqT
	 tCGuUV7ZuQ9r/hK+1VitVAyy7EoW+3PlncvHN+bKeFJ+GLmM1cSIr6TOuo+0nGPE9esjy
	 CIZxPzgRSFJm9cj/FJLAQamVhGSKQhOSTRr7T5n57wlW6wMVRGhGnh9LKldOoddcmqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Yyx/QdzI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76779606A331
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yyx/QdzI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED3341F00A04;
	Thu, 10 Dec 2026 16:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921583;
	bh=IkA6Fy+2A4oxBwG6nq9Yiuu2tyLUtzCd5J8jYLEjAS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yyx/QdzI1B73S1MO5ME1CzF3jCNH98JOTNBlFVpG4kSCpljJqGTOqfARn+mc9IYME
	 U2NMjedF0A1xQeVmPiCJsPrsvcibtUPLM2fKG14G5n8/S6tYin2pjMPKd4XzWHQDw5
	 HTohLrDyMiaaDwVHw1EeT310+aU6FXb5P2F9wIJjrL8erxEsM11g3zX0Fk7YGqm/z4
	 OAdKuC2VOTD9lFSG4L3ljZPpWqC5PXrAs/gZZlOCgyC7xEzp3nLKQo7nRAAz28wc6x
	 wJ/7/nF0BilmVo1fKrscy5J0jwADO3v1E5yplHrX2PfiMV7QFh0ZSQCz0fJbgZq9AB
	 0+7xh8cuV05Bg==
Message-ID: <sashiko-outbox-261670@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 35/35] perf test cs-etm: Test decoding with a CPU
 filter
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-35-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-35-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:53:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf test: cpu_filter.sh missing root/perf_event_paranoid
  skip check
- [Low] perf test: cpu_filter.sh hardcodes CPUs 0 and 1 without topology
  check
- [Low] perf test: cpu_filter.sh missing libopencsd feature skip check
--

commit 72eb9acf871f1d6ba0834619e6221e16786c3cef
Author: James Clark <james.clark@linaro.org>

perf test cs-etm: Test decoding with a CPU filter

This commit adds a CoreSight shell test that records trace on CPU 0 and
checks that perf script with -C filters decoded samples to the requested
CPU.

> diff --git a/tools/perf/tests/shell/coresight/cpu_filter.sh b/tools/perf/=
tests/shell/coresight/cpu_filter.sh
> new file mode 100755
> index 0000000000000..5477e9b88f8b1
> --- /dev/null
> +++ b/tools/perf/tests/shell/coresight/cpu_filter.sh
> @@ -0,0 +1,42 @@
> +#!/bin/bash -e
> +# CoreSight CPU filter (exclusive)
> +
> +# SPDX-License-Identifier: GPL-2.0
> +
> +# If CoreSight is not available, skip the test
> +perf list pmu | grep -q cs_etm || exit 2

[Severity: Low]
Should this also check that perf was built with libopencsd support before
running the decode step?

libopencsd is opt-in via CORESIGHT=3D1, while perf list pmu and perf record
still succeed on CoreSight hardware without it.  In that default build,
perf script hits the stub cs_etm__process_auxtrace_info_full() and fails
under set -e instead of skipping with exit 2.  Checking perf check feature
-q libopencsd || exit 2, as in coresight_exception.sh, would skip cleanly.

[ ... ]

> +echo "Recording..."
> +taskset --cpu-list 0 perf record -o "$tmpdir/data" -C 0 -e cs_etm//u -- \
> +	true > /dev/null 2>&1

[Severity: Medium]
Does this need a privilege check to skip with exit 2 when run without root
or CAP_PERFMON?

Passing -C 0 opens a CPU-wide event (pid =3D -1), which perf_allow_cpu()
rejects with -EACCES under the default kernel.perf_event_paranoid =3D 2.
Because set -e is enabled, an unprivileged perf test run fails here
instead of skipping as sibling tests like context_switch_thread.sh do.

> +
> +# Only CPU 0 has trace, so -C 1 filters out every buffer
> +echo "Decoding CPU 1..."
> +perf script -i "$tmpdir/data" -C 1 -F cpu > "$tmpdir/cpu1"

[Severity: Low]
Can this fail instead of skipping on systems with only one CPU or where
CPU 0 is unavailable?

On a single-CPU system, perf_session__cpu_bitmap() rejects -C 1 because
nr_cpus_avail is 1, causing perf script to abort under set -e rather than
exiting 2.  Likewise, recording fails if CPU 0 is offline, excluded by
cpuset, or has no ETM device, unless the test selects available CPUs or
skips.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D35
