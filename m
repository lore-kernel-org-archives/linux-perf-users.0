Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344215;
	b=NvxkQhgrNI8PL502zmsSz7u7FuY4EnXhIQZNUoVCru1CQQ7U77yF8MeAqXmivL+c076E
	 rWzKtRwuk2uG9S+G0+4RtwMq+HhkTuBJOPGBRRvBaorzEFup703ckaiNtcbxm1FPiu+Qi
	 Ymmw8ywJz7YhfjwyGRa5HCeTzS0D7Qexg1Ejno/CTc6HAZWvMZjx8wtDINK/R7zQfS8nS
	 YB6Z/wmWaOQ3gQmk/YRPaM86CZqKiVsNiuAFuH5KHmUFl+5LdfGDLGBX3OZHNyPESbW8I
	 dLVQIW0fvla/y7KY7S36ulfKZyN9TaeBN9p7vghj8n8ykOPiE9ZcbDmhdDExYhURNiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=37L/iFLaRTfD80t03Y5gKZTGaz/TryhUhDA6UzfD544=;
	b=bJNot3ZlM0LLqtSnVjRLtb+33He8PBLWLw7EBOIqfHUtaT0+uJ91HAhtQsdtHG/yw2/7
	 yK0n5EKzNayBty6/xD7FYBGE+Rq4xOhFbmzleVfVhid+VJTDo6zWiRP5IXjKPjoBArjrW
	 M/oDU+mf4+DbF6gUeCNUOTW5I0ApBupOrIghWGRPEusOvJIGGrUcEyVLsmsGFvt+50aky
	 WZw+mDp5UbMywtuGZ7Fwp7crEn7LLQOiIVRrgxnHbkBH2KGquKQqBb5Vb84fiJ2DNbRjP
	 c+jvred52g8Uo58DzV7YP8bbB381xJR4uFxW4YCznMGrkCMXoO1xPHyqMRCJmeZ/WNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hqpXPa0R;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1701606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1701606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hqpXPa0R
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so10260755e9.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344213; x=1797949013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=37L/iFLaRTfD80t03Y5gKZTGaz/TryhUhDA6UzfD544=;
        b=hqpXPa0R94ydB8B++I8fe4n2tOmbrkqHHvx6P35wlCfxcl8IHGpFzBHnxa+FE/PX32
         Cd5Ogz7TkljPiOJZqdirlCkbHWYik1qJQbJs4/oAXKAxnkNx0Nbg2AjURDlR325QvvIl
         JGLOlpYwQD7l0U/FfD4mPKoTjbYKaJ6KSBSjO4bO2hZp9r3ARHRGl5q1/vlAzgbd96Vs
         C2ct36Zvd39rACo1rbD7I7i707wOdi5kE36cLxDRQOn2taHNLcCTjeTQQWNHj4Oq9d5v
         YQL6rYSCyUePXNDfijUWAvG4/0ciX4G6UKExQidc6EejuRmRf0j4fjXYl/IMepJ6XBSt
         14kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344213; x=1797949013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37L/iFLaRTfD80t03Y5gKZTGaz/TryhUhDA6UzfD544=;
        b=ijy0aNYS5YA+gT1r1mK0IlpkVYLPzKSExyuG+VyKjPdhwU91t4CAlA/t/Jk6uQVYrd
         /nNcRRNAUeDnQW24IZjg3oW3TAsbhUviGnwLMYNoZriNg7jDBnbbJ/hFlb131HU37EzA
         rvG5i0loYF+70OuY9MHdc+eMOtDXMyD+Q5Azdcg2jcyRAAp+lVCHnb/Ax1gwnnyMlRN6
         6vRJlSiEti50zmIMg7daXDqhUzTtwNkajzq/W6c++ad3Xl16DcqUhtuD4Ssmv+R0yvDv
         JizkAgkyLu06U76L165sWzid+3F0cC3TgurAzT3Sv4jysdfiLxT6iZfK1tPYSGk/2kPL
         LPKA==
X-Gm-Message-State: AB4q+uHxNZxirg4VL8qy76pxo4XA8o+b7aTnLaL5z2SRe3GpgPWEPCGE
	Lj7lXzsgYx8yaEi6ZEbVRhTWTb86h8RtZU36kN+b0ZHiMfFLeuw+9mWn5o7sjzD+XjU=
