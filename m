Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480519;
	b=EWsxZH6hSZtrDkUvURpcS0fznC/N0pT2hwaQ/iyAna2TWcO6zyYikahabtA1LNci0FyP
	 STfESyzdhPoqTAQGSu0Q9My9y99/qi49lE7J/K/VN4KqInhVvwPpRrUCz9sqzqMfx3y2+
	 9Vko64NgYCg88Nzh9QnRkSufuEyYGzvXVu7fMCHY/pTS5eQ1RfYB6wnOhfD695LfQf64o
	 Z7BH2PDD+NRHQdjvNK4w8fjKglz4oA7n7+QP5hjjKJZg3zfwHTtjTIyltCnArXV7ywWO0
	 mD7U8SprH4wIYz0AybMt9YSshgX5UmFGHg8psJ88KG6G5FtkOgj4tlqBz3egBDTsmUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4plb+CBzloSqVQwNzGnr7UMrTNezOW22EK3b8abYqc8=;
	b=IE0OjzJKLcN44d7/hdzDcZ5jUun6SgQw7EjCvUmwYzl+1VF6567/aOsIzYpePjrbxfw4
	 LdSjgR2YyySg8TJb8q/FZxiv/rSBJJg1Fh9hLy5IeZMMzsH2/LsrHWXwwKFnzrtqYE2ao
	 lAETCrqGeO1Ck+562qFLiIvXTkefvzR/+z82pSVG/MsiBpN70gvHUW5BSb3zSbbOjoROD
	 vDhlmnm4atLkUF3U33sefZu8kJNZlvif4mQdcqT9wrg7nQCzUGSesLZqtzgcGUiJOlT6i
	 GoM4GdfoLGX8wCOOaCxQ1Vb54MYCeTsvlzhWfAGy57dZNhiIwqnfzA7Casdz4iJ5X5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeiKpsp5;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0076D606A320
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 04:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0076D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeiKpsp5
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d60183f9so246621c88.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 20:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480518; x=1798085318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4plb+CBzloSqVQwNzGnr7UMrTNezOW22EK3b8abYqc8=;
        b=BeiKpsp5HSauGM6h7gGuLaMZsiI+Tf0VseqVgBCywc6+XZTUCEgEvTzDfIExAxKO6K
         eyWWd5alAJ3JaQ49MtIVDsPnnZsEXYfodiBxBwEh71JR9tjBPfe873sQIeCEQMTdID5P
         4R6sckbbamJWu93akH+TdLQXSB0OcwxUrI9vtkbFdNTBe3SyJ5jtODup+3ajjbnnxpDs
         Cuc6eilDO7cZShFT/rABbdxkXya5dn0Fa0k1BK7toCYBbCpWL9UBe/5cUjyPEXLdIl2X
         BoQDoqBdHQ0d8uCyk1aVVqRHd6//unO3xpwVQeiV7lu/b7DJbDKgdt7cOhYJOkIXDwsq
         YebA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480518; x=1798085318;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4plb+CBzloSqVQwNzGnr7UMrTNezOW22EK3b8abYqc8=;
        b=WiHL0bjFOj79bZug+gC0gcgfId07ZQNwD/HjxpDGhGhNwX/VOqmUdHVHhnCUeBDEIP
         IdH+1e8TjZHKT7ercF/Dhcjo4oRiXoguNN+vReE/YRGLQjdf92RtiIB7D653JCzNjcvL
         wDdM6YZqR9uq1vR0/zzVLOYCS+HOgE1xSutfnhbWWR6vlo380HK4ms+qt2T4UuUKobLB
         3cuYx4KaDk7Gx73fTFLLTJetyk/MIAzRw2avwl1prlm3hL/J1iosK52TeRYC0Qo5YpXY
         H2hFCybskdWan5XWIE3CCwKT9lFvIsC7R0RzNje3Q8ieAHl60z5Ok7FSgUzzcprzOIUl
         wKZw==
X-Forwarded-Encrypted: i=1; AL+hErFhyOGvLtqW2BmTnVDFAqxLjXP97PR2M8XsSHLg2kTyqjAsDOu+QlUNRNn972y0WYGmioyXalSFKZhx+yBdcQNQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEpAYDEJEtPu4U7DiB9wODrafV1kYdkQDIQ0AoG4FKXhuAN+7Li
	5BUyT5T5vZvqH3D8JLcq0cmChQyJHMbmP52WrIEon5Tgd41PC5CmXYms
