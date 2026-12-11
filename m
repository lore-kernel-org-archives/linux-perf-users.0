Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001072;
	b=0slotTq21WiK3cRnYSh+2fuKhRz0ryxj0q4hWDNx6dlTC5uWcrHyEMe5sb7JsDWd90Pf
	 2QnQ+Fz2mXOds3gIL42rnvvmn1VaMyxKrNzw8hVBBHYRhcwiTb/7+pN65ndWtZ03u0KIf
	 JJ3VWZcc97IUqtEU8Xfa2xLaqHbs/ZA8p7Yl0dCWpzPxqp962hIRGQwxtUlwhMiY0VROw
	 rcO8GQ+hfIlFyRZZ9yfjGfsIeRMRehim6sb9ew/oVsrWALeFT0TBAoCGfYvJq3/sks0gG
	 idNTEWXrx0NzQUxzMwwtVigfz4cU7BiS8GzEPsHMYSx1kebNJGwWqC4TK/hRAtK9NJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bQHr3Bm45zgvk+erg6vhgeUYCh8vMjdW/ytMkyEGQi0=;
	b=0vOjLcfNl7dT+mKK1ixd07jNpVrrZFwNY1Un/im2eaJ9SVQHoZodpLx8BpYNITCWWHpt
	 IvrfNKTyZFaH+ChC4yTTvdVwsAl1ea+jJqGrlNa59gaGTd/8PIwCWHFwM1k+bCJWr49/3
	 TEqresqi0xGDCtxNGahB1V5HmvPVKUUJQTnZBOVwW7qCS65WlJSv0KiI8r73OxGeWVrS3
	 2gZKID3l0e3hm1sSlqC5AjJgKvWrf+Unh4JE9N2eHqf3Olw2NfBhXRZS2JHRQNbeC/LCu
	 IgRQJegOkU72uPhK2t83d8JsQS/k7k6hZRCyZmlvBPbsFEX5LhraqwbKCPirXwrL1zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oRXbJXIZ;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA00606A327
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 14:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA00606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oRXbJXIZ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso611154f8f.1
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 06:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797001069; x=1797605869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQHr3Bm45zgvk+erg6vhgeUYCh8vMjdW/ytMkyEGQi0=;
        b=oRXbJXIZdmCRQ5Z3dTEixSYTBDJtFixtrnexzQ+/edmgRa6gjczQ3K155LvIIuCM+J
         69u/vNj0+I2CcDNNoAKL/+tRGCRj7buLFNAUYSjZmdUbnKzmA+y+54xQmpst8UrywTLx
         MxJwqNcq9HowdItxONKQzS2BErZvEfdE8bSpEXIkvnn1qv4Ns14EeuZtyc3fuCu0rjG3
         tM6EDXvtlsPjSANu99mZZgYP8ArcPcJPRozGIrblFE8XEdl5NiJVUi8dEcJqRZVeZkpA
         T0wf9l59mLY8xuSO5iPsqW2FI7wcYAMaGrmxYDh0Lbw85SezxC7GdKow4w1q8c11U1Ew
         QvMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001069; x=1797605869;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQHr3Bm45zgvk+erg6vhgeUYCh8vMjdW/ytMkyEGQi0=;
        b=gjUNzRnkUCuPMNpc7q5rAAn6TUQR5xiVSYkPzvA7GIWH5KpHZwr3oXN41zormHcL7c
         7qI9Qx+laVX97uCM7wdvgNfDV5RoMJdzqKUGCPONydDwOO+HmsNZALWVl6jpXzkS09MJ
         hkVUR+EvcRSt60uF2boasYKsJudtoZ4fJ0HqK0rt+bHiLfI5H195sfOQo6IT8jvuXC2e
         ucRIuxhZmVgRoNa6lOLgIrm1NeQucp97E7jkqgoEhgFWTtQYcagolhPXZPvpEbcMAc/f
         hirqa0nHH3OcGZABJuQlE4nUSUSpLZPFzQziO9nzHWVS/4muipRJ4aUVPaYgd0eTN1Y6
         lJbw==
X-Forwarded-Encrypted: i=1; AL+hErEiDM8ckAUJSSyFSPAkbreVKQ9TUZXAIEOdjwTrYnD5lo5roSR4B7rr5diiQzT3Qqxiv+CwMZDp/rFmCsw6ICI6@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ0aW7RX7U+W5U3qkTQt2CD7NQia1aUXGq2XO5mimLkVqJOIwL
	3hyA52CQKNxEgXJmMb3ALI+mzzGeADKzwAYX6NZdvE1th0JnWv5Jfzo4s75/vCP5Qfo=
