Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874474;
	b=Ph9F3ywI7H/kSRnajnC65Iv/ACL3ar17iR0fzCWqt7ZdpSyIrqTCAxalPRsZ/KXN3pvx
	 o6xC8ilUlHT4WvbfjDrHiHZomtyFVrnQp0F+/SNBG97McTq5D4g9jM+7UOKrTmVjY3G7c
	 rKQjVDRjwsOmOAw9iYR44loIoK6b0YqT2jyWgNQ09z8U1NK26IS394rQoGaylPJiR2T39
	 7ZxoLowmFYRMMpSWcMcCNDwlheuqP3CQKT3emXYVBo8WH7iI02V1vsRD7v0XxYElTqnhf
	 tilnRYVxyKL2D9ZZkJBmLJLkaUd9Oh9B8Py5bBqUaexKTYYAHSCK3A1TmgvJVyy3aCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jSIGTlJXbo4C9/Wg5BSlcnmreAuShjPGTHGX/u5Aofw=;
	b=b5RMbSMZXtJTE3WZSYv8b3a+R6ktkMklSU/Fu8v3xpBtd0lKGheRLDpPqxUwu42i+0Xd
	 RO9smiYCDTv2h2ljo+/GQhI0anTSkP4rOds/bCs+u2xnC3shQTWNzkl6fFUjaMwenJ3A+
	 83Ws4ZjaGBg04tMER1Rc5yZVN2cxbkNJhn+T+vQoYZe7LEK5D2SUb/JAxZYDk+FwGEA+U
	 fVfEPNfqSjLJjpuDBWghAUpe2Q762ivFeXvaLj33dgvgmisEyEawhFz9/xCfKtzc0Thdu
	 WbuAHbElknWPzI/UbolcssoFQil7CccSIglj2szrHlgPRt+J2WOLAnvN7Tsp5vilkoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mu7VbqIP;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D61606A329
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 03:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D61606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mu7VbqIP
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so457885ad.0
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 19:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796874473; x=1797479273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jSIGTlJXbo4C9/Wg5BSlcnmreAuShjPGTHGX/u5Aofw=;
        b=Mu7VbqIPZsSeCP5tEtrSuZxo/PtytgQzBK8xLVojpVikvX+JJuk6RTnPR7hQu4VmRR
         nCusvy/RyhDDdvJKIoBkjQjiC8T1a4BjtY4USbit9ahNnQlHC10P1PP4+OD//RsLck3O
         q0MFJG7rvHJOQY+gKnc8zorpfvOCUs4oOZZD+YognJsdaWaaJZwvE5cNmONP5WBv+zJZ
         Q9QZw3sPC5KsiplFB4/XxhraDR7Rj8NJJlXMWWPaIDmAcc7TNFGJR94eamh7aZ4f+fel
         jB4EGDA3n0tsMHNplLiWgD8kcwnlQcO+O1oHDaqdwtxxiSU1iTT329JPmcfkjBmTcnTL
         Clag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874473; x=1797479273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jSIGTlJXbo4C9/Wg5BSlcnmreAuShjPGTHGX/u5Aofw=;
        b=QSXVUmItGR/Wh9ImtO+ivpDOP0yy3BzSpnsQx0D1E06OfXCmhNEgkIvirEh8wFYsyq
         lBMPTU8DupNOPDgTPA4l4VJ2NWFqpUt5l4Hq3VnNJqF0MCieD8dWV2Ta80d+eW6CCW0r
         84GhsJ1lYkGyyuhQDnup7JCnlUHHsUIF+WupKmOfcsXVVY/SGOcfC+hdicd8Q/wWJkQk
         ALvG1WL1g7E/ozF1pymK7NJXTguAi1I+dtxLJP+RZw8urFxqeWiKEHuZGGZC411r86eC
         W/+GasTRjjxlEdEhkizJ2wyrVNUUskYC0LhEqad+ewHnnMrPDs4a0Hm+sMLjvC8HMOzN
         j2uw==
X-Forwarded-Encrypted: i=1; AL+hErFhL7fK8+VRh4OKYP28Ghvs4MijXZqkW6IDI3f9rdkNJK9xiCtABkyv7I25m2gU7+ahhzwnFoE1mVxoO1Qf6LCb@vger.kernel.org
X-Gm-Message-State: AB4q+uHC7u8Jv3eNz8MI2FRhcgaHFhoZKZX7w8qo/PLgJnLzAC6BGZ7M
	waCNyTWrw8JVfdQNM8cJNdyUPv87Flz7WCpQaToXxgbUHLSZltzvbEnv