X-Gm-Gg: AZFdTZdJcFERIW+h9HMWjRD2dRMBPUROjpldr1u4oFmgn4/mBmC9M5oGXGw1qI16CL9
	9I7929iV6uF0aTqQn0FEPFDXOi/fXs7saCLBvzSwNDpkDEM+g5mVFphK+zi0Ln4I+FB9+cZQzDt
	NYPYn0XeUfdkZJ0d9VH+ES1APigTjRHWKoe2PfBP8VDogGPbEVjca36Olq09ofD7ImhOUqb4ljj
	1HSfRxlhqtiGiOUygtehY9K0PRqvbDw26V4Qol6npN44ZILt8xnHHojjMhtMV35bV92kCtvh+FY
	fnYR428/RNg36dGSMBWCbI+QcpkyYA5kzf5DLoJN65g9Wok8wpNTxGQad1T2qY57geTRFoS0UxB
	EZWd56WTxTtfDxTWe76na/Ud3m/u/3a3216tI8Dx6HhN3CfrByamkaEwySHPcHI04fAwt6lG35W
	1GRm+msuDuQu8byKRL2oZQD5mLGz6XrSnsay2f/0f3FP5wB03h3sU/5tgKXRd1SKGe6ukjKaPht
	+lXcPC27tARqs2G/y1Yrs74BW0YvX18FfS7f7wVn6mpeHw2d/kikDGDvu4LvQhath/Cgg0JCb8+
	d6h2M9RO2f2zP8nH3lcfMYPux8aArdbKUDNONiBb1/VVABNcqEtbRZR8Sm1N+PxCmdIxIQtjrgk
	zILwI+iCMdnUz6DpNoq/AXVFqpEXz604X+QqVZYYJVb6f0A==
X-Received: by 2002:a05:7022:b188:20b0:1b6:1eb8:cba6 with SMTP id a92af1059eb24-1bc086fd46cmr514789c88.15.1797480517974;
        Wed, 16 Dec 2026 20:08:37 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm14807371c88.3.2026.12.16.20.08.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:08:37 -0800 (PST)
Message-ID: <98e7beaf-9bd2-4127-b015-3d96731fc71a@gmail.com>
Date: Wed, 16 Dec 2026 20:08:36 -0800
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
Subject: Re: [PATCH v3 0/3] MIPS: SiByte: Add HW PMU support
To: linux-mips@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Thomas Gleixner <tglx@kernel.org>,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 open list <linux-kernel@vger.kernel.org>,
 "open list:PERFORMANCE EVENTS SUBSYSTEM" <linux-perf-users@vger.kernel.org>,
 "Maciej W. Rozycki" <macro@orcam.me.uk>
References: <20261116173843.911523-1-f.fainelli@gmail.com>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261116173843.911523-1-f.fainelli@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 11/16/2026 9:38 AM, Florian Fainelli wrote:
> This patch series resurrects the SiByte HW PMU support which used to be
> supported with oprofile but was later removed.
> 
> Changes in v3:
> 
> - Use boot_cpu_type() when identifying the SB1/SB1A PMU instead of
>    current_cpu_type(), avoiding a preemptible-context processor ID lookup.
> 
> Changes in v2:
> 
> • Preserve usercopy fault state during callchain unwinding. Save and
>    restore current->thread.cp0_baduaddr so faulting unwinder reads cannot
>    corrupt an interrupted usercopy’s recovery
> 
> • Balance PMU event initialization cleanup. Release resources exactly
>    once on initialization failure and install the destroy callback only on
>    success. Also check event type before rejecting unsupported attributes,
>    allowing unrelated events to fall back to another PMU
> 
> • Keep disabled PMU interrupts masked after EOI. Add an SB1 IRQ flow
>    wrapper that reapplies the mask when interrupt work disables the last
>    event; the generic CPU IRQ EOI would otherwise unmask IP7 again
> 
> • Fix a documentation heading underline in sb1-pmu.rst (Randy, sashiko)

Ping? Does this look good enough to be applied through the MIPS tree? 
Thanks!

> 
> Florian Fainelli (3):
>    MIPS: SiByte: Wire up the CPU interrupt controller
>    MIPS: perf: Add SB1 userspace callchain unwinding
>    MIPS: perf: Add SB1 and SB1A performance counter support
> 
>   Documentation/arch/mips/index.rst       |   1 +
>   Documentation/arch/mips/sb1-pmu.rst     | 162 ++++++++++
>   arch/mips/include/asm/mach-sibyte/irq.h |  10 +
>   arch/mips/kernel/perf_event.c           | 110 ++++++-
>   arch/mips/kernel/perf_event_mipsxx.c    | 397 ++++++++++++++++++++++--
>   arch/mips/sibyte/bcm1480/irq.c          |   7 +-
>   arch/mips/sibyte/sb1250/irq.c           |   3 +
>   include/linux/cpuhotplug.h              |   1 +
>   8 files changed, 666 insertions(+), 25 deletions(-)
>   create mode 100644 Documentation/arch/mips/sb1-pmu.rst
>   create mode 100644 arch/mips/include/asm/mach-sibyte/irq.h
> 

-- 
Florian

