Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534028;
	b=q9gcvYYLnAiZviC+dJpYZ/w0WMIJjftaDiIJ/n6PDUnEFb/waloYoG5p+9Nw2tYVHdEt
	 +d0UO6i5PQFyA61YiKyO81xJgbfIWbuYkBrfNJBxq8+nzZvHcFaeMrxZ9w3tjQkEQuJQ5
	 D1l+xpyOlICJsbrpmoZPRQKiNM1Xb9YXCBJ5KyF9ZBEo+xh1t93y9+g9BEhvySTsvDC6s
	 FmjrsO3AG334X7xuqKsz7NVgXGYQadmckx+BnAHH1/TiEuzZTSgVfp6vox9fkwYlWWa9+
	 LGOl/ZDpw2OlKDEINQNCYINyILrRcsQHTwCjygRBIgjKnq1AuuMzjdrkBLkv2N3ninw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534028;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1uFCJ65uv7GwCyWr68CHPN2s8QzHAVzRIR/GXL2SCZ8=;
	b=05W3Wb8exP9q2r6pd7RkV5BlTCc4Evh3K6cEPPpWld+W2x8MGFm3Ubxqhtw59Gght8RI
	 HOvnMuUc1Dq/vA/dGT+E9B44wK9t2ywxsub6bW9Vzs3OoHSqUaKrKLPKhaXoDJFhGOl+7
	 YYWbCd1YJOQAOGE+W+8SFcN932Ey+dFV5RreSOhXq9zRtA9oo2pwbS8WvX2aqRrbE9V5n
	 Nn1Y4eIpgY7dq1Uv2RA9uS7Dc7AoNBk5G3ZDKiH4IwRxbInxFEj0gLwOMAMn+71M0HLJw
	 0HCeguzOQV6PsCDBicGl1lAsMMS/VZYnVw6zOZtT56st5IW5BwEScwWYgbzDqLxktRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ANG0pipb;
	arc=none smtp.remote-ip=95.215.58.99
Received: from mta1.migadu.com (out-99.mta1.migadu.com [95.215.58.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6A6606A323
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 19:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B6A6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ANG0pipb
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=J52K9dOPdXjxdzhHtTky43Qlo30G+bBuI5P44l8HMa0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797534026; v=1; x=1798138826;
 b=ANG0pipb3NLaWa2n4PJzwMq+5SrX+W4zcXMLKD1PjlfRK0lndCxUrQyDlfbPQhrvt2BQu/Bu
 h/gKFSIcsENdN6ZghOYwzyKz8eRzx/goVNAQX7fw9Tpt9Gd8GF+8DKfoVD3fvOq8HnvStu/bCiO
 NNHDptcJuiKxayySTOJ/cPTQ=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f09076396ff817b4;
	Thu, 17 Dec 2026 19:00:20 +0000
X-Mizu-Trace-ID: f09076396ff817b4
X-Migadu-Flow: FLOW_OUT
Message-ID: <e8adfe47-5e35-4e9b-8fc0-cf6fc3001b28@linux.dev>
Date: Thu, 17 Dec 2026 20:00:19 +0100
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
Subject: Re: [PATCH v14 02/10] riscv: add support for SBI Supervisor Software
 Events extension
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>, pjw@kernel.org,
 himanshu.chauhan@oss.qualcomm.com
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org,
 aou@eecs.berkeley.edu, mingo@redhat.com, acme@kernel.org,
 namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, alex@ghiti.fr,
 irogers@google.com, adrian.hunter@intel.com, palmer@dabbelt.com,
 james.clark@linaro.org, will@kernel.org, tglx@kernel.org, corbet@lwn.net,
 rdunlap@infradead.org, shuah@kernel.org, yuanzhu@bytedance.com,
 yang.susheng@zte.com.cn, conor@kernel.org, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 anup.patel@oss.qualcomm.com
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
 <20261202070003.42491-14-zhangzhanpeng.jasper@bytedance.com>
 <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
 <CACnXVncQZxm1PovnN2D8sV2WL+eos_cCh-NW1vurc+iO5uKCoA@mail.gmail.com>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <CACnXVncQZxm1PovnN2D8sV2WL+eos_cCh-NW1vurc+iO5uKCoA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/16/26 10:50, Zhanpeng Zhang wrote:
> Hi Clément,
> 
> On 12/16/26 4:51 PM, Clement Leger wrote:
>>
>>
>> [...]
>>
>> Hey Zhanpeng,
>>
>> While developnig tghe KVM SSE support, I encountered some crash when VS-
>> mode is interrupted and an SSE event is delivered. The problem comes
>> from the fact that hstatus.SPV is set by the SBI when interrupting Virt
>> mode. By doing so, if the SSE assembly handler doesn't clear SPV, if a
>> trap happens while in the  handler (page fault or whatever), upon trap
>> returning (sret), the execution will resume in virt mode and it will crash.
>>
>> The fix is to clear SPV when entering the handler:
>>
>>     li s5, 0
>>     li t0, HSTATUS_SPV
>>     ALTERNATIVE("nop", "csrrc s5, hstatus, t0", 0, RISCV_ISA_EXT_H, 1)
>>
>> Also, try to do that as early as possible (ie right after saving the
>> registers so that any trap happening early in this section behaves
>> correctly.
>>
> Thanks for catching this!
> 
> Since the PMU counter delegation series has landed in
> riscv/for-next, I'll rebase the SSE series and post v15 before next
> weekend. I'll include your suggested change to clear SPV early on entry.
> 
> While reviewing the entry path, I also noticed that we don't
> preserve `htval` and `htinst` across SSE handling.
> 
> If an SSE interrupts the KVM guest exit path before KVM has saved
> these CSRs, a nested trap into HS-mode could overwrite the original
> trap information.
> 
> I'm inclined to preserve both CSRs as well, along these lines:
> 
>       /* Entry */
>       ALTERNATIVE("nop", "csrr s1, htval", 0, RISCV_ISA_EXT_H, 1)
>       ALTERNATIVE("nop", "csrr s2, htinst", 0, RISCV_ISA_EXT_H, 1)
> 
>       /* Exit */
>       ALTERNATIVE("nop", "csrw htval, s1", 0, RISCV_ISA_EXT_H, 1)
>       ALTERNATIVE("nop", "csrw htinst, s2", 0, RISCV_ISA_EXT_H, 1)
> 

Hey Zhanpeng,

Is there any specific reason to save these ones ? I mean, did you 
identified a scenario that involve htval and htinst being clobbered ? ie 
can some code be executed in SSE context and clobbers these ?

Thanks,

Clément

> I've run some basic tests with both changes, and it looks good.
> 
> Thanks,
> Zhanpeng
> 
>> Thanks,
>>
>> Clément
>>
>>
>>> [...]

