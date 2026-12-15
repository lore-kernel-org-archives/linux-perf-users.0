Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351441;
	b=kfAdFf2zqjPV1Oj2+hPPyuTvgoYi1QWxqaIMJs/kUZCaqWlCsSDhgC9M+0HcjY/t1dVB
	 63UwDMUFv1FJNcG1ZjcsUyT2Sd5WSUs5BBxfN7h6uChb2kXLROtbb8YvE2yRMdZP0PoQr
	 8y1MRD5xcChEQKwf8qlyRO9R0jp/SNw2LRMBzvBXOTAe9YDQcj7WIaewvIBmBqFxWpqb2
	 fofhMoagV/3s3UKVZla6A09bbWhriLTD3PrSwbh4IFzL3QWrCP5NvDsFun5+nwEynkFHK
	 jZ0Wg1MrUO3/meB5H7Rtrtq5pxGHbcVUKf6q25+M2dCppZ24cW6MOOy9dgPqk5mpHKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5HMuUWGriBRU0N9gUCPsxKjUWF72uDJA8dlrZ6kltJo=;
	b=31qUriOGHnHxj36NPe0lS5bg3dRFl3XZjftm5fI2zTnzK2L4YKxgG/S5P4Adv7Bb9+R6
	 GsxgMdCsJOs/ErEgCa/icdDDj+ULF/DwGoILfayUSHd9NRFjvp3k/Ugod2+ex1pF1sxxD
	 i2D8U67t9fPH5XWTOSZDNra1pFWwSyNAkqi/B2mBV8cgUmSAIabF7fC1c/XFWJK8+AoBR
	 8ToZ6jy31SuO6cwZ21VoMVKdGi1uEVBeJxiF1hwolwKknVixMtW3jgzhtDzV6gBSbuYZT
	 FTF0jKSfmtYEs7R3jt2t+lnLCsqF0rcwQzBllBSkoV6NIArzPYeU1f1Sm8deA+MQdRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GA2OR4Md;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D17606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 16:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GA2OR4Md
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso6096095e9.2
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 08:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797351439; x=1797956239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5HMuUWGriBRU0N9gUCPsxKjUWF72uDJA8dlrZ6kltJo=;
        b=GA2OR4MdPofZUoOaxGm2cyQ6VOLjlT3MpgZd/nADC1AWbYzUNkW8ON42qXmKfhDqz8
         TfEZ4jVA6mEm/t26kxxHHlQ0HiT0Gx6Zf89zX1dGrjoF5B5+jPX0mz8eQnFy+OFmdS3V
         hM2DN3X9nnlJdzn0H0EFQy3XW5eCwoAY57NPxtj0b6ghxhRhqW22PXk4d81I4Ic9dKAU
         ydy3d9nlEZrl35a38sXrHmKJf28gBmqodZF+/sPc6KohHs7NUozwUSJdnOfcQKRrPRLE
         cPcuWVJva4dAenSVHvLlSfC/p0GRorfHNS/CUu+kLmAxmSjNEo3D+kIEfIm8Q8zbwWvS
         LEsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351439; x=1797956239;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5HMuUWGriBRU0N9gUCPsxKjUWF72uDJA8dlrZ6kltJo=;
        b=xOvcQNKckwrua5huUS400wNifUvZvMeNaPEmNRN0Lqgxex9joFxqL51aLfcq7zDFIy
         dorjL7fQnXzTz3oXcN3Xm+DSae4RLWtTiVcubHsaq8/jA3+uDVjAlxmX39KDbi+a2AXm
         gma8kPO0wggsHwsP3QrysaTWLU1UHWSxjgASHq3YdwC+1/Cl4EsXiZxcaP5HZoDAUeLA
         WOvlyktoJHazzbpi4j3r23WHzFfRHafDff2KzHDdS1JEvol0hNSbuozLJXDjropB2raR
         oj3o/PjsraUOF7MwJTDYWZIOMWcMfGfOP539unsvEjlwaizCcMBoLEEzL/55OBFne8o+
         lqEA==
X-Forwarded-Encrypted: i=1; AL+hErF9t8Br8YemdmyBqc/2OAHKm7Pl4r13N68qZUvUwG+RAJWX4Hwjq0qXc0+Jxy5Ne0zBHT9JWpmwUG0v/vehQUjZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHz1xSau0AUq3VPnh/lmw6gEiImoKMU/hrhOvWW4gzG917rFrdU
	hA94vRqiA+C3uupgsnTWsERfQk3F+rY/grRuF0ix+7VcWW6X4Z8xoKSdIWXr9RK6T5s=
