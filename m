Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761950;
	b=SRJ2L5lVWGFfhKuvQZm1ctTb9dIQgDISqf6ETWV7c16DgU8o714+GuKTKRkuyTSxxEr3
	 6YzsprtgChtHsYN8QoxkRDaYylgfIUutq1AlbY89coS4hpPCo0H95wSIRUS8EO0/R1PfV
	 YrbVdN2M41W0TGEw1oOvh+3O06QY0i7xwBEEBpNeaM+r7J765mgA8X76CwI+88jEsSDV9
	 CUFxs3tDnHNiiaR9V2oZuc+uR+DXEKt4qvFvuMzQ9jZf3JwKGxnXc8mfwSHWzbnZMZRVM
	 qOcUG3zfbCxnFHXecTjAEFWxXQqEROQayzScMb/1XhbXSHcPkk6cA/hiBqof+ip10tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=y+FrMOsdsY+dl5IWv8fuD9zlQTRq0tX6IhctwuaZ0Ys=;
	b=G1quqU5lkaZMSzgVEhWcKRKvI2EvcV/aSjR2VNBTNCivRnGnBqmsg30fGHHu8HmoJj4+
	 O1F4Dk3HjWzNoGsVblRTWbskOVFXOtAVP1cg2ZblJBI1LKCTAu+AlN8nxxEVLN8/XnwX1
	 6MFhKCFTNOVGoU68GNLpmnS0iVo0rPFvh8oeIKt/p+IjVHMu5AQ0c0MvkDuaj8QFYSM0x
	 uahkrB3ORIVC8iCMb8Ut7Q9xa8L9vGNjOxlcIgpG0JNq53l1GRdWI8NMoTqgm5SjlbTWk
	 HML1l3UICaQNQ2l1u+XgP3C1OhA5RRQa5YH+qFBduGoM1a+yx73KDAGT09FKnRIrv7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uber.com;
	spf=fail smtp.mailfrom=uber.com;
	dkim=pass header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=Cm47mo4O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B40606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B40606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=uber.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=uber.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uber.com header.i=@uber.com header.a=rsa-sha256 header.s=google header.b=Cm47mo4O
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4f4095a7aso3090637b3.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:32:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796761949; cv=none;
        d=google.com; s=arc-20260327;
        b=Qz3wrvWRc1WUSfCHexep6KPAMX53SIgpdzusDQ4VCCnHNS3HEy17kI6FDA5aF9Mli8
         uZmqkmatE8tyVJq7B0GOdA2qRsu7wgn3XQwdLuKcORJ92mMvKQvWRhXQoeAblXm2Fwzy
         Y5E3tbEbHURYZxYILhl09URajoXzR/1Srx3Mzi5anuupCg7Yfomgz/aLlMAliO/OKSbn
         +pWKXxT11v3xy6HbKYkni0ymEMMuIXqjCH+8iL+WPFWqOQOYRhyszVs1h+GcD9XHkzGo
         cpqmgHNmNKGvTD4YUA1lp/1Gc2/WX5wmVDV8ITrJQo/gIIyfquYvNm3WF5b5SnS7wE9J
         bufQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y+FrMOsdsY+dl5IWv8fuD9zlQTRq0tX6IhctwuaZ0Ys=;
        fh=ZmIuwcBQm1/XfhkuYPJX0jmxtvNbk+L7NdfO+f3BEOk=;
        b=LmPsQdJSxMiCOP6ssfnGpf9vAsZ9eFHbtNRpVbUGc/Bb91YSf9VYti1zrThUitweuU
         f4YWmQjGOs2eTOWaIFpIGqcfVRr1VH5kxztwhNCl1vTgtqt03V36Ne0bGbSkyBXOrMzq
         o0b3Aqb0sZB8kpOGcNpDKZCuhDf+PY9At3tS3veJn1LMkis0sjOkx2423jKAkHQNFLnl
         dsJWTAjU/0ejpR/FifCGtBZxs6lNIs5fuAb9V3O2ipqVGyos3y42/mTmMPEDQQgcNkZG
         rG4ejyl2a5xoHoeOTMuysQ6lGM6YLokZUV47sn7BsBiKCDqPaZMZ19CQh4TlS315T5O9
         D6MA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uber.com; s=google; t=1796761949; x=1797366749; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+FrMOsdsY+dl5IWv8fuD9zlQTRq0tX6IhctwuaZ0Ys=;
        b=Cm47mo4OyaQwoXIsgBCYD+VgVYk6woVpKVgUSD2KsNcSHAAFFkbRqjxMtCa4zGoi0i
         D66tlpjiaq7quZNHSBG8cWnC0KDET85HPjpqta3PZ0/UzQp1LoC5D9IQXBFhsrNyD+7E
         9h+Ph5WvjQ/rD7/XJv/8voHHGhI+DR1FrJS0A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761949; x=1797366749;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y+FrMOsdsY+dl5IWv8fuD9zlQTRq0tX6IhctwuaZ0Ys=;
        b=KlCwrZ1qWC10yUbs6zUXrh94FCMH5FfDrVJJdoMMdSqrXMjyk9sDTrYh3RfFZznTUd
         6X1xAn3FpRbUPFNAjlmuC/jnC7UPnP+9xW89IbbPzhFhVZ7ouTnP2UCpyHBf6axEx8/X
         4KBF76WBoxqjYlin6iGz44SXnj3naseh7Q1KqFLSOvn9iU8Oka8UTIeRTIl9nn/hTYqa
         lcXJXs4Equa0iYNQYUz+Co1V7n9GPAklazo51/4exCr+bvIgQGeCCKxdSBocS/aBG6E2
         1Yz+yQyMw699HblAjfE8vw/JYJmaIknGwAVTGVwQcVra26l9K+I/TMwTddkt6h9/E5te
         Rl+A==