X-Gm-Gg: AZFdTZfAgMHgmaRjWfRS7U0xFUVoE4jcphcc1TOEYKo8Y8XnaSZwRSA/SdIkbqyJ7wf
	MGllalLlGSo0TTxHnMxSjGjcqTTafPtqsZp9vKKiiNMZsSDVErY+ITqk84gUUmUXW8prASdwdmM
	N3tHMzKG9Il3YMzQkFPZSSBORa+mL5IDjn9uNQvjXNN/xCet+MTAaciE1k2ZvE7eo3h6J4K2Y+V
	+EuN4SNZZTWzCKG1A8IY14IwYeAVSRNhXQKY6Oaz0Vv6aTGwucRDx6wOnyu5JoMoZizmb4v3OuQ
	9hU8McWa/0dl+IVmGNIVtPQbyTC3FsA5kjY+IARUR81j+oKDBKqZAgztb6rMTtBbyoVNhPVrN0Q
	Zcu9Do6gesSuGLBLM1Sztcgx+8GGPskcWeYkaSbe6GQaKeMX+wrLPhWOwtsVnGohQS15APXi0Xp
	yBDVkAsLApOgaFmB0tejLhMRoYtSexi4l26v6/A7Q7lCimcR1taWnnal0iPjiqb21OGtz+9Yb/A
	9U/qbfIdnkDDM6Jra8CsrxlIul2hyb+nHZL+oaTHV9NCdSvjB3AG9n27LlIL8NtnF9maeKIruoU
	Zlgmo0cU5e1WFc/2kcpooBabk3N4nvnT5A==
X-Received: by 2002:a05:6000:2b85:b0:492:b221:ac38 with SMTP id ffacd0b85a97d-4e33d26617dmr3752597f8f.26.1797001069279;
        Fri, 11 Dec 2026 06:57:49 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm6489091f8f.51.2026.12.11.06.57.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:57:48 -0800 (PST)
Message-ID: <44d6eb01-0fee-4f42-a4d3-7d7005bd8a72@linaro.org>
Date: Fri, 11 Dec 2026 14:57:47 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
To: Hans Lin <tsehanlin@google.com>
Cc: Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
References: <20261211035632.2181390-1-tsehanlin@google.com>
 <20261211035632.2181390-2-tsehanlin@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261211035632.2181390-2-tsehanlin@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/12/2026 03:56, Hans Lin wrote:
> In perf_mmap_rb(), event->attr.wakeup_watermark (__u32) is passed
> unvalidated to rb_alloc(), which currently accepts a signed long
> watermark and forwards it to ring_buffer_init().
> 
> On 32-bit kernels, any wakeup_watermark >= 0x80000000 converts to a
> negative long. ring_buffer_init() then computes min(max_size, watermark)
> as a signed comparison, storing a negative value in rb->watermark
> instead of clamping it to max_size.
> 
> Change the watermark parameter of rb_alloc() and ring_buffer_init() (and
> max_size in ring_buffer_init()) to unsigned long, and clamp rb->watermark
> to LONG_MAX as well. This keeps the clamping unsigned and ensures
> rb->watermark is always non-negative (<= min(max_size, LONG_MAX)) on
> both 32-bit and 64-bit kernels.
> 
> Analysis and this changelog were prepared with assistance from an AI
> coding assistant (Google Gemini).
> 
> Fixes: d57e34fdd60b ("perf: Simplify the ring-buffer logic: make perf_buffer_alloc() do everything needed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hans Lin <tsehanlin@google.com>
> ---
>   kernel/events/internal.h    |  2 +-
>   kernel/events/ring_buffer.c | 13 ++++++++-----
>   2 files changed, 9 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/events/internal.h b/kernel/events/internal.h
> index c03c4f2eea57..e9bddd0fea11 100644
> --- a/kernel/events/internal.h
> +++ b/kernel/events/internal.h
> @@ -80,7 +80,7 @@ static inline void rb_toggle_paused(struct perf_buffer *rb, bool pause)
>   }
>   
>   extern struct perf_buffer *
> -rb_alloc(int nr_pages, long watermark, int cpu, int flags);
> +rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags);
>   extern void perf_event_wakeup(struct perf_event *event);
>   extern int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
>   			pgoff_t pgoff, int nr_pages, long watermark, int flags);
> diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
> index 95f4fbdfd276..39448cdf758c 100644
> --- a/kernel/events/ring_buffer.c
> +++ b/kernel/events/ring_buffer.c
> @@ -311,12 +311,13 @@ void perf_output_end(struct perf_output_handle *handle)
>   }
>   
>   static void
> -ring_buffer_init(struct perf_buffer *rb, long watermark, int flags)
> +ring_buffer_init(struct perf_buffer *rb, unsigned long watermark, int flags)
>   {
> -	long max_size = perf_data_size(rb);
> +	unsigned long max_size = perf_data_size(rb);
>   
>   	if (watermark)
> -		rb->watermark = min(max_size, watermark);
> +		rb->watermark = min3(max_size, watermark,
> +				     (unsigned long)LONG_MAX);

Isn't there the same issue for aux_watermark? Probably makes sense to 
fix both at the same time. But for this patch:

Reviewed-by: James Clark <james.clark@linaro.org>

