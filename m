Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798527868;
	b=5L+iIfoaqErmYyqgYNuVxOmsB3ZiFO3QbtyfwdBMrO3CFLKxDvOyhUo/UwLMxYDK5g4N
	 b253jONPScVcimin+mrh0gTQ993FdriuC2lqQq134xy9MYoUfKiCXjwQP6mOcWYGdDuuQ
	 x3OTkknIJb6tkutajcG3BAboDEkHxWPaXDyE6O2k8fWpxhvrTys0BBtJv74HJof/GWQCO
	 UBVzbg2WxKnsBoAR8s1Goc2o73R62Dy5tovs0VkqNrJZp+PjQlppKesd8dsEKMKMA7ZS6
	 00Q3Raizbd9ihIFdAuTM0D2BuAT7M1hwqM6KkDNoKQYU0LcFwNdMDyTeBLLj0so53rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pW+u6yr9aYis9YYObfaQtYHmkQFl1+S6TIq8p+xN+QE=;
	b=FhsEw3Een9nx9yB7d3TI6HbjXN9iUGuGV07C+Sj7TElKgJqcDD08NNdZcYvcNiM/y7Tm
	 NKL/Vo9CTxwxPkSqeTAuaueLCE69Sy8xuZrZ27lqE60M2iuoUxAs01QW+V9cQXG6lTidI
	 t2BZdVAyWTNzw1GHd5L3pc+sq+4GrsDpEfN4Wf46k58EaYE7ZvkXdjg5fzTf33bfAYRE/
	 fNQ98cVYff5c7Q5GCWf4OygdQFYiEspLzAryUqumnD4I7hE/Sy8UQKrXIuW7+LTYDw/5+
	 g5QlL9JIj7YuFMCk3ouVRaFJDJtu0R4BtfBOqqPimgrOJVBrThlV3qVizFX5Fn6Rdxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=gzxxFpL9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2064606A330
	for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 07:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2064606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=gzxxFpL9
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-68254bbabf3so1580458d50.3
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 23:04:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798527862; cv=none;
        d=google.com; s=arc-20260327;
        b=GUqVlSPDKrR2XSAt4Ge0PEKo1qSMOQOiM/zqD/iK2XrmH7PWPW5huYXIXhqEpBHVoD
         tAKRMRkbDrpLi8LAVkFWXByv7J/fzQfFodov8gBmxaDfszJ+Ok9VmHVGr+ubgY6zHW4Z
         pODQIDreb8n508xVY78cKYHD82tRw+idZnaZ7bKC8TPzZqBIwRMkI7f1hPxWc92i9ZBq
         C47oU53KZwo2Yg0uZ4DXGAOZ80BGbXw9OHI/NikOROr1UueHah+8mbXBa5zVCJwL/a5p
         J5xwC4Y/C/D2UFpDEj89jGEFRvspUtuaF+/ACwwwh94IQhsOJl701mLRddVqFaVPGBsu
         0eGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pW+u6yr9aYis9YYObfaQtYHmkQFl1+S6TIq8p+xN+QE=;
        fh=hLGku9bJP7P3cIHi7j1XO7qWi053ndN/bjWHJoALWWc=;
        b=iR7l6Vf643NgJindB8nCQcvdpkyUroEhaJvYbTIwt9SSDnmyY30ki2dsZvt418ftAq
         BkQIiFidKfArXaJldUESUIOpRIayV1nGwC3pB25p+ktYgUKrCKYZwhPhu1Y7FWzvo2N4
         Xhp0bzW4iBNJNKubSYKIvKQF4fHmmxcFp7wB7DUb/QwGstlIDotpnWFd/dMRzwostWRM
         stJgOQtaNIXg/qEIoPlxVpOczeRUVOVlZN/kYeANH2JQnfucCSvUlBPBTo+PjtYf4snW
         wMB4T//tE1Y9Ib2SRqVje3O8mC8XQdIrwUsdxMMJnmeJvTeGUtFJMC80I6WCFKRj8kOs
         boQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1798527862; x=1799132662; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pW+u6yr9aYis9YYObfaQtYHmkQFl1+S6TIq8p+xN+QE=;
        b=gzxxFpL985a3QstM8cfmJHkRrrQt1QDYxn1qjmaimovf5uyOpQrcO0GBpmosHIJDkr
         tDfDNh/9tLRxdhw+v2ihURPdV9HoHCs6RsMaozck8m3CcTg3JmhyJUd2gZUgPSTR9a8o
         x7jBugG8DWj1Goe3hswjkmdffOe4k0Nfb4PZw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527862; x=1799132662;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pW+u6yr9aYis9YYObfaQtYHmkQFl1+S6TIq8p+xN+QE=;
        b=u6ZkuINinZYO9kgUUC0nvyGI2vdx5ASJpnQ/MfarHrV4Cw/0YhQECLLsvA+h8cfxl3
         xRhLFEDNn//JPFIbc8fUeyiyd+OTMwmnE909JyByPNFq7ZIvP3LInqjCnC/vuF4Ib1yz
         2J4qz+mc9+bmrZvEhYtB+Y5Lp0Rw3Xm8eAKmPASjbEJapdR25I6Oyh+UkNmo1GenyX6P
         ZbA9P3l+MDBxaGLsKJZnILM6VrMbgXCy2wtkAF8obnFLEScT3Gk1zd5U7YPQdK9WtHhC
         QU5tdDqcfAMX/WQdcxUr/4kwrIVc+SxKwdzjV3i0bqfTkWa+8Fcj4RgML7F472Djlkoo
         mWpw==
