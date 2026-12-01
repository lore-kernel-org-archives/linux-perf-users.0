Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796167920;
	b=y3NmRUw5e79u5jvk6tS+ipwNeLzlTQ/C6SP17hySdHN+KOAk5MNv6FW1P+8JZjpn2qxM
	 HeoS6ClQ3KCellYUAaA5kb25PqCur2JhNsrDZx8uoKp7DfAQe5RniGPIuj4kWKdXni7rp
	 8cMVndMgBkgUKPc1k50H10OwT3UQWwW+j3TzcXv4N33oGKnFPQGoMzwRElv10zw2DsikE
	 HKGQXZ7+0pPkmX/HUyxWx9hjLBztIOcYxUu9zZdmn6EOhnZ7ZIKTFfoZiP8mAxS1iSNYh
	 3+w9NY/JKQ1aWK7ewvlwiTj6kig62a9XH4ORBmmhCl1trrw2wx+SqqI1CmGNmqfUayg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W32vISjXzvtYhZTDuRg0iYOlKkxxCdJtqnMjKoevn0s=;
	b=tKvCyJv/g1/2PDCikIvNKTe0DF05JrspUPQb1BcWWBXtFoOqtXBQ8cMhNVklTKlS3L/t
	 U9tuKMH/4sHQBw++LgJxPk9bywr7rdzfIPcdibKCapj44mIM0RbaNIdC1TTBYt+mJ0+sw
	 ZuLClb+TZN3dDE7Jgh+yxl0L+mCh/hurQ64G83iCSGOR8U0VuK42PdznnjKhYTCxqumeC
	 Bw3qinZRvzlPRVgJ94agpnd5VEZpsbBTso7aKk7Pdx5HjKYBkGoGWRe+M629XPLxqXKKg
	 f40Rlh3Pwhw3stPeHgceqcFUolSyLgMJ2P38Jyl7iAK5lynii2RCGY498F8lPEYGXpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F4uPyywn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E93606A32C
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 23:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E93606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F4uPyywn
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55df91cf1e0so52291cf.0
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 15:31:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796167919; cv=none;
        d=google.com; s=arc-20260327;
        b=d5F90Fc1rX8MuBXYoVZRQ5ZUGf//dYNekoQwCR42m+1XEs7GlgGBQzbL4jNb9OZPuf
         VmdcghvrTpH2s2zT+1Vof7pmfld9SSqcl+RNgwKlNESWW7IFwrrjVDkZrqxbmE1WHfZ5
         HSeM3bx2MsUqyerQBBH8JrucUMZems9kGK0UMh04ucZgRXYmYc/hlCH35C3KZOrXvHsI
         d1I0726tUDWpyLolbHE/goAI66/0AraK/OVfYXatETBkbpGQP7duM/IjCGLxuudQbKxv
         ZrB3hf5MjMSG+JTw6QvTGg6C0Un7u1Rv+/NAMLt8Lb93jyZl2uDsrN1HAc8QLK8h/LnR
         wVog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W32vISjXzvtYhZTDuRg0iYOlKkxxCdJtqnMjKoevn0s=;
        fh=RPSGx0TDtGUh8eP7di95iNJjW7Ts3baoPy9LidjUkR0=;
        b=Wj9X41azwnJ20c/2yMjW5WH7RpqstuUdAmM+Hs3Gtnk5NLsKKbE6bEMnrC5lTWPyhx
         FjCcOYutjI3Wpd/jQTQfOLO8K9RkGSmSQqqwLdYIVDnzlqbOHyDdUKglXmS137st64Ar
         50jRQNhK0ccG6jkdPekMtsOAR9EjqHdjF4WTj3jBQdv2qJKCjISSKAD1S4PKUVzu/k17
         7rR/5aprWjLq0DR6125Ibx5m+EZIdiBSrT0au84Skmb9xYcknKuy2nlJ6h00gjalkqPh
         McSsKs5BLfiKm+CmCDb1/B6C5cjvYrO+AW2XkE5L3Fbz4wrwbkKw6gjB3Uov/QbGBIJn
         c6qw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796167919; x=1796772719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W32vISjXzvtYhZTDuRg0iYOlKkxxCdJtqnMjKoevn0s=;
        b=F4uPyywnEvfp4ea35AaSb6qS3QWUmNkG9gBm24ef4b9KpC5AoIR6qtA9yE3jhdfReo
         EjZAaxNX+5XH5OKuaI/FyO6l6bXHL7BOhOWKfD0/DVkw7dlQnlrrRAjek0KaX7LjutAh
         LXDLz1z9E1hL6wKlus/0qau44wRiHwoWzrSOnBIBdil65fC/EtgjVloYM0dFqVPBbuqw
         go8MRWZmmW1RchJ/7UgUqprBL0ZUOXTHHomPoFS1fA9CR6yqalA+8WkS67gHqzibN27z
         1BpwuHDAkJBEPeI61pS260Vq8B4pPJJQMbn2Ec3XJniIE68F7buDBj7l/pOSirQKh9Ff
         Ly2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167919; x=1796772719;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W32vISjXzvtYhZTDuRg0iYOlKkxxCdJtqnMjKoevn0s=;
        b=cPQ4u0MZTQxEwZUD0Yqk4kIY9VxBZP40Sy0gHnxsK0KKoMo3ZYhzcPCBm/z3Bkj+Qx
         uH0zVwveLtgxBFH44mTCYWmmHF9L2SkLKtGGertbHXQGYtInjSiedep5T+wDJ9EX39hR
         KtmCKQiQAGdE8SLA2iSIKcFVf/XDQZ9klpPKN2ViRe23S6uITKYM8bCxzpS82FMKUa1m
         8bsukORhJzFn/IKj5SDCPiM4JirQ7xSx5UyJ6pkKTl53szBvwIhzBkKp8/7PevbFB+KC
         lJ8eANM3l4jataN3mZzDtJp7/5L1fJoAVVorA+79nkG5k62xxflMp4CSo4NS9jl/cbaa
         aLvQ==
