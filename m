Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448693;
	b=xmCCP2hu9Jyw8HVM3TFnbhyaOMq6QvEYQpFD3OAwDJoaBOOXXToSHmD+rLJUwDwgzBrM
	 JIMn25WuH46sVJ58mhZm+izqyfTkLzr7ZaF0YCLe88pHljg1RcPPYY/OLnuDq2IOulV0l
	 2Q60azFmlJviHjpf9H/VXZdKtFtplw2ElSBfB1+XKo292kdAC5mhPMiWvaeq/5o96rHn8
	 rkNqO/ZAHUVdUAT8LXkN6rC68E5Im0F+0AqsXCuGW21A6G/3YO9YyG3xmQPCOCy9SzJNC
	 bKbhZY81Z+VXdaNSYwlimlI35gXEKPukAsoWHxz3M0Cdt2paX8lShDatVFpfRLjZ3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448693;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tSa4VM8zOEV2YQ+OTS6OmVCwOJV/vaHWk18//zM4Ibg=;
	b=DRJn/dUf5NLc7L+flwJTNiDR5epCTCEvsc5kgZz0HfHJmZN8zu33x0Xu1cTMMxtYc8zl
	 BHdFldgsNN4+K+eHCtCDNV4xjZwOG6qPFKYW2zxdx53EZUdErvM9iREZsw1Qjl8Jt06E8
	 pP0xWzHVePKqHX0+9N1JlLl4J6ZdQDn/nVd97r7TPCovmb1ufB73cN8L9o07YPv52tDBz
	 JU65mEq6wTn5G8lEaANwsX/wnRXOGshgflPoo7m9RIw5Q+a7jVK9vD2NGyEAnS450aMlZ
	 fuOkc9CHGqaysFK08ZoTStqPP5Q20P9IGtgxP18XZfVmH08DJ9+hEfisoW/gtdvB+Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FdkubHld;
	arc=none smtp.remote-ip=95.215.58.81
Received: from mta1.migadu.com (out-81.mta1.migadu.com [95.215.58.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B0A7606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B0A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FdkubHld
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=I7n0Gb1hVA9JR1qUUqf2XYPX1Vwf4F4qkiiXI/MPmfc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797448690; v=1; x=1798053490;
 b=FdkubHld0pzELKWXn33/Zgd1capZpjM4Ya9LIEoM/dR3iQ1oSfczahfLlcZ6Fd8s4P9ZI0SU
 AQX+IiTM0xrWQeFuFHPv9rHi6pbIqCqnKx4xkHzvnSHh3hj8REj7XDiVy0Jic1RBzQJ5ZAP2XJ7
 XDSsO2HiCzhFYvkzUtjpMZXk=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4b986c6c1c5cb23d;
	Wed, 16 Dec 2026 19:18:09 +0000
X-Mizu-Trace-ID: 4b986c6c1c5cb23d
X-Migadu-Flow: FLOW_OUT
Message-ID: <a40e3f55-ca65-427b-996e-10d1f9c678f7@linux.dev>
Date: Wed, 16 Dec 2026 11:18:03 -0800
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
Subject: Re: [PATCH bpf-next v2 4/4] selftests/bpf: Test uprobes and fork()
 with busy mmap_lock
To: sashiko-reviews@lists.linux.dev, bpf@vger.kernel.org, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, ljs@kernel.org, jannh@google.com
Cc: alexei.starovoitov@gmail.com, eddyz87@gmail.com, memxor@gmail.com,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org,
 hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org,
 x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <20261216034126.786115-5-jp.kobryn@linux.dev>
 <sashiko-outbox-272020@kernel.org>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <sashiko-outbox-272020@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 7:55 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 10 potential
> issues to consider:
> - [Medium] selftests/bpf: detacher stall and fork deadlock in
>   test_fork_inherit()
> - [Medium] selftests/bpf: missing MADV_DONTNEED skews hold_ns in
>   hold_mmap_lock()
> - [Low] bpf: multi-line comment style violation in test_fork_inherit()
> - [Low] selftests/bpf: 32-bit AREA_MAX and size overflow in
>   hold_mmap_lock()
> - [Low] selftests/bpf: unadjusted insn read in start_busy_process() and
>   child()
> - [Low] selftests/bpf: unchecked division by zero in hold_mmap_lock()
> - [Low] selftests/bpf: ignored MADV_POPULATE_READ error in
>   hold_mmap_lock()
> - [Low] selftests/bpf: error paths set sh->ready bypassing
>   start_busy_process() check
> - [Low] selftests/bpf: uninitialized status read in test_fork_inherit()
> - [Low] selftests/bpf: TOCTOU race in wait_for_hold() between in_hold
>   and hold_seq
> --

The potential deadlock will be fixed as mentioned in the BPF CI reply.
Most other issues seem fixable for v3. If any are ignored, I'll comment.