X-Forwarded-Encrypted: i=1; AL+hErEh4pIvwW9erfEm0qBj+hAoXHjFsjn1QlcqMM78EFz6jgIhpq+AFrr43Gfr73rvLf/LeDK78wyX04MN2sOYnts0@vger.kernel.org
X-Gm-Message-State: AB4q+uH0JBeuWHnexSf4Q89cWkbHWTqNMQ7jSTX3zAN0CJtTqyUeyLM+
	4klzhQ/jR24yrgeg4mlRSn7Fg1WM0ThQMJojMYLwg7/OPh2gv5stV09hu41Mj4g+TDLgRiOZMya
	OUqdxU3/31F3NV0J1FMnpqwMzki+vEGxFCZMjieet4A==
X-Gm-Gg: AZFdTZepR6DicX4mrdfEx90oJU2MCg+udL7eGui4Q7x76uq1PIOudXxUWdHIPkBp0h+
	bFgRufbouQhlQv1I//b3z5E92gSP9btCKw0lSl4soQp2pjLvGOfSOMse7mbBDkFDWNbuwZKzcUP
	wIJXTVncaT2g09Q3pdt/6VsilJgJV4fHZ5PgL4DYkxYWot6ja3Jl+/mJm0ddMSSqIqCoQ7lhV/5
	+6MphIZYRqZ7giiT4zRrvDCoMc9hxm4UuuzKeUsTX/JKQxt66J8zG9LT0hM7wVhiT5iVXFwnuQj
	2ZiGF1ZN3sA7+0yC2Vf8jjRNFG8oGnfKJth8/p80p892ADMcsQy3K4uj+j/m1PyKbaFbaCgh5Ei
	aWn+yvdvAH1aZRNk1VezSy4B0wT7sst+rZu9pBhri4Olxjwqtd/H2TX8GS7btshtDg6KVXX707V
	82A0mRqq4K6LHD+2s=
X-Received: by 2002:a05:690e:1516:b0:67c:1a7d:d968 with SMTP id
 956f58d0204a3-6820ebde0a5mr7230706d50.92.1798527861734; Mon, 28 Dec 2026
 23:04:21 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <98100168-9756-48F0-B5FD-3138FF852AE0@gmail.com>
 <20261228232159.4725-1-lalitmaganti@gmail.com> <9AB7594E-E96F-408B-856D-75D6570909DD@gmail.com>
In-Reply-To: <9AB7594E-E96F-408B-856D-75D6570909DD@gmail.com>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Mon, 28 Dec 2026 23:04:05 -0800
X-Gm-Features: Aa3M54rHLlcdBW4yJk8dAq4sV8oDUk9gNZZCrxtmaFIxAYQsR1ZEv7qPYYA81Fo
Message-ID: <CA+w=M=Q11iFB2kPJs+Pu1rw7gZmeF8KmZqyKdJuh5zhvV71SdA@mail.gmail.com>
Subject: Re: [PATCH 3/5] perf data: Add --to-pprof conversion support
To: Arnaldo Melo <arnaldo.melo@gmail.com>
Cc: Lalit Maganti <lalitmaganti@gmail.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Namhyung, Arnaldo, Lalit,

Thanks for connecting the threads. A shared protobuf wire writer
sounds like a good approach. Pprof (compact aggregated profile)
and Perfetto (timestamped timeline trace) serve different use
cases, but they can share the low-level encoding code.

I can split out the generic wire writer, keeping gzip separate
as patch 1 so both --to-pprof and Perfetto can use it.

Lalit: pprof is proto3 so my scalar helpers omit zero values; do you
need explicit-zero varint helpers or anything else for Perfetto?

On Lalit's points about perf data convert:
- DWARF callchains: --to-pprof already sets up both DWARF and
  frame-pointer callchains (and tests DWARF unwinding in patch 5/5).
  Sharing that session/callchain setup across converters makes sense.
- Inline frames: --to-pprof disables symbol_conf.inline_name to match
  --to-json today, though making that configurable in perf data convert
  is straightforward if converters want it.
- Symbol/filter options & UI server: --to-pprof currently uses
  --symfs, --time, and --lazy-load-symbols. Porting more perf script
  filters into shared perf data convert infrastructure sounds useful
  as follow-up work, and keeping the local HTTP UI server in a thin
  wrapper (or separate helper) avoids tying conversion to serving.

If this direction sounds good, I can inspect Lalit's encoder needs and
send v2 with the generic protobuf writer split out plus the Sashiko
review fixes, without blocking on porting all perf script filters first.

Thanks,
Alireza
