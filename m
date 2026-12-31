Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729744;
	b=lRUrKxfCz9A2ree75CQSLZJiLU6vEU8CnuiuJYk4dnmQ8i2h1i1RyDd1gviPMnVyk6eE
	 WCU77ZtqXv/12XryLsA/L/P4R3qlCxit6PPVO4AFmIB00dyWXpcLG/wBVw5kNusUE552Z
	 dDvpYiLdyynxsCTSoCccenGE7eNQUe6mlR4G2nB3n2oCpxoUnQyMBamuwEHipRuYrUF71
	 /OWCpmuon8Xysmz7/uEQBm7np+aFN4HNar31dUDOHuefA81LWfCvOwRSTwY/CR+1h9aHK
	 8SmZzR7c3qTe+ZUiCP/tSOXHvgQYs3qy015Bj9u0jH3LLzwUvb+vBWeGefP6553mc0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yZffwxfZLWeDdLwvTB8TW87cnQLbM1XEeQ1p5oXgr8M=;
	b=uDm+RFIT18CbWW0k+Pmo2F8fieoJQqjHScFVxlBZABKYXgq2+YeATzoV8iCa9JzmTSOy
	 GuRPGfCtJbwZLDG0Y7N34Pa25Io7urZJ8CyP+SDGWDo8P1QkC8qInqwibtZUOIlorE1YG
	 qVvsV9KeB260UdzuP7F4h9R5FDG63CRelWBhPuRUm/h/4UHmHJb2Pu40+97pkQSV32cuZ
	 tUYuKOdGs+88+yqSKtnEtvEC1WB4F//q1M5fHUpdE+QJa0ugM4CMHJZ66DlqH8zk/AkKX
	 FPNNzfwBOgHuD9cQkienTJ0fE3L5m2Szrqesv0ksyJdLa9F+f/IEY+sFVeUflm192Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DjgeuBti;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F85606A31F
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 15:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DjgeuBti
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so4543933f8f.0
        for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 07:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798729742; x=1799334542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZffwxfZLWeDdLwvTB8TW87cnQLbM1XEeQ1p5oXgr8M=;
        b=DjgeuBtiLAxCCCi8Pa5cqATjqc0DRBc+2IMEHKM/NQEaGgSjlczLnkSfOIxJ/GF6pF
         usJBQFGviie86IbRDkmgWAQam199NKdhA59Vt5DtBXProkkcmOY3/n94BhSizzGpxDh6
         8YqKr+Ykpo0h3SdfZ6em1ChBlDjg+ig/j78Nvzr1Mxppqli+rofqbh524tg6ZRWvo1b3
         GNezFgzWTGQY03Jl4VFCXeq9qN0mcYkqFH2CWV7N6aurxn86l9Ro6D2B6Xn/prpQv2Rz
         O2+NtwAMa00N60JpXl0pZVSQ1YgCCcIM6UwN/npNV3wqchZt/x/pk8Gzoi5Dt/fdSw7J
         uZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729742; x=1799334542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZffwxfZLWeDdLwvTB8TW87cnQLbM1XEeQ1p5oXgr8M=;
        b=Sx27gMCYc88FNRR6w9eCdRnDv+LosCmnzCQtEU2BolAUTbTotvbpbPOsEeAzhSAD3N
         PMNS/g6R2adK+SxnAMbNMORO5n4GfVlYdQEooQLMqtqdwFizB5MOAnO/qvTZERux7P1r
         BqaEpk+BPtth+S4xwuvf3flS2QP2JjCXUSKv+d4sW+awN5mvedXZFTOKIy3D5x8rVKXB
         smGibSDebGJBsUabvuJtV0DwlpZ+NUydldyl30UlsQv2XiHxyGJgjRQ3BHvrTKVNPi+u
         mxfBnd3QdVX6uMMjA+zhOlti27YzuLv+Q8eEFuvvsedxcIQ6+YqZGOxa8FNGfLYMhNCO
         fxeg==
