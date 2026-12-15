Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334969;
	b=V6oICb4SRxFtiTyOZqif3lxgneISRmUDfwj4TCMEH2pU0sjBtFy21fYiMHgY1BPsg6+g
	 9Q/qTnnIgmOHUry8XyqbmeQ+xgtlgdgAmGbbJ70co1tD2zI1kyiwC42v1V1OSu+GnmPzh
	 6Z31ptaOol9R9wRk124gMeawA1HcQ+dj0EhxKgtAv51OQjgLO488hIDuXSdtGMhxrd8kT
	 FHNQU2BUfMeL5HDh3MvEqcNM7beax9QJ5/T4DV/5XFavbR8jmTWmYULGRDnh2LQvSH6TD
	 TJs+WR7gGPwU2dIrgkWQqctzYvMA0jqj49bLfAeX57Edp1pkE6fYEBstqdDsznyihNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/Lm/cxP70JnfPzILv8ZkKmFJRUEw7SaDJJ5HfhR1ylI=;
	b=jTvYaEU8JBzDRKyhMICF68rPlwLikb+BhoPCqSRQd1g88Mz2xgl7XK4rEzoGGMuX7f6a
	 +oiQBe+3d2XqJfpW9L/maUzpe+zXGHoXx77NYIz9yNAFmocN7bKGOBNpPKEyZ6YH33ET5
	 yi0Z+qAQ6zJgdaSAsYCiBMHZSCComS8i2My67jrco+rcMwLS8HgncizQRRP1bLl7qGxBm
	 7RGgc/BXaTDsW8/XUf6ln3b36uHMqdYHCU7xhGfnoR1r1OTfadStmnygmDXCDp0lRLOnx
	 h8ety3m2oxQ8DOLQxv3MT9Pgcc93DiJ0Sr00NKcnh5AId4O+NP57wEk5Uuq0uKXGwzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pX5ROFfR;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4747F606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 11:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4747F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pX5ROFfR
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so6188125e9.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 03:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797334968; x=1797939768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Lm/cxP70JnfPzILv8ZkKmFJRUEw7SaDJJ5HfhR1ylI=;
        b=pX5ROFfR2m/oo8SbST63icMRrMA3marsaz/+IwsKDSCQOh1dNTnSftBM34C7o8IDNA
         sEa5qVrXA1VcURNP1KrumYj5Pe1kImyrwJh1TezAV0gzGPpMnjTiLmlbUSg7v5QVVxid
         rYuA4SRJDy/MGZczH6mCIj6ChxpRbeiFZlxXDSMlNgfvUzXedu2+v9sXuS5o0dv/EoyI
         PlQmnze8dr2muJfMW4ZeUKcHHmPXfJCmT/WC/CFi4LLYBhumvr+o+afRur0NKFmwux2b
         rk7+IAVg4conhinewMQs8HeBL9Q7dq11tIF+uXciJSoWyCpuG/OFppQSNqNFUqderSzp
         aJPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334968; x=1797939768;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Lm/cxP70JnfPzILv8ZkKmFJRUEw7SaDJJ5HfhR1ylI=;
        b=cmyrhi6io6+c+k2LbebkimppS6TxByZVxXWo9ZzSmw7iscvvONQfGJhWgqRJ/B23M9
         m5sMa4PVlNeVszeTF206I4N3VQ0bTR2LdQr9P0qax0VFLuDbgu4HiqffEqC6LIoXtUJP
         2onwzSlUeVhKZZYOKH/x4RxeHhYlsikDgzPwxr/cpsCDw014YrRTFD+/xCJEHpzx0K6k
         4xfZy+B1no/6rjTMSy1q7XJm/+vw0B9MD9gU3U8ZYF9FrC+MiyhqShu7U9AsZTdNKdOV
         8+ZRql2nOZ/CvwqGZgjNBkh2AJJKzGkTuhJFpApsnR9IbqrNhNsNxWgDcrbI3J+Dg7Mn
         WGMg==
X-Gm-Message-State: AB4q+uEaOA8curnkryVwMP7wo1ymmJxk/hyQqu2hYSYDjGttuRbTR9zN
	PyagVkoadlKKB4bdgAjrn9A0Cc1xpumgV8cKxE+AekfjE1oQLkirbdxpqypESRUvqEk=