X-Forwarded-Encrypted: i=1; AL+hErHrcwYVxuCXmzE3nXi+eh56BrxzdU0RFEGXCrAdmCKT0bKpCY2n7XFM6+O78bTndst9iF1Hsm/bvfvmFhSLBnge@vger.kernel.org
X-Gm-Message-State: APuU4Z/OHFUxYOVHR7kVfefcP2ijIhOG5LiV6G8lxkrI8KY4b0+1no30
	vmJwyH3lCM+tkOvCcUSwS6BW27UdEvceu6x2Hdi6BTT5qjqxfd5+F/3HixgpewETlTcvpsoorVb
	BPOGSWTK4RadnI9WD3p7BOwKbiS2dn9OwZ+BPjNGH
X-Gm-Gg: AZFdTZeLnDkrGiribNPlOn05HXE8RNKn6tjC8JgGVdx3lcuTMFVqkEW4nTtZZnBtjiq
	cYe38aD83sZGQdqakBad6LnTNDFbr2Kmw/DtPp5rXC7w0uMjEJqixU0s4Wz9z3SJbgwM6cXs+NS
	EeeupNrbVbIozif8wcdsvq93p9mgJrELRnYiZGn9rmPEzFGif2VcYxRx7C3arMzCQhBzILabC7V
	+AhRMC7dfyIK5M4UB7T3RxRfppS9vEHfNsnIenQOOaJQEyAtXwS7768npPAR/+1Veldsta+Cnqz
	Bz39fxCtZXDDyrX2PEfF6BPd214Klx9u2B/WUs7E+j1JEfHnMaQzZ2rQq0tQrmtsdqmxjFB1sBO
	VLgfIwDFCTJbq/9S2qkk2w4htmLrVFmn17kkTkmvxRppEfy7pJztGwPMCGgJrg2HoGDE=
X-Received: by 2002:a05:622a:1247:b0:534:b7b2:634f with SMTP id
 d75a77b69052e-55e1aebf22cmr616111cf.8.1796167918363; Tue, 01 Dec 2026
 15:31:58 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <xm26se1ihlqb.fsf@google.com>
