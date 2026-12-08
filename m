Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761252;
	b=cbjB+1b1W6jEEpNACRWuXgpU69bGujY/kONYnHFLLiCOOeXNqekcJ9yizAN98wOqaWKL
	 iopGTWnzCmAG+79tHo1W/+SNxjtKTJGLSy77lFNUo4g75f70DpWXwHBIZcOGcFThUFZKT
	 6oL/k8jrMg0G0Wsi0IDVv5SrqMFRy78tZObDgNEpYVG/guOQQJ1GPK7fRVVRxvTnm5Egj
	 BGRzcQcJ4+Q4DvHcUnPkDi1mukw4pp/4gPUaC+K77/faPbNYVsp2/jESKemQgxP8359Gk
	 ky1710zIHGlPvb+5yeLWRp9pQd9hwjBb316prHey64NL6FPgZD3ijygNR/rLoMYD/WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FlKQz4yznardt3alapDlqDROdCL8lrJdg3iwE5sdDT4=;
	b=gWsDmyiA3rI+3FK54Di4h0v3NM/bDI+k3BWHwmujrzTRh7umJT6guroxKsmCvnZqYC4Z
	 iJVdPqH4LwftSPdqZKL3+eNMW3ZF0PlvIn5ozQFuop0eOghZAni9rVwK/7FzLggSj52bP
	 LgbaxrlIghC0ulk9CdNZ+CH1CruwvzYYmjL48G7jrKVwQhpyoO9S8uwQ4TWf4T3lzEft9
	 mikZFL/zNvsebiUeLC9Dd7scekuxRXKlK17Wc4oFxZTjFknPUl08tONHow3XXUuSUD3LL
	 WEziBVTGTIuPMSe3x1toQlCLaCGEKNdb6tFl/I3uoWkS6aV9YO1aEMDzVfAcKuAtWNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=exN0LriN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB26606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=exN0LriN
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67dabd38cdfso225665d50.2
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:20:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761250; cv=none;
        d=google.com; s=arc-20260327;
        b=iD/hKQZAb+R/S0BW1XOrda11FvT2vWOVXi1LNMKeTnMf5OJbylk8lDlsUooiC/p/A8
         F56jz9iau2hj+HSRNtdeB2dt4qBrsgAnogCkHx6noBjJtqKVCDj5pL4RrWFoWnKTeq03
         xCWUlIwR7cvanDEf+lQGounZFf7B3ngEcC4lomok7TH81CCGIjW9mV6BQVABIUWf6omh
         EC3Sfa9V6bRWBoW1ruD/rePEFYNvjAOhRBZ0JmywympzkwuGJmo65ofiwWmrU6yJkTzt
         9cHQZXEODCdBzQbHmDYpdGoTpCZ/pewf0Y67m6Efv1SkuuMZ+sLwFJxaVO2y66Gz5wVH
         fP3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FlKQz4yznardt3alapDlqDROdCL8lrJdg3iwE5sdDT4=;
        fh=yi4b2qe1XkEv18hWhhZCWVvhC+Mhg+CQ7E8FlWiP09g=;
        b=Dr0Jf3pOPEjk4Kts6D1t3XoGJNLv+rjiqsfynFkwJt04gLCZY8mzEg32rqWNYoMC4Q
         IaCd/NEkoG7gUVTqY82p7HgStEx5nOO+7ieM4Ue3SVeNz5GISu12itT2QJF63dVomfuz
         0FdYcC8/fTAAXVIKGV1102RPCHcV+g/V/dr/QMm6dz5Lb/LVd84ScJJWKnYlZsa6Wlaf
         Ijmwlvw7vOLzm3YzXxDm1ERmfZn0g8OdI6GBoIKC3utHYGLe8bhoN+or/GwMMjJC7v+z
         4Uwyg95cmioW2MjuZXhXroCjRWB6xDA2oeggkPF5b8Pplpy4vupuwSBm8Pc+9IpAdif9
         aOaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796761250; x=1797366050; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FlKQz4yznardt3alapDlqDROdCL8lrJdg3iwE5sdDT4=;
        b=exN0LriNbOPcFAxhFNUdxDIe140jiaHbSLCc+1FbeOh9x1s+Nb4plt0Fn3o4yUBIlU
         DDe5IJ6DwEkwovqt/QGABXfKWg0VEBK2tiqBwipQyOs/MiupwjlaDuCIZL0sAtfRX1Qn
         tQ69aHrXo3r//AnMtVlTYa/bjBFIZx10qakDE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761250; x=1797366050;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FlKQz4yznardt3alapDlqDROdCL8lrJdg3iwE5sdDT4=;
        b=Q0B2tZzcoakJGKSdiodAV9t2XTo6zkcx5H67NRrU9lJfzAohIrz0T5doBMnlZJug5v
         Vr94iAz+Foo4CRsIbplgKd11OQw+xcABcDSczdKk3KsdKXXJ+71OkVIkaml3HXwoyVqX
         a1skacKArgvItVxgNx5SVOpGqCbxZE2V7GJoM9i2+oSRhI/MEkhNbOFG9UqwtCXlG3rs
         QmMOPiOKEXlxKYwR6kRSD/YPub7EKs2tDUOxJZmEfcsh48fCVeN+2Vt6QJzqDrYmkhbb
         ybp0rlUOnAeYYpn7dOn1MvGLto/jQbrff8YN2IBslMEOK5TFJvFIgVRmpDiKIz25dy2T
         eRUw==
