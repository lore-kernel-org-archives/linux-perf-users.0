Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293039;
	b=4bKDmrDqBrC2raXHJQXpQ2n2/Zwpk7N7ZoDa9Yqc68f4Ybi+77wOh77AIAiM723BvGgY
	 I/I14NMdVU6SBcFHo3/ch9WkegaB6i11W3SCgzS5mKDCXRgS5aZjfnGa9LQCdi+i62CCA
	 0WIm59mo60dCvVjGhyb5Zk6f6uPTe3Ap7lZ+qW2xcp5EREGJjSx1k6YHt/zaBYv7cXdSL
	 LdKhjA61/7F/lB2oRm0T2H8UDej6ZcFUUHXL438XKPdvCfajc3uxIIi9FMNfeFMJdUlrs
	 9Y1Bkkz2Xp8FtMggAjggWvi8y/d3z6f+qxvNKWhf53S36TQRXfnFwIy1tWcJsZAWzhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wMTIJTHgH9xySbeH4GSkRCATnaF0AIqLnk+WITXFuU0=;
	b=Ypck0HaW2kvFLcslCArdwayiUcZP7sEF0leGb3xWdf1wmfdWpBev8ZrfTHR9bP6h/FqQ
	 YBA22kRONTHkXbxTOhucY9ws4AnzgnbdjaxqaRx7aD+Dl4BBd6VDmmRQc45IqJMuWlCqa
	 iiUGAZSOJAYF3CgPCeHehV4/mOsrMzM2j85SScBdA/XF7F5n3iIjpq3wguINibLdMvd7b
	 r5CGOUtjmLPhmHKdxnsQ6lNR18nRS5kjo6bxXXvIM9uqckUb+lyGkQ4fYcfRFCk0yB9tk
	 tH7k9K3C9afHzSFptcoSISyYATWepP7331rssTcZA6iBbt+n132t92tQMzJeyg+qhHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvvHY1AC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48C8606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvvHY1AC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D5A11F00936;
	Tue, 15 Dec 2026 00:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293039;
	bh=wMTIJTHgH9xySbeH4GSkRCATnaF0AIqLnk+WITXFuU0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bvvHY1ACsFJcJLGnLeIxfRM7FNIdSZIgKLyQtlqFg64DEHNcNdcjGb9N40qNAO+OW
	 z02jXkuqb3zrzabqJu7johT3p+pMUGD5XqNmyO7fufWUfsEYcybrzf13YFld5Ai7b1
	 PUZzFnuh6hJ5k/8iQmOvuTVSon0uQwdx/jhCedb73UrX/XTaHWlUFWMNaPqq6g7SpM
	 gsxA5lcRp/cJO9Kfyu8SgZhOxrBw8lgwjCqBcJ+zERhEJzVw47BUU0+YSJss+FORMQ
	 GrPs2g8S7EzvxNC7uHSQhBu9Go15l77VneGU3XUF3DU1vLWmXq7PTLfBFn7H1HoyT2
	 VEsfWV4kA0AvQ==
Message-ID: <sashiko-outbox-269667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] perf stat bperf cgroup: Map per-CPU array slots
 via possible CPUs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214235301.2946772-5-irogers@google.com>
References: <20261214235301.2946772-1-irogers@google.com>
 <20261214235301.2946772-5-irogers@google.com>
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
Date: Tue, 15 Dec 2026 00:03:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf stat: bperf_cgrp__init_cpu_slots() skips fallback on empty
  sysfs read
--

commit 2c8bff21626862d527ce73ade0d8a6980e72e9f4
Author: Ian Rogers <irogers@google.com>

perf stat bperf cgroup: Map per-CPU array slots via possible CPUs

This commit caches the possible-CPU map from sysfs along with a
logical-CPU-to-slot table so bperf_cgrp__read() indexes PERCPU_ARRAY
buffers by dense possible-CPU slot rather than logical CPU ID.

> diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_c=
ounter_cgroup.c
> index 93936e5cc8d59..7132c4c0b5d18 100644
> --- a/tools/perf/util/bpf_counter_cgroup.c
> +++ b/tools/perf/util/bpf_counter_cgroup.c

[ ... ]

> @@ -40,6 +43,86 @@ static struct perf_event_attr cgrp_switch_attr =3D {
> =20
>  static struct evsel *cgrp_switch;
>  static struct bperf_cgroup_bpf *skel;

[ ... ]

> +static int bperf_cgrp__init_cpu_slots(void)
> +{
> +	struct perf_cpu_map *cpus =3D NULL;
> +	struct perf_cpu cpu;
> +	char *buf =3D NULL;
> +	size_t size;
> +	int max_cpu =3D -1, slot;
> +	unsigned int idx;
> +
> +	bperf_cgrp__free_cpu_slots();
> +
> +	if (!sysfs__read_str("devices/system/cpu/possible", &buf, &size)) {
> +		cpus =3D perf_cpu_map__new(buf);
> +		free(buf);
> +	}
> +	if (!cpus) {
> +		char fallback[32];
> +		int nr =3D cpu__max_cpu().cpu;
> +
> +		if (nr > 0) {
> +			snprintf(fallback, sizeof(fallback), "0-%d", nr - 1);
> +			cpus =3D perf_cpu_map__new(fallback);
> +		}
> +	}
> +	if (!cpus || perf_cpu_map__nr(cpus) <=3D 0) {
> +		perf_cpu_map__put(cpus);
> +		return -ENOMEM;
> +	}
> +
> +	perf_cpu_map__for_each_cpu(cpu, idx, cpus) {
> +		if (cpu.cpu > max_cpu)
> +			max_cpu =3D cpu.cpu;
> +	}
> +	if (max_cpu < 0) {
> +		perf_cpu_map__put(cpus);
> +		return -EINVAL;
> +	}

[Severity: Low]
Can an empty read from devices/system/cpu/possible bypass the
cpu__max_cpu() fallback?

When read() returns 0 bytes or fails after open(), sysfs__read_str() ->
filename__read_str() -> io__getdelim() still returns 0 with buf set to
an empty string.  perf_cpu_map__new("") then returns a non-NULL any-CPU
map containing {-1} instead of NULL, so the !cpus fallback is skipped,
max_cpu stays -1, and bperf_cgrp__init_cpu_slots() fails with -EINVAL.

Checking buf[0] !=3D '\0' before calling perf_cpu_map__new() would let
the fallback run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214235301.2946=
772-1-irogers@google.com?part=3D4