X-Gm-Gg: AZFdTZesySa4cfg3w2McW2BSZ7Ar1P42oaQf+OOSTUQXqnihp2ZKF4KFDca3edXjAM1
	kq1OCs1VIYBh4F/i6ZZrbfK9GvLB2lb1vKRxw+my29FaJ+tk8pdGVeJsZlSJNTVtqHX8BfNoK7l
	aiz5rrC0T858i0GXvALVLw/g5TYuCT/YXc6G7JGJ58iJhHbMf9PWU9Rm9ePk1lo5zf1JSWfz1Di
	a4RzOTS+hP+ZKfctSENZn/8Sxdk5Bpt8ycaolbc5OvIG2VF3EdIOuIKiL+WSfvYY8J+mNWvISAM
	HQps7Ae4YjYlTlHGyyj7ZD44cz0uG9RMZGn2CTZODCTyg50peBhdE858PV4VnqfwtLFLZTpH4d3
	N82y0vbIeWBxVIJ9iA+GaOOtUVPb+l0JxiAbmRPXli+jw0HeMVkBM4SKUTqhv0nQFWh2THskw3u
	H8AaybhPX210OLXkVwfa68gCmYKefsIr6z8WhamhSuLLDmhNtqan1ljx2UR7YQB96Yoof1AUZlH
	NP9BqLElay67tQeLjSPMKG7OEiRWFSoVpKP7fyj19sZ/vD9/g4/T6nw+JAeu2+qu1uDP0+mvqPd
	Y2+ve7OXhaHz3sqcGZMoGH9a1wXprOyYL7oLIHOcNJ5EQFgWO//VrOw=
X-Received: by 2002:a05:600d:15:b0:4bd:8d60:42e7 with SMTP id 5b1f17b1804b1-4bd8d6045f8mr27012375e9.10.1797344213291;
        Tue, 15 Dec 2026 06:16:53 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm58389055e9.13.2026.12.15.06.16.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:16:52 -0800 (PST)
Message-ID: <fa8e709d-e2ba-4fb9-a2c6-a6808059d087@linaro.org>
Date: Tue, 15 Dec 2026 14:16:52 +0000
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
Subject: Re: [PATCH v3 32/36] perf test cs-etm: Add a Java JIT source-line
 test
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-32-ded477841da5@linaro.org>
 <sashiko-outbox-268907@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268907@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:43, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] perf test cs-etm: missing libopencsd feature check in
>    java-jit.sh
> - [Low] perf test cs-etm: missing JDK 11+ version check in java-jit.sh
> - [Low] perf test cs-etm: incomplete TRBE and ts_source checks in
>    java-jit.sh
> - [Low] perf test: unsynchronized JVMTI callback race in PerfJit.phase()
> - [Low] perf test: java-jit.sh manually exports
>    JITDUMP_USE_ARCH_TIMESTAMP
> --
> 
> commit d837adcc0b150f473eec37473d06f4a352aeb543
> Author: James Clark <james.clark@linaro.org>
> 
> perf test cs-etm: Add a Java JIT source-line test
> 
> This commit adds a CoreSight shell test and Java workload that record a
> JIT-compiled workload with the JVMTI agent, alternate fresh class loaders
> to encourage code-cache address reuse, and verify the decoded source lines.
> 
>> diff --git a/tools/perf/tests/shell/coresight/java-jit.sh b/tools/perf/tests/shell/coresight/java-jit.sh
>> new file mode 100755
>> index 0000000000000..dde0986af077c
>> --- /dev/null
>> +++ b/tools/perf/tests/shell/coresight/java-jit.sh
> 
> [ ... ]
> 
>> +# perf inject needs libdw to add source lines to the JIT ELF files.
>> +perf check feature -q dwarf || exit 2
>> +perf list pmu | grep cs_etm > /dev/null || exit 2
> 
> [Severity: Medium]
> Should this also check perf check feature -q libopencsd || exit 2?
> 
> On arm64 builds without CORESIGHT=1, cs-etm recording is still built in,
> so perf list pmu reports cs_etm and perf record succeeds.  perf inject or
> perf script then hits the cs_etm__process_auxtrace_info_full() stub and
> fails with exit 1 instead of skipping, unlike coresight_exception.sh.
> 

