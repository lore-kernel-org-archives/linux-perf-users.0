Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796332492;
	b=mpe8rmYLzww+qvQ6Cgq4ywcp/7akZboiu2hF3uJ7JUI8dut+BEb9sFSWVpXA28rvrEiv
	 GoO6NdbyU89Mjo2GUX9l7oIrD5LPHucz/Izbgoz+/l84YVlfD7JXHOkSOO+VHi9FeRCFa
	 weabB4AxaD72LznheAlKuRa+KKCya/MrjkY58uCoUVA8gmGucT7v6WHWZlbGSb1qQX3U4
	 GBzjBiFiP2eS9U9Xc8DirUCCe/Jv0ftmu6MTvTHIImAARR+JIEUZ62QWHbzJg+sjb/GSd
	 RdguHSx3KfbBW3tUFzwDUURiLojpVI+kTD53MfG+MNFHcFZneSqa68+w791nl2mGSCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=rPOQ6ZrnbDjC4xGJqQy3uEI1WgtljuRNDWIrpsSzEig=;
	b=ryksnPoC76rKipOGzXfH2zF/1OvcIPDrvMW8ZY0lVrYswMv9NI76ra9jC69n9zDiNSC0
	 3gk15ytOnPl6lstBSex57qewQmkhCvGVwbCkNsO/MszZp1VnkWdJkXBXayQDJwk16uvga
	 S/6ulJ6XmwnUUNuvFMRahWgjUsZSHDya4PKpMKcvU8ot9+fMZo+bSfgLKp+76LkkVAKZq
	 yAWgglg3hVbebUG/m3xLCDJLRXQm4bdtaksA1oVmXQDP+NIQDVVQqjBUyI0ZO1JwlRoL8
	 00SjYktxNAT+yU9bMpP6JOeRL0e1vAamnXuawjSRO09JivNCyYjhXbTSmQ8alD3ATVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h5ySPPwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EEE606A680
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 21:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EEE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h5ySPPwS
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55c7445cf85so11231cf.1
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 13:14:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796332491; cv=none;
        d=google.com; s=arc-20260327;
        b=hMe0tn+v4wSkV0tGvjFg7ZglcX4mflvhxAPhJ0AyAH/xlSHyBRhMk4gJOJY81Q1cfb
         NzC59ppgb0rKL7d82k62WzigV79VLn6U2bl/C2qCJ0tANLDlmyqCQc1ZpNS2adwu3ugv
         YNCc+fOjlJxIRueW4l75GblyO5PoBFv1U45W/eNcMYiNo0Ia08egOYpUM6w36f1E9VZp
         i1PgkQHIdgsImyLoO/kza83HERlfgR2dVNSnhB/dhHfm1ZhFeuQ2alNeyrN8aLSJVv8d
         QwEhs6fPkL4sZibeoMn8jo5+ic4E5+HnZ+pHbP5TE39scodjVuYFrbzmxw+ArYNwOIfM
         NFew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rPOQ6ZrnbDjC4xGJqQy3uEI1WgtljuRNDWIrpsSzEig=;
        fh=L/Am+SqHftp742XheCjEbVsrK8nVnx5soml//hGbblo=;
        b=pIGhQEY6XO+sPHmFOC9ZyXtPS4aMz3q82qBLEOG9djTwEFnPZDDZiZ7QKPQPZjnNlY
         IF3Xr5SnHJLGRIXLEaDETtmybAkR7E+ZSB2ksikJg7ETMQ6pgVZQT7MAKGyr1JUqlSzS
         m0C4QWq/quYmB4RSPv7a0JmhXrP8yVGCuOOnQrLsfch+/6FvBcSpuPoWWDr95jE4sufu
         MGFAEXn+saHCFGDTOufsBt14o+WJ+F9FXQt7Q2hSYBR6a+WrFxoB9KmBxbpggGsnhlZ4
         fkGtep8P5gIt1lRhUn4PM6hRpZ9ZRUtwx89XC5ihxQCbZRnlPzyADXNel9Y8IamgpZA3
         vHvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796332491; x=1796937291; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rPOQ6ZrnbDjC4xGJqQy3uEI1WgtljuRNDWIrpsSzEig=;
        b=h5ySPPwSbyeudEDGdOqvL3WcjQtaT9WHDCZ0pcacLUxVqbFCDzvpu0xDpDfLPZvg97
         dInplBSCCpCvvuXSIX9jKB5qiG9eHVZysKLPl8Dja9iYSJYjwHdfwCLaiP3JkNnd4wFg
         FqP+Y9jERRIipSjeBZHulRhJbRB9dsBVwWH/fxNweZ77WEfAcwQq3hjW/I/RuzFNdNux
         tjI2Ib1Fvq+fJ9VFmYRhyhAH/2QSjLYFCxA7ndeRT8pmuEA0oLX2LEBxdmBM1Rf1EVQ0
         g55UBXM1HknKgHpVcWdeUgQTjbYFp3EC/sHkF3OMFsJskBy7zYiRiCGXKJHz1NntYuR3
         40WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332491; x=1796937291;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rPOQ6ZrnbDjC4xGJqQy3uEI1WgtljuRNDWIrpsSzEig=;
        b=QA7e8LgW9eP/35btknL9t23syIovYYun1O2dz8fQ8dV32w4fB3XBj0sa7wWKOenafu
         ENv9dDr2QpRlpcJQy4zX3UUycH9AyWyss2bFRugtmLSpYM30kdYsFmBpIx/4N6Be4mgx
         7CzvZyXD50zsN4i6NS1jPBmDaa2rHKkRuLXvYR9LMqy4UUBIoq4739Cqm0gY+6+vIN1W
         1teEDkbe31Pz7jdCsIUpKGlcjb9QwCsSIrYaubOGqFFl+xuM2hPp+AKRnC1M1xwY66jL
         +z7h9GG0sH/DpHp7l0Wf1ceS7RJGF6fe2CY2VlbG8OD5PXYROHCk0Ga+91NTwCRiOYW0
         qntg==
