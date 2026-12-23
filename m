Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049790;
	b=YmP0YPjBJ3LSBMEYbauZn6+jTZUxgaOvexSymzBHkvRxR6ty/u9x/38lP2JUYFoUbMol
	 nIzCq5Kk7LqzHjWs4dkiM+oc/W7Fm2JZL0c7GknS0PxwSXw8tSgaJooknjOJgS4b2uZXd
	 e27QuIKhdc+BUaGqh+TUjzervQpz4rzS4Ekm+iF8a36+i5UaJdq4t8qxSIBRSOrMW6BUk
	 OP/PRto6CI2O0+DcA+t+m958Yxm6emTuRspQODvqjS97aCsaPpe1Toi8RI6MD5Ui7/3+S
	 p9EHD1NV4feBclaXTL3zHYdRRKQI/RwXbfzySGjv4dKGN2O8IGHcahgxX0GwHsTewZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fWdU/galajmJuyIDwgDs8Yloyn40V5KjSz9yabZFpb4=;
	b=I++DmFb/qfQBtKqynBiv7SjMJNKPR1YpJfWg9xUE9oIaSavjDkvvTfzdSVc4+/qe3eiq
	 1tauH+l6k+4GXO2efn4ZH2uCqOOIogzUXdL9rEYwSti4zej1bgU/g6gc2mkpje9eCBI9U
	 OuDiLZy96xv9NAxgpApmaNTqr3/rmqZLrwFcLZ9m1qoaNEGGClu/3rf0Yp9lhpy4B+ZJj
	 XJ7R5gOjPJvyka6kQtytt0d0gcMjKKDuIgFPBZHk6oQJnWzKzMk549A8Uvbs26S05wMik
	 wlSCYB1NvpMkAVUDkaS/BRc6PgkmSEblZsRfRKBn+6yFhT4aHJZ1/xgybv/QzGhbGPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=GrVT6Wc6;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86ED606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 18:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C86ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=GrVT6Wc6
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c521de65d01so310400066b.1
        for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 10:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798049788; x=1798654588; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fWdU/galajmJuyIDwgDs8Yloyn40V5KjSz9yabZFpb4=;
        b=GrVT6Wc6YVGJ4ZvTz17L48vw9awI7z1nkwvTKdCnCd1Rp7NrNKsxShGtNpzMIgveT4
         pia24MDETtu7SCNSHXJChKqSUywARKIu1p/lgMYnQEVa5TkzVxjHJ9fYmlwUg6vpxuQb
         4WdXmtjpJNqMBadFbrjRU0AS5z95tecrNJ1tM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798049788; x=1798654588;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fWdU/galajmJuyIDwgDs8Yloyn40V5KjSz9yabZFpb4=;
        b=AEan1WMIwnpKcI1V+axblV+IUI3ecm24prnyD5qyHhIPRyKSdFE8nyTQDwNNpMt3FS
         ZHrzTaniXiE3GHuIjXR7cAR/oPWAxMM54lzX/HVPQyIoRZELEY/1awOl0HqAcFlaOWPH
         SxtYUUz7NL38TdYY827YKitkqcewtTvtmpjEQfWVqv01262fcSh91xifbLccCF/kSnCJ
         FMxRs7amtbeO1Zh2jtQbsvdTmc4W6sAwhZ05dZ+bVLKeUmN7nK4684mXwyhf2V9GOqVL
         oVHoPXV0gK03aQd5pbc0zKMTDvoF4G19E1cuPpB5S5Lgt3NiXgFddC3EKtVO52MCKQwj
         SITg==
X-Forwarded-Encrypted: i=1; AL+hErFfLM1sLyuFjf3Nc7pJ9AamQaTVEpjh52c/N924Ol6oKY7z9CqOyHh7eQOKQabkLWixvFe9EeIzLjMGEET+f6pC@vger.kernel.org
X-Gm-Message-State: AB4q+uGKyqlZybD4yg4BuOKe/oRW20tS7GoMx13iqEkPHYSyD2aLwWhy
	wQmr8V+pPC0r/hUJ5y7MjiReFWE4GRJ/y26xtCbgk75VDsxPctXF4GPalHQrLXdeTCIyCBRsukg
	bX7YD8A4=