X-Gm-Gg: AZFdTZdCq26CLBXt7mlVHgqMR7VdPTFwDtlAfyi2Sknnjf0xui7C4G73egX3WDewP+k
	jXR/DejJDcUtTGAmmdOweuA9oWYyL9orN/Kp9vdhuLtu1IVOAqQLaYOpV+4hMETBtMIBIYVPZHi
	BoAWLCPjqAMsLt1zcaoTyjR8jNCBy8ZjZOnUYqFLbr5TsjDrZMQGHNVtsnooYyVqgVGnbJYJiu0
	+EN2M5se6qx1TfcdIByMjFphgUJWKoAlElD3KWzMXmSl8LSpHRiOAj+jyw4ahFRmrdU1E1JLUz5
	N9NChflyrhPran2EGhh0sF6AXCkkl9Whp2FsOTm7w3wQ2JJmpRuCefzf5sqk9kfUTtHVfKPCTY5
	x/FF0rTpTc41LEmsQX8nnXq7RQ1h84/Ifa8AApirvrsTMLq6f/jvFl3axhEel+14+RliKE8/2KZ
	VQiK1D5wA901cmYC2gvAaahrY8cznyIofcG7T4ekBU0SIMwHBWcqMWeS3xCAoWvzhHpQ6wcvcxf
	2KuOULwGehjif/8LBzL4Bgd5maWHdezdfC56b1m4ghnGjgDm51ekZgzpoJZ2uxhI0ph0XaaFHQ5
	9z6jC5LDmQL7pC8IZy1XgKy+ulA0iJWSlQ==
X-Received: by 2002:a05:600c:64c8:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bd8c1a433dmr46012485e9.15.1797351439126;
        Tue, 15 Dec 2026 08:17:19 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm78543845e9.0.2026.12.15.08.17.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:17:18 -0800 (PST)
Message-ID: <aa4b2dd3-0ec4-4f25-9192-b37494c2a942@linaro.org>
Date: Tue, 15 Dec 2026 16:17:17 +0000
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
Subject: Re: [PATCH v4 03/16] perf env: Add host_env() singleton
To: Ian Rogers <irogers@google.com>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Adrian Hunter <adrian.hunter@intel.com>
References: <20261214234747.2858617-1-irogers@google.com>
 <20261214234747.2858617-4-irogers@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261214234747.2858617-4-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 23:47, Ian Rogers wrote:
> Add host_env() to provide a statically initialized singleton
> struct perf_env representing the live host environment, replacing
> ad-hoc stack and static host_env instances across subcommands,
> utilities, benchmarks, and tests.
> 
> Populate and clean up host_env()'s command line in run_builtin() (and
> route the direct 'trace' alias in main() through
> handle_internal_command() so it uses run_builtin() too), and always
> write HEADER_CMDLINE from host_env() so commands such as 'perf inject'
> record their own invocation rather than duplicating perf_exe() onto an
> input file's command line.
> 
> Drop the redundant struct perf_env * parameter from
> machine__new_host(), machine__new_kallsyms(), machine__new_live(),
> and __perf_session__new().
> 
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
>   tools/perf/bench/maps.c               |  11 +--
>   tools/perf/bench/synthesize.c         |  29 +++----
>   tools/perf/builtin-buildid-list.c     |   5 +-
>   tools/perf/builtin-inject.c           |   3 +-
>   tools/perf/builtin-kallsyms.c         |  12 +--
>   tools/perf/builtin-kvm.c              |   8 +-
>   tools/perf/builtin-lock.c             |   6 +-
>   tools/perf/builtin-top.c              |  17 +---
>   tools/perf/builtin-trace.c            |  18 +----
>   tools/perf/perf.c                     |   9 ++-
>   tools/perf/tests/code-reading.c       |   5 +-
>   tools/perf/tests/dlfilter-test.c      |   5 +-
>   tools/perf/tests/dwarf-unwind.c       |   5 +-
>   tools/perf/tests/maps.c               |  21 +----
>   tools/perf/tests/mmap-thread-lookup.c |   5 +-
>   tools/perf/tests/namespaces.c         |   6 +-
>   tools/perf/tests/symbol-lazy.c        |   6 +-
>   tools/perf/tests/symbols.c            |   7 +-
>   tools/perf/util/debug.c               |   6 +-
>   tools/perf/util/env.c                 | 110 ++++++++++++++++++--------
>   tools/perf/util/env.h                 |  10 +++
>   tools/perf/util/header.c              |   2 +-
>   tools/perf/util/machine.c             |  16 ++--
>   tools/perf/util/machine.h             |  28 ++++++-
>   tools/perf/util/parse-events.c        |   9 +--
>   tools/perf/util/probe-event.c         |   5 +-
>   tools/perf/util/rwsem.h               |   6 ++
>   tools/perf/util/session.c             |   6 +-
>   tools/perf/util/session.h             |  22 +++++-
>   29 files changed, 199 insertions(+), 199 deletions(-)
> 

[...]

>   
> +static struct perf_env __host_env = {
> +#ifdef HAVE_LIBBPF_SUPPORT
> +	.bpf_progs = {
> +		.lock = __PERF_RWSEM_INITIALIZER,
> +		.infos = RB_ROOT,
> +		.btfs = RB_ROOT,
> +	},
> +#endif
> +	.cgroups = {
> +		.lock = __PERF_RWSEM_INITIALIZER,
> +		.tree = RB_ROOT,
> +	},
> +	.kernel_is_64_bit = -1,
> +	.lock = { .lock = __PERF_MUTEX_INITIALIZER },
> +};
> +

I think some missing fields here give this error on arm64 gcc 9.5:

   util/env.c:257:2: error: missing initializer for field 'btfs_cnt' of 
'struct <anonymous>' [-Werror=missing-field-initializers]

