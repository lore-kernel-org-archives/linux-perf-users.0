Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216913;
	b=XQhFzqbHJiFbp17oqnl1Hc0ai/8dVb2GiBxEYn8KZlueybVkmHvPvFUq5cYgw/1JG7dC
	 n7qznegKaiVix6BuHyZT4j7ntw88BgblqKB4p79DhI3jsE0PteEyXr2pzZ8Iq0Eg2QVua
	 D9P3xH1RzdPNmhe/XOSRu33Dk/UwamcO5ODuwRCFwxCTe2KMQMRyup98wVsMjFIEe/4o5
	 I748VQBoT8jjhuzYLgFZC+QChDnBjBb3k2RWpFWpMNZ3Oztk/Vt6WDivNjSnqYYMXdjDY
	 tq8wmzXKt1U7zEkJue7Zv8pjug+Z5cvFRmwHFoWTCYgKBkPxf3e+2dinMGEf+/IbTfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hRhCIo4bjhPAkzHYzKNlWwmLKHH4+HUIIGpmvJyg6+8=;
	b=uE2NhcVxV7MQaVJRMZor8NuwBaSx+gwW6zNWbV4oWL6+iZO0M0ExEzlysKkaZKxZmI/T
	 w1Lh4X2C+GUdyW9wgtFntORrkOyCrwACyVbFbK2lq5VVI4x59PmGbS02nAcawgdP8TJXu
	 cVXW41FOXdS9cSCjqCgrOl1HE1VC9BxoQgdXl8Q6xzohWqMsoj+COpCrt2A1ocNkHqDRE
	 alekO9L20DWSN7vJmLkue9q1FhI59dALbOaAGYLLavZl34NckYC7Y4yI54y/V8hejA/YB
	 Fmnkmj6MJEHQ3KylIjwzMIFnM4/FfCCByVggFB08BodDsJLjdRKsm91fBSsuQvlr1iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="O6l0B/ci";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB08606A334
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 02:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB08606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O6l0B/ci
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so1324265fac.3
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 18:55:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797216912; cv=none;
        d=google.com; s=arc-20260327;
        b=QZ5oVgJYohjd/jKXFrBBuWrAM9p+QtU8WkWblkWyiJPU11EGB77xKwZZKPIokyNLwo
         59Zp443IiqFQyZGVFGWGwTFMkntgBqf9vqa+X7zNd0AE89m2t0MHJ9g4LVX1AItNmqQA
         aioLOkEgv4XGTSgarCjmJw7dyvBCSAw1RMPAu0zb9Q6eN+DDjXCSthGvycwhePIWDOma
         HWdZHW76aBxjZffIKX3RN+2sTQUlXaxtIob0lqLUG47O167xrYmytf1D/bZqq58RR08M
         pzWjCIJP+aYoUuMJSeF3maQizr3hyZN8Qu57WUQ/aNGzbCroVkRy42bhJxrGwEa4gpl9
         nwVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=hRhCIo4bjhPAkzHYzKNlWwmLKHH4+HUIIGpmvJyg6+8=;
        fh=urnT++3ZXI1RH79e9BKHugPXnzvkeQBSmmIMOqlCTCE=;
        b=FfvMX2mJDSzR55oeaPJt+98kuf/tIXWLgGm5HJR09fcE+CwVgTevmvZ50OLCBX8pyc
         ewWyLRzKOUTmNtsqrDm3YtHYLEpUAWQxu7u27h/4mQu633UnaobkoUD7REzm2AufIbC8
         1tFiv34HlCm/XVurA0cGSYZnnLpGHz6wt6Lsd564hvqOwVzIDKUoYMGQmJY966vjLNJB
         i1GrJWW3yazUarVWPhIS0F+IzSsNcOf0Qe92/HfgNhI/gDbcnvChO1gKtAzOyjWCnltS
         VuChRVj/nhQ+VkZxd6B1lrgxUR3evxYMLYblxSo73Q5jdLiGmLxFcixrn3NvR+Efxl3F
         dIWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797216912; x=1797821712; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRhCIo4bjhPAkzHYzKNlWwmLKHH4+HUIIGpmvJyg6+8=;
        b=O6l0B/ciYcADHjMDh5j1HhW3TV/T9ITgDA7qTpz0DPA3zLo8jixcC20izHSCPps65B
         qUuGdx3+ViGeRq4hFzmc/eDe0kFzskG63xituVUjv3l+XhwJsOXuoguqiuX70NtabMhW
         4wTig5siE9OKmJh7Mnxpb9cbaGZEt7WUMKSHEW3HHTyGmaEZsPE8lpMm3XizLDCe40IP
         M+lu5g5WxU/mYSJH68gbTpiIKkSnLjuhMlkQyDw+4PwArgFjZ0JW3a9OmKiAGFHHdgRy
         nBJ5lwySFlwsqhkVNj12jw9+yDp3snfAnofxmh6amn/pNRgtFKm6AfP7jhSY44AruJml
         NULQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797216912; x=1797821712;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hRhCIo4bjhPAkzHYzKNlWwmLKHH4+HUIIGpmvJyg6+8=;
        b=DAZXkvjPwyu5TzLQI0tfrQabkVWXXQCdcU7yFdZh/Y0NKLKUjoAFuhScmqE/Ot3Iwe
         Vm4d56p+LP6v1sgkhUNv3VNgJcjOj2R2C/r9zbanLJiAlkrwLKeurBsa1rDna0fvED1G
         yhwFKwBRF5COvu8C/a0c7LtSuOLmbI4IxgQbIfQooHLX9w9oNYIMyFJ4m58XdBo2SUwK
         fQRSHv5mHOZfdU3nymJZdkgLLgJA+I2OKH7bBsdXXTtFljCekF9bx+iewpXKQbMr+gKm
         XJ42+aqLMWtadwO6s62HLTBHjaLV9wJWeoaFBywGyp8ss5J76PTrA23oaAf9Y4Sd6VoG
         Afgg==