X-Gm-Message-State: APuU4Z/1PHcGDwNkbXo9akvzuRhPHS24KRklLOQc19PBVhJIUvqNz++e
	MbWr4B+yJSeai3y3qb138l7E9NuSBcv1Or6HVo8wKhVTzbPGuZIU4ZaUxB+kolN15mSVjGDGhrq
	lE42bsVj2cSxAPO4B4FdT2bNUipD2Zd58bab3GUIY
X-Gm-Gg: AZFdTZfPGtz2I3PCMgyirLJkHKCf23SSWBPugfUdo30NtNvsb39Tsx/IDdLwcFQyisG
	UDeCfmOmo9u+5VtdeJfEbpn8r6hjh1VKr//b3XW5vl2Y12gZh6+pdZmD6Ryg5uRO7u9tHNF+pnS
	7k2Q4xk4IrbeNmxcT/oKg7X/oVn22OY672832/01jUXkz8+K0Q2/vO188Hsz+wksGzV4tk8hAnq
	vJDZMbcRe8eCYBBkM7xqrvM0EBz9c0NUjopIrtDPUksVceg1smwxmstuwBjqNqeXtWtw/nz8FU6
	QsGzuzsF/BdyEoHc5KSMiJfcPBgT38OZUQkWVmVYnTIUrjpHtMO130spyrqIDEhQEwd4LiiISA8
	kUbatDvRq6eeeY90tvdfqh0ibX3LbL1Ddwu7hRb2afaqWDHWbznkYAjADbiPi7sbPzxQ=
X-Received: by 2002:a05:622a:1f85:b0:55e:36e7:c45d with SMTP id
 d75a77b69052e-55e36e7c566mr416631cf.25.1796332490086; Thu, 03 Dec 2026
 13:14:50 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201235504.2534857-1-takano32@gmail.com> <20261202053312.2695722-1-takano32@gmail.com>
In-Reply-To: <20261202053312.2695722-1-takano32@gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 3 Dec 2026 13:14:38 -0800
X-Gm-Features: Aa3M54oTXDvejEGHPNQUEAxuxw22IYwYLCtIx5l7ThXHyg7mKnrx08hcdsU7t6c
Message-ID: <CAP-5=fUOaOWU2bk5tzYGcbbY30-py9een3R7AitMw8eTN13+aA@mail.gmail.com>
Subject: Re: [PATCH v12] perf stat: Refuse a group mixing tool and kernel events
To: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: linux-perf-users@vger.kernel.org, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, Hang Zhengyang <hang.zhengyang1010@gmail.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 at 5:33 AM TAKANO Mitsuhiro <takano32@gmail.com> wrote:
> +hybrid_core_types() {
> +  awk 'function bare(name) {
> +         gsub(/\/$/, "", name)
> +         sub(/^[^\/]*\//, "", name)
> +         return name
> +       }
> +       FNR == NR {
> +         sub(/#.*/, "")
> +         if ($1 ~ /^[0-9][0-9,.]*$/)
> +           counted[bare($(NF))] = 1
> +         next
> +       }
> +       /<not counted>/ {
> +         sub(/#.*/, "")
> +         if (bare($(NF)) in counted)
> +           found = 1
> +       }
> +       END { exit !found }' "${out}" "${out}"
> +}

Thanks for fixing the get_group_fd() errno handling and the
perf-stat.txt wording   I verified the C changes on a hybrid Intel x86
machine (`perf stat -e '{cycles:k,instructions:k}' -- true` now shows
the expected perf_event_paranoid diagnostic, and mixed tool/kernel
groups are cleanly refused).

When testing `stat+tool_group.sh` on that hybrid x86 box (cpu_core on
CPUs 0-15, cpu_atom on CPUs 16-27), I hit two test issues:

1. In `hybrid_core_types()`, perf stat appends `(0.00%)` at the end of
   `<not counted>` lines:

     <not counted>      cpu_atom/cycles/u
                         (0.00%)
            300325      cpu_core/cycles/u

   Because `sub(/#.*/, "")` does not strip `(0.00%)`, `$(NF)` evaluates
   to `"(0.00%)"` rather than `cpu_atom/cycles/u` (`$3`), so
   `hybrid_core_types()` returns false and all four accepted `cycles`
   cases fail on hybrid x86. Using `$3` on `<not counted>` lines (or
   stripping the trailing `([0-9.]+%)` before `$(NF)`) should fix it.

2. Expanding on Sashiko's `-C 0` comment: once the `cpu/online` regex
   is fixed to match ranges like `0-27`, running
   `perf stat -C 0 -e '{cycles,duration_time}' -- true` on this hybrid
   machine actually hits a pre-existing infinite loop in
   `evsel__group_desc()` (`util/evsel.c`), because
   `perf_evlist__propagate_maps()` removes `cpu_atom/cycles/` (empty
   CPU intersection with `-C 0`) via `list_del_init()` while
   `duration_time->core.leader` still points to the removed evsel.
   Using an explicit core PMU that covers the chosen CPU (e.g. picking
   an online CPU from the PMU's `cpus` file, such as
   `cpu_core/cycles/` on `-C 0` or `-C 16` for `cpu_atom`) avoids
   triggering that separate libperf bug in this test.

Otherwise the C and documentation changes look good to me.

Thanks,
Ian
