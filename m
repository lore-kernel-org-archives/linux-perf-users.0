Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781031;
	b=kwjQMNZftUC7bM1D5Vi94U+43Hjym8xGjO8y8kM6qr87FBHXaUbtSgeGcmctQQbibipQ
	 JyJKLVO3JuJEWQCPY180mB2g9yq1JDYCowa9D1utmzQwpvI6iOy4DRGFsc7IsOzo2OeGg
	 DOLH+i0PS0vUvvMpTZ1qB0Kcf4NjjghCGgN4I/xmYd6Rzo69P180ifhpK2w/vN+UT6Avf
	 7Wf9W0oFb1S8nV1kwZZHWCjfc80VGbc0IakwtOfvCfgldYCEWEEldU52OGGW0diisUkou
	 xhTL04p7P4Lsk4ZlgR/BA2qjdF6M1GMLBBqo9HiTCHhhh4k1/T7cbEARyXTvoKLqDFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Z2+wV/LKdWwcNK1BuJHC2j3SL6wafkt77SVhDtE8FQ0=;
	b=OlMjt8tvD+kUpw/MKsOv9GtvxzFsxcjDt/BsuhsB6LztrLPdMTdeODT3LSMc/cCnjMBh
	 MzHLE5EbZOj9xenBoWGSWWImMYE9V0WCO4GjRs43MdrWDTqBssSK/9O6zi0TahaW3IdR5
	 47LNjKHHgcHLaRotToZvIHPXJfpCZnIuWchgAEqm6OKkT+7TyepmVMKJUD+6B5gwqAqxK
	 e9/tJxQOZovA77QvS2UFm+jcrpu+8eocMEHSiP+J5F0Fqkxd5GnlSfJ+lZhErraZ+R7KW
	 DYgYaO0nkyJBzDQ+ecyR9ZPcGz/fx0JV3EQOy6Ni9UVefpW1H/IEitgc7ZnmXrSzr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHPWWLqJ;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0AE3606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 01:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0AE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHPWWLqJ
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso226908a91.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 17:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796781030; x=1797385830; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z2+wV/LKdWwcNK1BuJHC2j3SL6wafkt77SVhDtE8FQ0=;
        b=JHPWWLqJ2Wh1waxG3CjaK889oJCDCsGczT2eRHmGlTA3yxOCUPHOdq9Qb2x2zRZjv7
         U6qLkyPlM2EukLSOm7IJGJ6gLSKpsLgW3kKMnIdjTm+4zZeaMhhDRn8/lQ7bsYXfTizC
         djtWrlhpnW8Du18B6RLWKrkmWPn7T4VQBSrwXkAajg0CJAxYlizeo4+AoT5IfHhNGbuh
         gpi9a0WtjzftpLMcgqynHXb82lTHsBraTeK0SaeDpOOBtvRayxYp0Zje0RN7YjAlx/RM
         sneMRxjFsh8sjLWNFrCSBBDIwpzyCw2n5cKVfBPLFPgXxNVk5i8hgQ/bHv2MW70MLsXq
         tzDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781030; x=1797385830;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2+wV/LKdWwcNK1BuJHC2j3SL6wafkt77SVhDtE8FQ0=;
        b=us1h/1pmdBvu3ls2dmxcCy0Qtwp3AnZzGXw2/PuuxJPtAU2hi14pLSyPzRISELF3Hx
         JQrht+J1f8jwQI6sIBT73dbiLlDF7KxUgt/A+6mWnJatCNRTVJT8FYjpekLd9Py4t+oc
         tLCyU0cTOXn52JjEqsV0s/uKq4qO0dXydrRWwA7QClzRw8nj+cl1qsfUkG0fsteqpy5J
         KSXWuPzWV6JcTeXch3d0OwjJOO438FwEPJlImT8QW4GXbt2secLSzp+KgYli4yFIDDX/
         SJjeAvoMDtppQ8fmIDxnf8N++gDX4cf/hhBt26d4us9lRy1Omy+w2NpVg52M/KT6ie5k
         3Axw==
