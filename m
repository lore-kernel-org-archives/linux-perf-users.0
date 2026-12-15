Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351487;
	b=IUnA64IThFj6oSi09hDT5kLRh8M4pBLUq4oYK9n6yjXZ1HZvGrKOhBGyl9lzXYAFkfVH
	 fMiWSxj1PhlRMzcd7LfC6W4Awhi6EO+UKMIt5JyKMZiXi2Bb1DfVMlQdOCYCBVAo6cBM7
	 b8ES5yuyXzr5mx4B5xjFMfzteQ1RVQbyeF1ZcdUHT+STbBW2Wv3HtPU5VgB96+Xaf5Xj8
	 c7m6kEUuLCxsqKALUnqMIR6carXMLsPg9/CnJRVcpLwvEzpE5XwEBbLmjmzPP4RyMRslL
	 VbCnMNPjZwGz+D7f/Ei1woQQ0poL/3IQdc6Gzz7qv16RE6wGtFrHP3Fba0zwGm2vE2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yqqvGM1fs9RgPyiugoCz8znPdjJv/t4EQENRQYsNl9U=;
	b=HRVSyiI6kAkemXEIrCPKA06F6XSUMJLmpQTf122o+PsHXWYn0cByzRfXVxV6mAM3lyAG
	 H0BUU+MQ35/ecYVODaaLygAV9eGU6cIS6OmLBvLUj4B21SJbwFUqVAtFhZLRnnjQRO77q
	 ai73tEBDvWisqEJgK/kSeehPzrAVrtMl5cN5XfF9KuMbHBxcuvUgBIw03MjZftffjADtC
	 hEKrraqvp+Z7AZsTJKPHLQNImHOGmkhhdyk7E99EexvpE36AKUFtmG9AF7eMx8nAE5FdF
	 yJdju6MmvIHLEePSZ8jall54lucka2gQWFneTNJN5Au6VO/myyBo4jRO9siE61rSkeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PriUh9ZG;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB3C0606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 16:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB3C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PriUh9ZG
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e47347279so715612f8f.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 08:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797351485; x=1797956285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yqqvGM1fs9RgPyiugoCz8znPdjJv/t4EQENRQYsNl9U=;
        b=PriUh9ZGGQQ+Xn/k5ztH0SaMnaJ4eHsyfwnEs+eZftfz4CLRhV2YhpyeQAVe2eIYTz
         ortOTeVznb/JVUZPPTThlxX769vU/0k2LJkFjLAUdCfxbU8e+gms7ukOLHAy/rkQo03w
         QSgl1IndWI2gmZ2dTV1qs+xsxKtLJNUYvogOcVfXI1mMBzZdw9LOhk7dwkPYklmoDLl/
         1WGOtachSr64lidcM8B3YwyrQLxYVV0U8tMmq/eYMZzlVIS8kR46ZHJp5+x12bFWWZZQ
         4qLZUhygaf/xwu958y+BltmbCkP0M24wzPtu4uT1PyoBNr7dmIv1dWWfXRUNmPtKb0ms
         1nAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351485; x=1797956285;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yqqvGM1fs9RgPyiugoCz8znPdjJv/t4EQENRQYsNl9U=;
        b=MqhTUq7YnFRhKvmVtINavHTx9X6bCzIkTQA2es5fnfsFuwb7sbKoNyjwrHyyXOs/tM
         xjzIopGC8ALrQBYQ7BOofIYqRdNWwZqi+k/lRNCkIyUzGe4Md3TmCrq3k+TvNt7J1kzM
         UT4nLNrdl50e8apBH3/ly4DlahSjpAp0/DH7ZfQKkZYVYvBjHhCk2G2aGuhKH5D4YWr8
         OGwmTFyweAgckqTbe1UWs9bwOnvj1SqYsTnSo8tMOlWufd0kfSc4nEo49KyGoAHA0KqP
         V2CoREPRsjTbaFfbDpB+nnnRlf4W+eQjX0EnhxFlajgCXD4jb84P9SLkopRNX2z9MT6B
         La0g==
X-Forwarded-Encrypted: i=1; AL+hErEGzff+niCAWXxwnYYDA3S4XvztuTllW6PbjkPnNwJgm+xF3m7NBPbZVw6nGNaM95V1Kaun3S/dSREoLEc0evAA@vger.kernel.org
X-Gm-Message-State: AB4q+uHNneFb2R/FiaRRxy3qWHIFLB5wUYk0s9rU+MChnRHhcr2NT9zt
	0Q9oz27SDYwhPmJVPb3Nag9xs0OKUPMvM098X5pd/vUW8S0GDUQ9kPvfudX1vbvHxPw=
X-Gm-Gg: AZFdTZcLUgXxEzKHiIsmW3UScu5tpmq7OGlLsBepRId5CcYlvjqwy8rURVNZXrV+leG
	GfuRjepy9JVLAu3X1EtcPSj/Zc1aHl1Zph4Pla6LQ6asLX8QaZwuE+pdvcqhuI3493cOH32bNm6
	NY7Zc5HlQPfxNr3kV5MQzcAgmiahAJkxdYU4llw42hbBfuvWV7rLboqxFMrBn7KTFKAP8w/Pxqv
	gqsXXyzrYCYRoM+kAZYrg7QWDR1JSHBJgjPo4a/tyby3cyaxOv1eL8c5mMNjtm+cfu5iOMUrheS
	o4CcoPC3QKfTucnMEH2TV/M6V2tvx1MHW3BI9RhRO8O5N6s708ZBkwDYEDuRPaUQdUvElvpDGUV
	bj0/oi/Yfu6hpZ+l31IlaJv+KZJBjZ4CVRyE51BiHH7Cj2RQitGvjfKuIncKNSeAEhKYnfdkAs/
	rGRmz+sxFd5wgVd+xm+WmHOZuKmKl4CnYGMET2rqRIsVVglgIZ9ABqc45+qeCd8Y5g0XjMVhW8+
	99YN3Vs4gyxfN9QPA3OyITvhYhyOB94wRVPMYtQxDDIuDLbvUa/WAMXkE2HDFM5kP04KpOfwXbH
	jIm/EkEzrDZNm0sNGMIR5TvFiqJ3Qx0q1+R2VvAMzPfA/RFw/XSeqvg=
X-Received: by 2002:a05:600c:548d:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc368c4184mr203516065e9.24.1797351485064;
        Tue, 15 Dec 2026 08:18:05 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm90228235e9.8.2026.12.15.08.18.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:18:04 -0800 (PST)
Message-ID: <625a7f4c-69e6-4eb5-a24d-5ea8873e68d4@linaro.org>
Date: Tue, 15 Dec 2026 16:18:03 +0000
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
Subject: Re: [PATCH v4 00/16] perf: Per-env PMUs, cross-arch CPUID matching,
 and perf_pmu_event cleanup
To: Ian Rogers <irogers@google.com>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Adrian Hunter <adrian.hunter@intel.com>
References: <20261214234747.2858617-1-irogers@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261214234747.2858617-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 23:47, Ian Rogers wrote:
> This series collects the shared foundational prerequisites for upcoming
> perf work -- including per-env PMU reconstruction for recorded perf.data
> metrics / 'perf sysinfo' and layered PMU event/metric support -- into a
> self-contained series that can be reviewed and applied independently.
> 
Other than the build failure reported:

Reviewed-by: James Clark <james.clark@linaro.org>