X-Gm-Gg: AZFdTZdzfMlSCrS3odi5tE1Ee8Cq28o7dvKPl9yDBVGKZMtclmdqJW7eIZNvZ7dwuaE
	XW8JEJtbiZuPHbXqf+23g9rWiD32IbqfMF1LAygviEwKuBaLWFDlFt8hZjcDDfAuUT76HWcJkuN
	lp/KLfNlDO/sleM96q2wwTseo7STdznCq0Epq/JaHEcYGTzC0x/ubMfIlsKNQdr9K9vBDmdr13x
	xjayah94e3idwPdrsblBDJBqnVseK3Y10OjDGRW1a/vEgaWeK6JZYCZsp+3f8QXPFhxHVcVV8MI
	UbecNH5YtNgFhIwAp/RYPH3SByrLaUhmwt5Xym5+24EfefzR8W90NuxvqqbDXpXBoNV2EN88Wfo
	T7HtmqrpllV0MZmuUgiro9pfpd9b8EKihsKygE7i7pLBps5z1zkUyLZoPfxTT0iAXCIgq9/7ezs
	wVyAoNfTTapJbcLFXmB+Zmtf4SGWMQY8uyMYax0kJelzRJ8jMlGbktsPzZahTn5j1KnRCoK+s3L
	OgoNoKbqJTHvgOCoGr/0j7Ch1190exbPg6zHAppjbAP9JOBSbpsTMScNK2537OduIs3snppBogF
	xnV22STCGtYDXAtB8P2AVdzw2H550ko31J97Y8UzPaS67ZugDP9wJP3n
X-Received: by 2002:a17:903:1207:b0:2ef:d7ed:80dc with SMTP id d9443c01a7336-2f42c55da9fmr50915555ad.49.1796874473256;
        Wed, 09 Dec 2026 19:47:53 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.222])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3fdf46sm28868575ad.69.2026.12.09.19.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:47:52 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: peterz@infradead.org
Cc: acme@kernel.org,
	adrian.hunter@intel.com,
	alexander.shishkin@linux.intel.com,
	irogers@google.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	mark.rutland@arm.com,
	mingo@redhat.com,
	namhyung@kernel.org,
	wangqing7171@gmail.com
Subject: Re: [PATCH] perf/core: Preserve parent lost counts in inherited group reads
Date: Thu, 10 Dec 2026 11:47:44 +0800
Message-Id: <20261210034744.3515340-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209110404.GD2668564@noisy.programming.kicks-ass.net>
References: <20261209110404.GD2668564@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 09 Dec 2026 at 19:04, Peter Zijlstra <peterz@infradead.org> wrote:
> Oh, nice one.
> 
> But, given how __perf_output_begin() only ever increments the parent
> lost_samples count, all the child lost_samples count should be 0.

I agree with you, __perf_output_begin() only write parent event and child
should be 0.

> Which is probably how you found this in the first place, righT? A 0
> value where you expected a !0 value (is this worth a selftest?)
> 
> But since they are zero, can't we simply write it like a sum? that gets
> us easier code.
> 
> ---
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index b9053434ad0a..d9a57eb974be 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -6179,14 +6179,14 @@ static int __perf_read_group_add(struct perf_event *leader,
>  	if (read_format & PERF_FORMAT_ID)
>  		values[n++] = primary_event_id(leader);
>  	if (read_format & PERF_FORMAT_LOST)
> -		values[n++] = atomic64_read(&leader->lost_samples);
> +		values[n++] += atomic64_read(&leader->lost_samples);
>  
>  	for_each_sibling_event(sub, leader) {
>  		values[n++] += perf_event_count(sub, false);
>  		if (read_format & PERF_FORMAT_ID)
>  			values[n++] = primary_event_id(sub);
>  		if (read_format & PERF_FORMAT_LOST)
> -			values[n++] = atomic64_read(&sub->lost_samples);
> +			values[n++] += atomic64_read(&sub->lost_samples);
>  	}

This easier code is better.

Selftest result(with your "sum" idea), by ARM64 qemu(task-clock event):

Version     before-fork forked  child-exit
Base        495         0       495
Patch `+=`  496         496     496
Patch `if`  491         491     491

--
Best regards,
Qing
