Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285897;
	b=mzmfxmyN6AaZ5EDl56Ir8bv5cCK8qVCD2SaQKVtmF7YiK8B6R9S9HT/tJ3TFID2zv/kQ
	 RXqRkIgNB5ROHJ83MVUrC7IZPCA7BDjfnBY1G1QBDJ3ecAMt5xxbEhgPElnOE5WPIYTVa
	 RssTH6QFwAFiBcnQ3TIbKNiSH8SKAJHEMt6yN61FM8dFvjyH/O1eNJhcB/dwmJGlO6EXi
	 j7dyh6uosWI0nX8chL3Cnp2jii69/vuvL3nOZQI/3kbvTAjR5+sxb0DI73DXw6cd5OHeR
	 DYKKciS0FO0oOADHEnjU2hU7wF5do1ex7k0A0NKy1V7JI6VypoWE1Ua2TJiabY1EkVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R217wNep8WJCltHuPfP9rZXxZdwGgtrSmlyEvIO5m4Y=;
	b=fMdEUSth0e3Qd7l2c2nGJTnJLzlAMP8L22ikoIP42x8DYD4dm3pTRdklSxeqBDLItiSe
	 NiL+cYGHETzBruQORTgc5o/BDI5/sLeZ1n6rle/vmpMqufy2x3fGjqcsMF357Fs4kGnZz
	 MYuxvsYoa1dHItyCl633pF7oWLP/6061ATZROXJbI0lrqW3yzbLGc7uw7WeXPyYNyLTTo
	 An0ds3vQizI0tq2+zqXXrcoSfglF5WD2yzuryQiLvvrPNXXb2clJ/F3V/fYg0YepFx01Y
	 x8UFtcE7G+mgwYV5WaxEMc3soCQ7WSL9qoYmaqCXYZT7MMhDLH/nscZ4+Pv1baWDFFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEDl2Xaj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7622C606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 22:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEDl2Xaj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338001F00936;
	Mon, 14 Dec 2026 22:04:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285897;
	bh=R217wNep8WJCltHuPfP9rZXxZdwGgtrSmlyEvIO5m4Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OEDl2XajHjcX1xzCO9Wa1nT9OITpJog376Fqii3hr3Yvv26IVP5pDqMp48/8lbGso
	 6y02DhoxFe5FS3vSZvnxfyK8ef5LtKcuJnReiYPWBBzZVH1aIYgLXaf4gL1bFVBQfa
	 +C96nxa1DEkIBIwtS3bAJltzEg3PZjF22/fBvqIeQHvvKyBtsasXnMRBRgYoO1sAmr
	 dwdbBq53UKUW5bFRs6vwJgaMmID7ugtuYC9V85Q2Ir7sv1dma6FE9Adfr2UwsD+8iV
	 Zkyf03Ohf3mLw2UFEzMtIOT1+m5St1hNCi4s2Lk1zzGgCiEB4Pkbo0XVxFUptnM0mK
	 hIhrvJZAlU9gg==
Message-ID: <sashiko-outbox-269519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] perf tests: Add NVMe PMU event parsing test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org, linux-nvme@lists.infradead.org
In-Reply-To: <20261214215445.1896086-4-irogers@google.com>
References: <20261214215445.1896086-1-irogers@google.com>
 <20261214215445.1896086-4-irogers@google.com>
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
Date: Mon, 14 Dec 2026 22:04:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf: wrong 1000000000B scale for NVMe endurance group data
  unit counters
--

commit 855a6585a262ae2b070894e305eb152cba266e24
Author: Ian Rogers <irogers@google.com>

perf tests: Add NVMe PMU event parsing test

This commit adds a unit test suite for the NVMe tool PMU that registers a
mock test NVMe PMU and verifies event parsing, config/unit/scale encoding,
invalid term rejection, and open/enable/disable handling.

> diff --git a/tools/perf/tests/nvme_pmu.c b/tools/perf/tests/nvme_pmu.c
> new file mode 100644
> index 0000000000000..a84c56cc647d5
> --- /dev/null
> +++ b/tools/perf/tests/nvme_pmu.c
> @@ -0,0 +1,444 @@

[ ... ]

> +static const struct test_event {
> +	const char *name;
> +	const char *unit;
> +	double scale;
> +	uint64_t config;
> +} test_events[] =3D {

[ ... ]

> +	{
> +		"endurance_data_units_read",
> +		"B",
> +		1000000000.0,
> +		NVME_ENDURANCE(16, data_units_read),
> +	},

[Severity: Medium]
Should endurance_data_units_read expect a scale of 512000.0 instead of
1000000000.0?

In the NVMe Endurance Group Information log page (09h), only Endurance
Estimate is in billions of bytes.  Data Units Read, Data Units Written,
and Media Units Written are in thousands of 512-byte units (512000 bytes),
matching SMART data units and nvmet_execute_get_log_page_endgrp().

Commit "perf pmu: Implement tool-provided NVMe PMU" uses 1000000000B for
all three counters in tools/perf/util/nvme_pmu.c, overreporting byte
counts in perf stat by 1953.125x.  Asserting 1000000000.0 here locks in
that wrong scaling instead of catching it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214215445.1896=
086-1-irogers@google.com?part=3D3