X-Gm-Gg: AZFdTZex0rRc2hnONBrtkqTkc7DY80XOGxM7SYdvTUuA2vgtWJR8hoiW/v6kjrXotpi
	ZtEEDZBR3t4xyswrSzZfPGZdaZ9uN7JkTkmVL7mX6tW6Be05rUw7PySkJwc6iztS192XbvybnAu
	VIZTkBsMeskN4QexzW/f6A6NfS167ktEWzFq06oGlEXx+4gZ9AGhf2S7z8VBWSNXl4ZYyhJ1mwK
	H0K2ZOYXdop7zrYnyIizb56YsklUz2ZeY8Uu+8FtwobxWn/WOb2aeKzZ0TWoxGYDqidB+k35tD+
	82Sx+K1K1xHUNuEh6vmPhA1jM7Ny4cPk98ioHJn2qyM/dGxpyaYTBcpGAXr5fUw4KNMxqp5eemq
	b3ieBbf6HQ6BnLY53n+6Tv2sdRYdGYgAd0rXb2o7NaB+uAZjqFc+2/I65kxFazQNzPxpKo7JoC7
	NT03jeOe31SPj8WUMR4uxjwT4trAucgnlnpzgt5ABTSAIqMac6IuIbPxq9Ba+cF68+P+rAVD7yD
	3m/HkObGvjxAFqcinIlz2XX8g34hlXTGZ6GIbguT+sxs53ezgb1A+BRwoBA9g7YbaqVjHEF2dMX
	EX/LctO3izbpfo450nPRtW5R1UK3LgJjK6Da7y32PxwpSt4hSfqfWzV5s1mUt0PXvhHcF6ft+fV
	G4xiENZnp/6/1aJ+BuEV4SV9f
X-Received: by 2002:a17:907:3fa0:b0:c55:cec3:2258 with SMTP id a640c23a62f3a-c59ea82c1dcmr437313866b.33.1798049787658;
        Wed, 23 Dec 2026 10:16:27 -0800 (PST)
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com. [209.85.208.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f293esm347200266b.33.2026.12.23.10.16.27
        for <linux-perf-users@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 10:16:27 -0800 (PST)
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so2510202a12.3
        for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 10:16:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEmhyN6llNT21BS9fX6UzYON03+lD/OcUnr+PZNLa2D8F22IJKMI4oCti4K1i2Kj3VS/ZJX39/Ww30B/+sdkL7h@vger.kernel.org
X-Received: by 2002:a05:6402:2423:b0:6b4:2960:d38e with SMTP id
 4fb4d7f45d1cf-6d30083aff9mr3765293a12.26.1798049786978; Wed, 23 Dec 2026
 10:16:26 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221232859.188683-1-namhyung@kernel.org>
In-Reply-To: <20261221232859.188683-1-namhyung@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 10:16:09 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiYTsM+R4rL7j3YN1XXWsJUwMdFYVs+ca-E73g00nhh=Q@mail.gmail.com>
X-Gm-Features: Aa3M54q9gLPbRXYdw4PIQHQnjOm2tbCpUyJsIRowy-GtzKIEZLTs0vViVMx59dA
Message-ID: <CAHk-=wiYTsM+R4rL7j3YN1XXWsJUwMdFYVs+ca-E73g00nhh=Q@mail.gmail.com>
Subject: Re: [GIT PULL] perf-tools update for v7.5
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, 
	James Clark <james.clark@linaro.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 15:29, Namhyung Kim <namhyung@kernel.org> wrote:
>
> Please consider pulling the following changes in perf tools for v7.5.

So as pr-tracker-bot already notified you, I've pulled and pushed out.

But only after pushing out did I notice that this causes a ton of
untracked json files:

Untracked files:
  (use "git add <file>..." to include in what will be committed)
  tools/perf/pmu-events/arch/common/common/legacy-cache.json
  tools/perf/pmu-events/arch/x86/alderlake/extra-metricgroups.json
  tools/perf/pmu-events/arch/x86/alderlake/extra-metrics.json
  tools/perf/pmu-events/arch/x86/alderlaken/extra-metricgroups.json
  tools/perf/pmu-events/arch/x86/alderlaken/extra-metrics.json
  ...

That may actually have been pre-existing and I may just not have
re-built 'perf' in a while.

So it might not be new, but there's definitely a .gitignore that wants
some tender loving care.

           Linus