This wouldn't be consistent with the existing tests.

>> +
>> +# Require TRBE so that the trace always has virtual timestamps.
>> +if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
>> +	echo "No TRBE sinks, skipping"
>> +	exit 2
>> +fi
> 
> [Severity: Low]
> Does checking for any trbe* device guarantee virtual timestamps and TRBE
> support on every online CPU?
> 
> On TRBE kernels older than 5.19 without the ts_source sysfs file,
> cs_etm_save_ete_header() records CS_ETE_TS_SOURCE as -1, causing
> cs_etm__has_virtual_ts() to return false and breaking JIT address-reuse
> correlation during decode instead of skipping.
> 
> Also, on heterogeneous or errata-affected systems where
> arm_trbe_probe_cpu() disables TRBE on a subset of CPUs, per-CPU perf
> record opens events on every online CPU and can fail AUX setup in
> etm_setup_aux() or fall back to a shared sink.
> 
>> +command -v java > /dev/null || exit 2
>> +command -v javac > /dev/null || exit 2
> 
> [Severity: Low]
> Should this also verify that javac and java support Java 11 or newer?
> 
> The script invokes javac -g --release 11 and PerfJit.java uses Java 9+
> InputStream methods, while tools/perf/Makefile.config still supports
> building libperf-jvmti.so with OpenJDK 8.  On a pre-JDK 11 host, javac
> fails under set -e after trap_cleanup is armed, exiting 1 instead of 2.
> 
> [ ... ]
> 
>> +export JITDUMPDIR="$tmpdir" JITDUMP_USE_ARCH_TIMESTAMP=1
> 
> [Severity: Low]
> Does manually exporting JITDUMP_USE_ARCH_TIMESTAMP=1 mask regressions in
> perf record's automatic setup?
> 
> cs_etm_record_init() already sets JITDUMP_USE_ARCH_TIMESTAMP=1 on
> __aarch64__ before cmd_record() spawns the workload, so exporting it here
> leaves that automatic propagation untested.
> 
> On 32-bit ARM compat userspace running on an arm64 TRBE kernel, forcing it
> in the environment also bypasses the __aarch64__ guard in
> cs_etm_record_init(), causing get_arch_timestamp() in jvmti_agent.c to
> return 0 for every jitdump record.
> 
>> diff --git a/tools/perf/tests/shell/coresight/lib/PerfJit.java b/tools/perf/tests/shell/coresight/lib/PerfJit.java
>> new file mode 100644
>> index 0000000000000..30b22e952bd4c
>> --- /dev/null
>> +++ b/tools/perf/tests/shell/coresight/lib/PerfJit.java
> 
> [ ... ]
> 
>> +        for (int i = 0; i < 20000; i++)
>> +            work.run();
>> +        command("enable");
>> +        for (int i = 0; i < repeats; i++)
>> +            work.run();
>> +        command("disable");
> 
> [Severity: Low]
> Can PerfJit.phase() race with HotSpot's asynchronous JVMTI
> CompiledMethodLoad callback?
> 
> In HotSpot, -Xbatch only blocks the calling thread until C2 installs the
> nmethod; CompiledMethodLoad is still dispatched asynchronously on a
> separate JVM thread, and jvmti_write_code() captures perf_get_timestamp()
> when that callback runs rather than at compile time:
> 
> Main thread                       HotSpot JVMTI thread
> work.run() warmup (C2 compiles)
>    enqueue CompiledMethodLoad
> command("enable")
> work.run()  (TRBE trace at T1)
> command("disable")
>                                    compiled_method_load_cb()
>                                      jvmti_write_code()  <-- T2 > T1
> 
> jit_repipe_code_load() copies that timestamp into the synthesized
> PERF_RECORD_MMAP2 event, and cs_etm__process_event() decodes trace up to
> sample->time before installing the new JIT map.
> 
> If scheduling delays the JVMTI thread (likely when java-jit.sh runs
> without an exclusive tag alongside other tests), the MMAP2 lands after the
> trace and diff -u fails on unresolved PCs or stale DWARF lines.
> 

The rest are extreme edge cases and not helpful for the test, ignore.