X-Forwarded-Encrypted: i=1; AL+hErEcIMHvKVWXmep/ZvwUhdvGwbD6J+0XIARbgFBN1pC/+n7JJglRlqIhluPi/C3kvSeKlHBGoZHxeaeRdc9GCYe/@vger.kernel.org
X-Gm-Message-State: APuU4Z+8OnF9j0k0mdndok7+x5gBt98OcQ1VIz9Sgz14xkuMZQBgImvH
	g1LkgYSGE9sR8upzsMcQt81bKLF1qzva9g4AZqt9WneJrc9tCzwn1xTZcuiZeDb21cU47t5LxJ1
	hWxV8jHjU8uFLDqTsPpSNHnNDHyiBYNep23d+Ft+V
X-Gm-Gg: AZFdTZdfrf3hYRhui3OHKphJgm24ZTBj3QfbsB2O+nM0XCYG7/utstXNYlLt/41ZMXU
	vW8SLaU5j6K860+Pl7gAG+gCmgZVfUMJ3IQeSfJ1+DnJYc9Flem6rJnoO3T0uYNvZkLNu8alYld
	zH/47bKZL0fnJ4PD6ArlC20MEE++nOwAkdjpcd3iarW2AZzSSBnFlBK2FGtknoIpJyUteOEA2yU
	jEZ/0Y5/phqAaatOBRCDy6KBZiu+xgot3zIE7abQdaM/bj58j0VLfHpaY/vL8QNGN603sRV8SPc
	t+nqslbxhj6sx18s7C5TJrYA3eZLJTgYiFHdkjLvAg5lXRji4mQB7OdfVFiK/H4fOBo8Q+gjRyx
	LSuXR36JHh0PvIE0Pytnmk5KfNLpeeoVtfR5FJ4k7M5CtlMyb2lXgIyAQWiIFUPtm1l2gjGHZfV
	lxWz9A3hN4BA==
X-Received: by 2002:a05:6870:1613:b0:4a8:b8ac:a718 with SMTP id
 586e51a60fabf-4fef5c43586mr5067733fac.54.1797216911490; Sun, 13 Dec 2026
 18:55:11 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 21:55:10 -0500
In-Reply-To: <44d6eb01-0fee-4f42-a4d3-7d7005bd8a72@linaro.org>
References: <20261211035632.2181390-1-tsehanlin@google.com>
 <20261211035632.2181390-2-tsehanlin@google.com> <44d6eb01-0fee-4f42-a4d3-7d7005bd8a72@linaro.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hans Lin <tsehanlin@google.com>
Date: Sun, 13 Dec 2026 21:55:10 -0500
X-Gm-Features: Aa3M54oRyJp1brKowvnOSRPqUNRfLRxNBv-r6Fi5viOm8ibCq4uPm5pf5_fuZYo
Message-ID: <CACwAPhMtHifFHjWBLbR=U-SnSd+U+PDJiFRbZGQUXO0pJm3f-g@mail.gmail.com>
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
To: James Clark <james.clark@linaro.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 14:57:47 +0000
James Clark <james.clark@linaro.org> wrote:

> Isn't there the same issue for aux_watermark? Probably makes sense to
> fix both at the same time. But for this patch:
>
> Reviewed-by: James Clark <james.clark@linaro.org>

Thanks for the review and the Reviewed-by!

You're right: aux_watermark has the same 32-bit sign issue in
rb_alloc_aux() (where a large __u32 turns negative and feeds a negative
divisor into rounddown(rb->aux_head, rb->aux_watermark) in
rb_need_aux_wakeup()). Since it fixes a different commit (1a5941312414),
I plan to add it as a companion patch in v2:

  int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
                   pgoff_t pgoff, int nr_pages, unsigned long watermark,
                   int flags)
  ...
  if (!overwrite) {
          unsigned long max_size = (unsigned long)nr_pages << PAGE_SHIFT;

          if (!watermark)
                  watermark = min(U32_MAX, max_size / 2);

          watermark = min3(max_size, watermark, LONG_MAX / 2);
          max_order = get_order(watermark);
  }

For Patch 1 itself, besides dropping the redundant (unsigned long)
cast that David flagged, I am updating the upper clamp to LONG_MAX / 2
(to keep strict signed '>' safe on 32-bit 2 GiB buffers) and switching
the Fixes: tag to 2667de81f325 ("perf_counter: Allow for a wakeup
watermark"). Please let me know if your Reviewed-by still stands for v2.

I'll wait a day or two for any further feedback before sending v2.

Thanks,
Hans
