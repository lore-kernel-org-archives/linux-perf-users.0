Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921520;
	b=2wF4RrL5VeX6Kvf2Il1aDTGqwvEkWxyB/HGnJmLS2OzStR8P+GrwAOKOxik3hrc/uVs2
	 0SJ1fxv9oV4Y2ej0iiWak+whndI6zEpkztFW6bWerDGcETSs8yospU1zR2xnfvZiHq9W3
	 sog4NGMnAwXGheGwmBqVTYTHeYImnbecajAOO35yrpdQCOyG7H3vwsfXW7Zl3u43r6FKj
	 GUXdZdyfg8/Ij+Ae8Zgyk/D6PERYVxTpAL/9Aaz/00f0vuYw9XW5O7TbD5mlYGH86kv6j
	 kz0dNOytujE0VLP6uS1E2jL8gTpYFpYtD0O8swGsAvh/WHnjTHMTitbPILLbouGo6Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l24M7OjwUKgHZmt2enDVHKpYNIIrkkRPfgYSL6WRGoI=;
	b=kIGK1IMbV75JmcyKid8jB7USL65s9hvy3sBvmx6xbibfRxdqUn1ivEnOyjbQuDlWCOgt
	 6pZpe/5G2FaknKrjvs3lWYgICQCpLkr7XWi2IP+EUw01fIoEBY+ceob1SB1x/1CyOqu+P
	 SCxP3m1K2qB2ij9FGPMRPQkcAmnSU+kH+PeDDs1zu6U7XtIAa8tY4YWLBOSnvHWjQyJMG
	 K243pDcw2XNj3lX8Fxp387Uc8N4AIXJIjpThFdK6MJT4JUxeAh7X8bQeF7qghZ2kXb8oZ
	 IUZ+xpQXQHfn/e+Bzpaa6ukuTqb8fvz9gU52Cmx11xn/rNLq3/EfOfduVN7L3A9Z8DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxO6EA85;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CF2606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CxO6EA85
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FB8D1F0092B;
	Thu, 10 Dec 2026 16:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921520;
	bh=l24M7OjwUKgHZmt2enDVHKpYNIIrkkRPfgYSL6WRGoI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CxO6EA85V5BP5o1woqpiMCdebzuC5lloHKGAxMktP/L0jr79Ha6lIwfe7Vue4JVgd
	 Q62dQzWwgRV0hbnlymTFfdhn5Oz8OHzUnbv6i0QxSvJYXgf+dQZY1EQS7LuDGWnPmQ
	 FFEtWzrBTiMoooN3/Dyleyw/q7rau+cUckXiH4iyo1kwegPc7ahqk00jeNWLOOpRjE
	 YyJ4KyXqVg86nnN6J2gJ6G8XIjb0SFj6oCYOsflWG3pJuwFrOG3dj8VCGdTolBzb/P
	 zHconVYz3LhjWQ+uGVU/KajG3cRJSPVDTrcqkbDJL5UoZUPxK2WikD3R3SZhBDvsu6
	 z8dFdr27sZmZw==
Message-ID: <sashiko-outbox-261666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 34/35] perf test cs-etm: Add an HHVM JIT call stack
 test
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-34-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-34-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:52:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf test: hhvm-jit.sh missing libelf and libopencsd feature
  skip checks
--

commit df730297c3f685f94ed93af74bb65128521fa397
Author: James Clark <james.clark@linaro.org>

perf test cs-etm: Add an HHVM JIT call stack test

This commit adds a CoreSight shell test that records a Hack workload
under HHVM with jitdump enabled and verifies the decoded call stack
sequence.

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
Should this test also check for libopencsd and libelf support with
perf check feature before running?

Without CORESIGHT=3D1 (the default perf build), perf list pmu still lists
cs_etm and perf record succeeds, but perf inject and perf script fail in
cs_etm__process_auxtrace_info_full() because OpenCSD is not linked in.
Similarly, on a NO_LIBELF=3D1 build, perf inject --jit exits with an error.

In both cases the test fails under set -e instead of skipping with exit 2,
and cleanup() leaves the temporary directory behind in /tmp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D34
