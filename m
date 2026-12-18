Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.241
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581348;
	b=c4WIevbDinj1yQNqpeXIfQ92FbCYYG62MkN66oxkaLTOgkbk5zkz6+Eh328QxbiWonO3
	 aCxmd7i5KMGZ28CyfKASaoRCUzOjWLevhNgmlvjWCaoOhXkw+Qo5I+HRiaHgezhaiNIWf
	 9i22Kg0HK9iRN62aiZJDBqI8psNAOyH7F5dK5exySDSL4C8QTqNzvXxSJSmeKxcsXuF24
	 yvrDmqLwaRtQj6TjGqbK9JjUDRw7NV4vNd2PQwQ2ULsAYjTsrzmPVwJKOPw2Hca5PndUb
	 MO8207OG8I+l9H+ZR3u0rB1h8eM/ygV9/u8KFDXYiGO7L3M1UvsIBAbKPfyKDkzJF0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581348;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=E9zJdW0srZpQ0PKcyeoZvgj4pnTmWvYJEa4ClHfMjRo=;
	b=QFYbfWMcbgZsDLI9oqiGAaAwp5pl4fBikChsDuG3CT19UT/BLmV8uKG5qPjGJw6kSRQa
	 7xZSiSl4oegFco4ek6C3RyBXDE4aWT1PzLgc/1kXo0oeA2yWZDDkDX7GXqOSaZY243sug
	 PXsFFtwU2U9KLWYxtzpMTsBnYqN9mFtZ283UTNzC53T1ZTBn0mr4Yg1XFjc1lILipAaA7
	 SUM+lzYtd49R/5cWuxev3RXxKqbuzwT2Dvn4GQ75Uu6lZoCrJjXPX6WnaeSMT7ovTFbH9
	 st+S9YjH0KxdCH3cktYlIOilIUPPiUeDYBo/Lp8Qdk3vqVxTjB5wAr3d85xN8J+xjZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T4WlhFYh;
	arc=none smtp.remote-ip=91.218.175.241
Received: from mta0.migadu.com (out-241.mta0.migadu.com [91.218.175.241])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C48606A32D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 08:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C48606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T4WlhFYh
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=J19sXvOVC0StJSr+fKDtDzfctqXXSJ6XcL0pYxf7r4s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797581346; v=1; x=1798186146;
 b=T4WlhFYhbhtjaPODfbgSrIXKKASm1W1QUp+WuPP2q2GlvAYTRXt4qYiMzNli5elQBwVR/GzL
 hR8NDFaG1tQac65soqsX4qZJ7X4WRql/QglDeH4Zgpv1gHLOuinGR5RUbmwgBo2P/pt9rNvbnq8
 uT3jf/WoR+TWI3St/fDPVQEc=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4b51bbb52d69934f;
	Fri, 18 Dec 2026 08:09:05 +0000
X-Mizu-Trace-ID: 4b51bbb52d69934f
X-Migadu-Flow: FLOW_OUT
Message-ID: <ccfe50d2-d42f-4927-99cf-e5d0f80b900d@linux.dev>
Date: Fri, 18 Dec 2026 09:09:04 +0100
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
From: Clement Leger <clement.leger@linux.dev>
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
 <e8adfe47-5e35-4e9b-8fc0-cf6fc3001b28@linux.dev>
Content-Language: en-US
In-Reply-To: <e8adfe47-5e35-4e9b-8fc0-cf6fc3001b28@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/17/26 20:00, Clement Leger wrote:
> 
> 
> On 12/16/26 10:50, Zhanpeng Zhang wrote:
>> Hi Clément,
>>
>> On 12/16/26 4:51 PM, Clement Leger wrote:
>>>
>>>
>>> [...]
>>>
>>> Hey Zhanpeng,
>>>
>>> While developnig tghe KVM SSE support, I encountered some crash when VS-
>>> mode is interrupted and an SSE event is delivered. The problem comes
>>> from the fact that hstatus.SPV is set by the SBI when interrupting Virt
>>> mode. By doing so, if the SSE assembly handler doesn't clear SPV, if a
>>> trap happens while in the  handler (page fault or whatever), upon trap
>>> returning (sret), the execution will resume in virt mode and it will 
>>> crash.
>>>
>>> The fix is to clear SPV when entering the handler:
>>>
>>>     li s5, 0
>>>     li t0, HSTATUS_SPV
>>>     ALTERNATIVE("nop", "csrrc s5, hstatus, t0", 0, RISCV_ISA_EXT_H, 1)
>>>
>>> Also, try to do that as early as possible (ie right after saving the
>>> registers so that any trap happening early in this section behaves
>>> correctly.
>>>
>> Thanks for catching this!
>>
>> Since the PMU counter delegation series has landed in
>> riscv/for-next, I'll rebase the SSE series and post v15 before next
>> weekend. I'll include your suggested change to clear SPV early on entry.
>>
>> While reviewing the entry path, I also noticed that we don't
>> preserve `htval` and `htinst` across SSE handling.
>>
>> If an SSE interrupts the KVM guest exit path before KVM has saved
>> these CSRs, a nested trap into HS-mode could overwrite the original
>> trap information.
>>
>> I'm inclined to preserve both CSRs as well, along these lines:
>>
>>       /* Entry */
>>       ALTERNATIVE("nop", "csrr s1, htval", 0, RISCV_ISA_EXT_H, 1)
>>       ALTERNATIVE("nop", "csrr s2, htinst", 0, RISCV_ISA_EXT_H, 1)
>>
>>       /* Exit */
>>       ALTERNATIVE("nop", "csrw htval, s1", 0, RISCV_ISA_EXT_H, 1)
>>       ALTERNATIVE("nop", "csrw htinst, s2", 0, RISCV_ISA_EXT_H, 1)
>>
> 
> Hey Zhanpeng,
> 
> Is there any specific reason to save these ones ? I mean, did you 
> identified a scenario that involve htval and htinst being clobbered ? ie 
> can some code be executed in SSE context and clobbers these ?

Hey Zhangpeng,

After further debugging, my problem was due to as stale openSBI version. 
Your patches actually fixed the SPV handling. Your assumption to 
save/restore htval/htinst is also correct since a trap clears 
htval/htinst. So if an SSE event happens right before htval/htinst is 
saved in the KVM guest exit, and if a trap happens during SSE handling, 
htval/htinst will be zeroed adn thus the guest saved context will be 
messed up.

I think you can send another version with only htval/htinst save/restore 
but without the SPV clear.

Thanks,

Clément

> 
> Thanks,
> 
> Clément
> 
>> I've run some basic tests with both changes, and it looks good.
>>
>> Thanks,
>> Zhanpeng
>>
>>> Thanks,
>>>
>>> Clément
>>>
>>>
>>>> [...]
> 