In-Reply-To: <xm26se1ihlqb.fsf@google.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 15:31:45 -0800
X-Gm-Features: Aa3M54oa3DsZ-OnCGWcblhtuDXBpEMh-5HSOS_Zqexe0eG6DS-4VJDl0DNGL9FM
Message-ID: <CAP-5=fXX1mzDdWNBfYb42NT7aKQrcV2xO_trj=ro5zidjgE4hQ@mail.gmail.com>
Subject: Re: [PATCH] perf: fix racy update of cpc->hrtimer_interval
To: Benjamin Segall <bsegall@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 2, 2026 at 3:12=E2=80=AFPM Benjamin Segall <bsegall@google.com>=
 wrote:
>
> Updates to cpc->hrtimer_interval can race with reads either in the
> hrtimer itself, or other calls to perf_mux_hrtimer_restart. This is not
> exactly expected to be a common config change, but it's easy enough to
> fix.
>
> Since there's already an IPI to each cpu to restart the timer, and all
> reads are with irqs disabled, just move the update onto the target cpu.
>
> Fixes: 62b856397927 ("perf: Add sysfs entry to adjust multiplexing interv=
al per PMU")
> Signed-off-by: Ben Segall <bsegall@google.com>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/patchset/xm265wykhyrv.fsf%40google.com

Reviewed-by: Ian Rogers <irogers@google.com>

Thanks,
Ian

> ---
>  kernel/events/core.c | 24 ++++++++++++------------
>  1 file changed, 12 insertions(+), 12 deletions(-)
>
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 457d75ea71420..3415e4e3c26db 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -1330,20 +1330,25 @@ static int perf_mux_hrtimer_restart(struct perf_c=
pu_pmu_context *cpc)
>         raw_spin_unlock_irqrestore(&cpc->hrtimer_lock, flags);
>
>         return 0;
>  }
>
> -static int perf_mux_hrtimer_restart_ipi(void *arg)
> -{
> -       return perf_mux_hrtimer_restart(arg);
> -}
> -
>  static __always_inline struct perf_cpu_pmu_context *this_cpc(struct pmu =
*pmu)
>  {
>         return *this_cpu_ptr(pmu->cpu_pmu_context);
>  }
>
> +static int perf_mux_hrtimer_interval_ipi(void *arg)
> +{
> +       struct pmu *pmu =3D arg;
> +       struct perf_cpu_pmu_context *cpc =3D this_cpc(pmu);
> +       int ms =3D pmu->hrtimer_interval_ms;
> +
> +       cpc->hrtimer_interval =3D ns_to_ktime(NSEC_PER_MSEC * ms);
> +       return perf_mux_hrtimer_restart(cpc);
> +}
> +
>  void perf_pmu_disable(struct pmu *pmu)
>  {
>         int *count =3D &this_cpc(pmu)->pmu_disable_count;
>         if (!(*count)++)
>                 pmu->pmu_disable(pmu);
> @@ -12763,17 +12768,12 @@ perf_event_mux_interval_ms_store(struct device =
*dev,
>         mutex_lock(&mux_interval_mutex);
>         pmu->hrtimer_interval_ms =3D timer;
>
>         /* update all cpuctx for this PMU */
>         cpus_read_lock();
> -       for_each_online_cpu(cpu) {
> -               struct perf_cpu_pmu_context *cpc;
> -               cpc =3D *per_cpu_ptr(pmu->cpu_pmu_context, cpu);
> -               cpc->hrtimer_interval =3D ns_to_ktime(NSEC_PER_MSEC * tim=
er);
> -
> -               cpu_function_call(cpu, perf_mux_hrtimer_restart_ipi, cpc)=
;
> -       }
> +       for_each_online_cpu(cpu)
> +               cpu_function_call(cpu, perf_mux_hrtimer_interval_ipi, pmu=
);
>         cpus_read_unlock();
>         mutex_unlock(&mux_interval_mutex);
>
>         return count;
>  }
> --
> 2.56.0.385.gac671c819a-goog
>