X-Forwarded-Encrypted: i=1; AL+hErHHZWIPYD5+7IcBEBUVdZNyjG30GuOc63eFtmdHguDRnn6OJ7mAbY9Q1qStike7u6r1mCKF9p5YIll+g4dpM8/4@vger.kernel.org
X-Gm-Message-State: AB4q+uHPaeFa25YaiBd5ire2/v1ufS8gvNt1rtEqP6tfEbuX713N5j6s
	Y19XoJHmfHmU6ss3s2fQRMBjPPw01dUYisuUkvKCI+sbD4zzHR34els9Dop6DM74d1Lzw19guMA
	9bIUJNTJtLGf3pJib1RzV8JSZIC997rXO3VyOw5zwlA==
X-Gm-Gg: AZFdTZccEDdEWgNa8K//lqTRVVPL2FLBzExWjK2q3ha+p+0LWA0Fgyjvb+IEXfu1+3v
	fmqi9FiO67o7zpsLUZAtyuY2S4uzUDAiyJtREE4JmjT2kKqsnD+tYCOZaRCVsPElN+rq9kO1YYy
	tLygU5/pWRgEPo23tccTRIGOBO4Q8Z3XpRLOvv7TfKbYKXf1dlPOgSRqXyY4MYCThffO66vaNHS
	woGKHICAYQ7r0rFvA/uH/+ISdhoKC1GAr46mLcHCIyC5/R1qyE65OVxlHBjZRi/q+/tjmczslfT
	Qq6zQ96d/r/IY/xHI2KHWnWkCjqgbGGHOF7J6CmkKGjM3mEBL0JgzJjjbu6ivC93ZUBVyWdOmF2
	9rfbPUUdWyTLBcuEwU4o0wFDd/RyxGW1ZKyc0R7qYXMok+nfCcU1648gx9MHmuoW5TV2SBA==
X-Received: by 2002:a05:690e:150e:b0:67e:d3bd:d2a3 with SMTP id
 956f58d0204a3-6802db58a16mr100611d50.84.1796761948382; Tue, 08 Dec 2026
 12:32:28 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206224731.3306351-1-namhyung@kernel.org> <20261206224731.3306351-22-namhyung@kernel.org>
In-Reply-To: <20261206224731.3306351-22-namhyung@kernel.org>
From: Alireza Haghdoost <haghdoost@uber.com>
Date: Tue, 8 Dec 2026 12:32:11 -0800
X-Gm-Features: Aa3M54qAjANTRXIEkgNrk-xiCBd-MB_kol6vOzsl7gQoAJ_JZDJq6l6fsDAbrTs
Message-ID: <CA+w=M=Tu6TSqvQfGWqNGoDPVBY-xbet8r0Pc2AJcc+QHKKxhdQ@mail.gmail.com>
Subject: Re: [PATCH v1 21/21] perf test: Add lazy symbol DSO data cache test
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim wrote:
> + /* Name 2 is in the same cached page and resolves even after unlink. */
> + unlink(f.path);

The fd stays open after unlink(), so an uncached pread() would still
read name 2. That doesn't tell us whether the read came from the cache.
I'd use truncate(f.path, 0). The open fd sees the truncation, so name 2
can only come from the cached page. Closing the fd first won't work:
close_entry_fd() resets file_size and the next lookup reopens.

If you go with direct pread() as I suggested on 20/21, this check
changes anyway.

Thanks
Alireza