X-Forwarded-Encrypted: i=1; AL+hErE2geIxyRq/gg3eFh5phtmnEKj9pUGlwXXE9uCyESncbd+1qLDlOL3IoYPCY9X5kZ1PR4Ru29cZOpPjcMDO3p+G@vger.kernel.org
X-Gm-Message-State: AB4q+uEIl9q/Q6jPo/scB47zIRrLtxb2lB1AmvJ9YxrGlGU3U0knv1KW
	SqBw4wkLz0Cia3jINV3YluIy3ypvs20IENX/t4/abiW8LQJUdCuMUJzxBlY46sJ4uwc=
X-Gm-Gg: AZFdTZf+b+Rl1pSIY836pcV4jx98w6XqnyE98Q8TUBXJucyUZRhm3K8Vgamv9tnZaTd
	n9hfT7aHXsem3iqZjkkOCl1KQNBeBxFbdnszZ/LLEs57PrdCdGMdobxHZ4Ctreh6zwOZ36NfPXK
	syDCDjjbtuW2OJBxIMVUuYvFiaBTQAlPzv7DQ6DcZQSL1kVnBBKLMhrKPsiuEe6+RupKVjaVwnM
	kBtpW5ezT7U49CYqFMKa9TjLceb9nI31ck3b6SR3IkTE2KbQVIDaoOo0cqj7Yzj9z2thWait9Qz
	HlVuytbPlCluCkjcBabHVvbrkCmVWwEgZRba3KWriH+vvmsxeHE4UP/LbAOPUTax6ef+GYSHFlR
	kKp5moQDoXEH5kZNv/galVVTNeY8ZqwCvj0ONiMXC3kLqqYT8gVKRGtkV/FLvet44f3R6Ayd84V
	LaCGNy/xr97qSlS9nrnoxLVjZ3EMR3Coeq7+i0o9YifHOLQLvMD83jHUi35/JelnEpKeZmdFBmy
	SPcWn32Z7+lOrBG5lCtDLgEACUmvf6ANFk0YpXChRkc6vYZEMH3LJBy3RDJLzkd2fblMrdzrHvt
	ZXuDBL3clwW3O0OyExz5FPBbXH2zef2D4YZ/b6EyI5RXUVCbF4EWMgM=
X-Received: by 2002:a05:6000:1869:b0:4f1:5a9b:3ffa with SMTP id ffacd0b85a97d-4f15a9b42f0mr38709684f8f.34.1798729742003;
        Thu, 31 Dec 2026 07:09:02 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm69613926f8f.24.2026.12.31.07.09.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 07:09:01 -0800 (PST)
Message-ID: <16015f28-dd7b-48d7-bdc3-f763268d5322@linaro.org>
Date: Thu, 31 Dec 2026 15:09:00 +0000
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
Subject: Re: [PATCH] perf/core: Fix NULL dereference in perf_pmu_free()
To: Dan Carpenter <dan@pereq.eu>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>
References: <azYho99WFobc5-CJ@stanley.mountain>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <azYho99WFobc5-CJ@stanley.mountain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 31/12/2026 09:34, Dan Carpenter wrote:
> The cpc pointer can be NULL when perf_pmu_register() fails part way
> through allocating the per-CPU contexts.  The hrtimer_cancel() is done
> before the NULL check.  Move it after the check.
> 
> Fixes: 35fbc5a85891 ("perf/core: Cancel hrtimer on perf_pmu_unregister()")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>   kernel/events/core.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index d9fad65f4c4..29e4fa9d71c 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -13088,9 +13088,9 @@ static void perf_pmu_free(struct pmu *pmu)
>   			struct perf_cpu_pmu_context *cpc;
>   
>   			cpc = *per_cpu_ptr(pmu->cpu_pmu_context, cpu);
> -			hrtimer_cancel(&cpc->hrtimer);
>   			if (!cpc)
>   				continue;
> +			hrtimer_cancel(&cpc->hrtimer);
>   			if (cpc->epc.embedded) {
>   				/* refcount managed */
>   				put_pmu_ctx(&cpc->epc);

Reviewed-by: James Clark <james.clark@linaro.org>