X-Forwarded-Encrypted: i=1; AL+hErHegVnD6fyW6GS/XVCsCVPWg4GY5zWg2tDy5N+xjVRemeEU20oKcz8/gBd9b71AHnH+VQLPvi9o3g37F4hL62bs@vger.kernel.org
X-Gm-Message-State: AB4q+uHB7ZwsAPNUFwjYC+lieC95MLeUZR7B/sFyRcsea1da0qn1zjaY
	OHWB9tzdW8bp4ztFkJfYbXaLbMIYvpFJVs9TWeMdb+WT3+74abUGxA/+
X-Gm-Gg: AZFdTZcq17tk4bFpMaFbI0gF5lmbJ8LoME3Z8MYsr5SMHfVJBq7PthDnhV3kgQbmaso
	QtEWGFMtHyYzuIg5DJHOI7RC058HXmthbXKaGsePV7+hGxlSs2jFDF3jf6OqNnMAf0+xBi1nDdz
	1WqNeirmufPgjrUQqD6rTjPgSjw+eAC6042+cC/rkFesNRn3b7diukvsNVNxnGbk40iag/wMNVu
	07BKbrZAU9vSWh1SpAIUJ4LJyyk4JcpJj3VoEDHD9OdxYm1zjQALPcjHgp+2eC6tYaZKdhPJBWa
	TVBcWgqS0qJrD5cKzb49nblVXX8OoEdXnd8WthAahQOC46Lf9wR7woI7Bn2fGZpo6/I5qip0szK
	ZenDzObQG2J0t5W+d1+PN2PFo5o4+sCCDgSFzP8QJ5nmdjjX/NE00VtdVXM0iAdDftxwWjhukgE
	lUiSz74kT0ldz2H8vr+cajBBFfAge8eWgaxxGYcSCXWz34Y5r6AHGBrKmCwO3eEaLrIwpsN6YOO
	4VWscc8i8mLTOlXv8rq9HnvlHTd/NqqrawQv5U9q5wk2bhK/YTWsIPFyjMiibtmVb8dUavR++TJ
	3PWTt03MGHsus30V3yBcTW6xo8WcMlMALpoHTJUtiSQgxgenpQ==
X-Received: by 2002:a17:90b:3901:b0:3b3:7759:d2da with SMTP id 98e67ed59e1d1-3b86f177cd9mr1527638a91.5.1796781030182;
        Tue, 08 Dec 2026 17:50:30 -0800 (PST)
Received: from [127.0.1.1] ([79.176.85.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8703a6403sm1400366a91.1.2026.12.08.17.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:50:29 -0800 (PST)
From: vineash <vineash30640@gmail.com>
To: peterz@infradead.org
Cc: mingo@redhat.com, acme@kernel.org, namhyung@kernel.org,
 kan.liang@linux.intel.com, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, james.clark@linaro.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 zhaogongyi@bytedance.com
Subject: Re: [PATCH v2] perf/core: Fix double put of the system-wide
 perf_ctx_data reference
Date: Wed, 09 Dec 2026 09:48:52 +0800
Message-ID: <179678093242.1627442.12949499853244983099@gmail.com>
In-Reply-To: <20261208112805.GV2668564@noisy.programming.kicks-ass.net>
References: <179139291278.1120510.13167877618594247003@gmail.com>
 <20261208112805.GV2668564@noisy.programming.kicks-ass.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 12:28:05PM +0100, Peter Zijlstra wrote:
> Does that work?
>
> https://patch.msgid.link/20261208093645.GT2668564%40noisy.programming.kicks-ass.net

Yes, it works. I tested it on next-20261207 in a 4-vCPU QEMU guest with
KASAN, using two reproducers: the syzkaller reproducer that found the
bug, and a minimal one that triggers it as an unprivileged user.

Without your patch, 2 of 3 runs hit the refcount underflow, after about
6 and 8 minutes. With your patch, 9 runs, about 2 hours in total, showed
no refcount warning and no KASAN report. A kmemleak scan after a
10-minute run of the unprivileged reproducer also found no leaks.

Your patch is also much simpler than mine. Please take yours and drop
my v2.

Tested-by: vineash <vineash30640@gmail.com>
