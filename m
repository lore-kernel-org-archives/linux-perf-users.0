Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619228;
	b=gq5D7/ycCEHE79R9++YGM1ZyYL+CXoTxfpaP+IkdUttaEPGfW+/zaXfSWZQAO0NOKL9n
	 +p/LaXvQtsTZcoJcoOleG9vRrGYwqm5n689D72Xdc2sv9S94BS/sCHHGBMowZiTTlNsPj
	 stC7g/PwM9g+yZrxN/TKyhQv5w+Ci5dPAqsbVLXAa6jqlbQIpnUsreW8z1s7Q/WhLXXgG
	 wV5q8tZJ/8vw5q3P5GKChBk6Ltz1I83we5nI40N62jQgCHHYUkTzD1q6duJ6F2kl9ZXqE
	 ld2fwh/sl6+9KhN3qWBYyQqpDChmzUDhW7g/CvlWmkNlcxq/c/ttZje1eKVaLmvWufQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619228;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HxjWCcVXtf8MTUwO25htRZHwQh+LbUJ1lC1Arm9DDxQ=;
	b=FOrzsEly95gvU3fcdwWWmLR/cq3D5OuBXWNSAkIjvqPbyRneWVfVmZ5/23VahDoq0SZP
	 I6H0yt7GiI2lKlOgMOjcZc3xWXSjNu5T/rQUV9zk/4SV60nKzLPt8yyy6T0OTPMY+N/UE
	 m66dKsA1k72IL0joNNa7vxEmFKzugnrforB3Zr5b5OeT40dTHSbdg1EmCgya5sxSvczPA
	 YBv5tZ5Qt2h4OL1g6DoiS97fbC38BtQLxL5ACgxyYe+PSXKYJqF+4Pd2qGx05r8WAtjpE
	 FMPJti+QX4gLIk6Gjrp2a4D+PralDK8y0sb8S0w9KVVPmAjrPLn60ySZ47zhu0yp3oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHGg8nOH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3D5606A31F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHGg8nOH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5905D1F00936;
	Mon,  7 Dec 2026 04:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619228;
	bh=HxjWCcVXtf8MTUwO25htRZHwQh+LbUJ1lC1Arm9DDxQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kHGg8nOHIm/31gtBx9/XxekM+0QDi6nqlk+RQsaaqi//Qg2lZ1N8rNi9/7Bjnsbrw
	 Db7u9yc8A1Pr6V3MYu6UmypgzXTzetRw7en2BTN7M2vnGxxoDRK/hSxzxMbaHjurhn
	 +CDwwgjmbbihV2qV8wu/1Ef6cEbBzcgN3f1AOHYhKHmNiwaX+boGj5rm3h+A3rI4cB
	 emPrNkxpA76AqdTL8U2WFxRZ0CcP6aKtLYL6ksKJBzOKsSqwyW0Udo0QUiQKARYhqw
	 TwlaQffdVAPAwrOBQDoPwhbqF5gFMkOFfSGh4e0MqwZ3MdG301NcSKoMs+33zLLkre
	 R5FWgHs1V41nw==
Message-ID: <sashiko-outbox-253308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 02/32] perf script: Fix metrics computed from samples
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-3-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-3-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:53:47 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf script: O(ncpus * nthreads) array copy per sample in metric
  print
--

commit f5207a7709cfc4c281ba602107c269273611e995
Author: Ian Rogers <irogers@google.com>

perf script: Fix metrics computed from samples

This commit fixes perf script -F metric by restoring running totals after
perf_stat_process_counter(), printing only the sampled event's metrics,
making script_new_line() a no-op, and writing metric values to the event's
output file instead of stdout.

> diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
> index 88aaf9cfd132a..81de08fd7eecd 100644
> --- a/tools/perf/builtin-script.c
> +++ b/tools/perf/builtin-script.c

[ ... ]

> @@ -2593,14 +2588,16 @@ static void perf_sample__fprint_metric(struct thr=
ead *thread,
>  	/* Update the aggregated stats. */
>  	perf_stat_process_counter(&stat_config, evsel);
> =20
> -	/* Display all metrics. */
> -	evlist__for_each_entry(evsel->evlist, pos) {
> -		cpu_aggr_map__for_each_idx(aggr_idx, stat_config.aggr_map) {
> -			perf_stat__print_shadow_stats(&stat_config, pos,
> -						aggr_idx,
> -						&ctx);
> -		}
> -	}
> +	/*
> +	 * Processing the counter replaced the counts with deltas from the
> +	 * previous raw counts. Restore the running totals so that only the
> +	 * next sample's period is added to the aggregated stats.
> +	 */
> +	evsel__copy_prev_raw_counts(evsel);

[Severity: Low]
Can calling evsel__copy_prev_raw_counts() on every sample regress
perf script -F metric throughput on traces with many CPUs or threads?

Only a single (cpu_map_idx, thread_map_idx) cell was updated, yet
evsel__copy_prev_raw_counts() copies all ncpus * nthreads entries back
from prev_raw_counts to counts on every sample.

It also loops thread-outer and cpu-inner over a CPU-major xyarray, so
writes are strided when nthreads > 1, and perf_cpu_map__for_each_idx()
calls evsel__cpus() and perf_cpu_map__nr() on every inner iteration.

Updating the single sampled cell directly into the aggregated stats
would avoid this O(ncpus * nthreads) per-sample copy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D2