X-Forwarded-Encrypted: i=1; AL+hErG12r0n/t79NSEbI7R++lv8qHEJASUZB6uaORSw8wsxunco+kp4FzjJQoOS69UbhZVGt2+7rtWFReQnj5IRw4jo@vger.kernel.org
X-Gm-Message-State: AB4q+uGTJ0kvWDGZi7Jkl9qzQyP/XX/c3zyNUlOVJYPWM+5732mQRM88
	dbTQvCBVtUWqwo4IDHpERFyCNVexPDlU9b3DuB1Fh0U/hJ55ADoKF2NYxSXuMohQVeH/ot+HraO
	VV7i/dvrQrzR59WeZ07gAFnWemlA42lvleXOUhTC5ow==
X-Gm-Gg: AZFdTZdp5rr6kqtz7mrewyKKid7g1yGhDbs7Vr1XHV3dz3SuftRpcQE6HJPd3gBjhoj
	WQJUVO0eQi5cNvODo4oiEdm+ChxnxxaN7YQrLrgR4do+ZGOiNwTrL877tVS9Ior9sfbnLKPomIo
	B0qQtsq1P/oAfKj4zNLbXlxnQ6ZemXjTEcemXvf5x1KjBxzSz48tg48qHyOT5LOzsXvkLIY22lO
	Dcxj8wBKP5vYpGWkrndAgLBGMfwOaRLbKazyfhabKn7Up7xjXg1b6499UgyLw9lrZ9JaQI61C0h
	W1F8pzefeL+rz9DYe9X05FByKCFADc+dWqM6Slv87obAkhG0vJMQ/SwqSH89QIsR8HILlDOtv85
	Jdf6q9TwlV9EqCMVcelvp63PegHOtnhRK+2JJpJwUYfcYdxj6pk705iGF7gxFIhP5VFOezg==
X-Received: by 2002:a05:690e:400e:b0:67d:c588:e563 with SMTP id
 956f58d0204a3-6802dad8779mr97236d50.23.1796761249954; Tue, 08 Dec 2026
 12:20:49 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206224731.3306351-1-namhyung@kernel.org>
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Tue, 8 Dec 2026 12:20:34 -0800
X-Gm-Features: Aa3M54rTzAXFWXC5nH-3Frz3sIBRvHdlLREzYIy6TJLPrTefdnGk_IZCcIY5r4Y
Message-ID: <CA+w=M=QMQBwoFN5KVEc8MmsNShi1hZZD1douVYKBxSF0xYkwkg@mail.gmail.com>
Subject: Re: [PATCH v1 00/21] perf dso: Per-binary-type DSO data cache for
 lazy symbols
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Namhyung,

On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim wrote:
> Previously, lazy symbol loading opened, pread(), and closed the symbol
> table file on every symbol name lookup to avoid interfering with
> dso__binary_type(dso) in the DSO data cache.

Thanks for the series. I tested it on perf-tools-next 114463420e8a
with gcc, clang, ASan (with leak detection) and NO_LIBELF=1. All tests
passed except  the "Lazy symbol loading tests" shell test. it fail 2 of 31 runs
with clang on the --children comparison. That's the [vdso] flake Ian
fixes in v12 03/12. That fix isn't in this base.

I also ran perf script on a production recording (338 MiB and 524 MiB
binaries), with and without --lazy-load-symbols, 3 rounds each:

                       base           series
  eager time           2.2-3.3 s      2.2-3.1 s
  eager max RSS        332 MiB        332 MiB
  lazy time            1.94-2.00 s    1.97-2.10 s
  lazy max RSS         182 MiB        182 MiB
  lazy openat          1,223          52
  lazy pread64         891,775        891,182

The output is identical in all four cases. The series gets rid of the
per-lookup reopen as intended. It didn't change time or RSS on this
workload. Almost all the pread64 calls left are from the load-time
alias pass. dso__load_alias_names() reads both names of each
.symtab/.dynsym pair through syms_ss->fd. The 338 MiB binary has 429k
.dynsym entries. This series doesn't touch that path.

My earlier cache prototype didn't help at sample time either.
Buffering the alias pass did. Based on my measurements, a short-lived
buffer on the loader's open fd took perf script from
2.65 s to 1.90 s for about 1.5 MiB more RSS. I can send that as a
follow-up on top of this series if you think it's worth it.

For the series:
Tested-by: Alireza Haghdoost <haghdoost@uber.com>