X-Gm-Gg: AZFdTZeeZjKvAoNMc9lcbWlvf+cJtka5t3PMtX5bY5u7L7i47B4zLeEaaWkkT+NwmKc
	izNPDZR2lS0lBcN5tNNOScVMGf+PP7HNYxx6QNYIw+4KX5rcnJ1zT/zs1qQF7DkdI1ahfL/oRgf
	c9cASzN5sr2oLqMsANpnMl3QULMEub5OaohdvqnN6mIcYgNYnXH2uz1CA8/+xFOw2xVgjJH0ZSe
	gMMdmNSPhDimtTDlCeXr5TNB4ai3w+r5EmOPusSJd4vrTecjYmJgohtCm8PvC2INh1XVJUCQfsm
	M6ONtyQrXlxu8s59DO/a2JYL5WO7TrP2vOVe7Akd3z6GKvdzQtVxCiG7443FzIX4+z4ARhGR371
	4QhYRjqP9fXDVHB9GSyfdf+b0N5rs1RV+EthtURHtpdW59sBsynKvQjByST4Kcl/neF4pcP1uvF
	buerHOA6ZDuFR2o2X0/WBv3pROl+qlgmbC26KjY432i2YNd4yAhKm71x+9qUNfRh5CNbZIyoQzf
	1TMiFourEPF/GCyw2+5dYq1/0AJBl5QMJfO+sGpue1VYQbc4vntAyHlWPGrBW2eNPvkJRmAZzJv
	m38yWj/vibrsZbjDk9p7DDRcPknLHqEhG98=
X-Received: by 2002:a05:600c:3e19:b0:4bd:8110:259f with SMTP id 5b1f17b1804b1-4bd811027fbmr118002455e9.31.1797334967714;
        Tue, 15 Dec 2026 03:42:47 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm250236215e9.4.2026.12.15.03.42.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:42:47 -0800 (PST)
Message-ID: <9d4d3c62-1366-42e2-833d-2466d6f59a15@linaro.org>
Date: Tue, 15 Dec 2026 11:42:46 +0000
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
Subject: Re: [PATCH v3 14/36] perf cs-etm: Handle PERF_RECORD_SWITCH events
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-14-ded477841da5@linaro.org>
 <sashiko-outbox-268846@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268846@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:21, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf cs-etm: guest switch events pollute machines.host thread
>    table
> --
> 
> commit 2dcb87a803d25f82908e457233c512122a128689
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Handle PERF_RECORD_SWITCH events
> 
> This commit adds handling for PERF_RECORD_SWITCH events in CoreSight ETM
> decoding and also associates sample->pid and sample->tid on
> PERF_RECORD_SWITCH_CPU_WIDE events.
> 
>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index a604b1a5d3ab0..32a2f4a32e85e 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
>> @@ -3038,12 +3038,25 @@ static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
>>   }
>>   
>>   static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
>> -					   union perf_event *event)
>> +					   union perf_event *event,
>> +					   struct perf_sample *sample)
>>   {
>> +	int ret;
>> +
>> +	ret = cs_etm__associate_tid(etm, sample->pid, sample->tid);
>> +	if (ret)
>> +		return ret;
>> +
>>   	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
>>   				     event->context_switch.next_prev_tid);
>>   }
>>   
>> +static int cs_etm__process_switch(struct cs_etm_auxtrace *etm,
>> +				  struct perf_sample *sample)
>> +{
>> +	return cs_etm__associate_tid(etm, sample->pid, sample->tid);
>> +}
> 
> [Severity: Low]
> Should cs_etm__process_switch() and cs_etm__process_switch_cpu_wide() skip
> guest events with perf_event__is_guest(event) before calling
> cs_etm__associate_tid()?

Existing issue, and we don't care too much about guest decoding yet.

> 
> perf_session__deliver_event() calls auxtrace__process_event() before host
> and guest machine selection, so guest switch records (such as those
> injected by perf inject --guest-data) reach these handlers and get
> inserted into machines.host.
> 
> If a guest TID collides with a host TID whose PID has not been recorded
> yet, machine__update_thread_pid() refuses to overwrite the non-negative
> PID later, leaving that host thread with the wrong PID and maps during
> CoreSight ETM decoding.
> 

