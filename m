Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470717;
	b=Gywatpq4PAQuW7WV303nLzwj0SZLxj0pVWB6wSTrYuo/pHlX5+shn0E+5Dn31oQJTyDS
	 CavwO2eBn43vAIVaXTfMnl5HCKeQG7HPLVJ5makfjuk7o0SOrv5YZ3Fo0GrJqojxuUHqx
	 H3o2+7vHC98/VXaqsKeViVcVS4IzQ9CDnzWkPTtgu1hVnzhozXYhDhvNLZ6f1qVvNkiJQ
	 b6JQae9C3zz4ciuJe1nlfY7DVyntWVBS/YfR10RYmS+X3CGX6e5jzOXUua33SW8/X1rSR
	 jnlZe5cN/BBtrTDdFf9mPpyKfEBUzE1xcwKV3IUbdlyWNHM2H8MlYkDoVGSAazEPgWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470717;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=aDZLtibfAA6SIh6MT9X/QLLn9rufv8O9XON1ugd2MOc=;
	b=2ftOzj6UJDiHWFTx7WQ3b2Z8VPIe+sBDhQlzyn3LxefP8MZY6gC7H4SH2vdLmzobsYaM
	 hl5WIlQ6HcIW32l44/VD/RXTveXGDy6LfcJ5T2IoNLFi9KXW4KMnZLGtWt70NQ0m/Icni
	 meKXugpQm457GDwLIyxoeW652ZeGObF4MOcvjFAqWwfr5DcYKX+0+KAhBy3mfpZCXkXTz
	 mdKc/br0ubgg3cFo7umXrVJkxRAqdN/YVDv5dR1J1oU78z76T0nqe8Rq5/U3I4iBU4ewH
	 dFTcImZIPWoi6lq+LIdJOT5WDZAJbUNIu47n0Zz91avlFGIjhP/YhGwHjD9Iutn/a3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LAfgA7IG;
	arc=none smtp.remote-ip=95.215.58.75
Received: from mta1.migadu.com (out-75.mta1.migadu.com [95.215.58.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE869606A320
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 01:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE869606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LAfgA7IG
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=doKgeDlIwuZfClrBp8n49u6JZWC8D6b3VmH6d6UL8Y0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797470715; v=1; x=1798075515;
 b=LAfgA7IGPwGcPJM0Svav+KNqWng11Y2wcE/hqNMVjxLKWnSxzUSmmSWPjJfghEmkzq7m2WMz
 9Y9Taeb6rxYTsFDOa6cAVm7bE8ecOAZENXxwJLeJDW+UdAC1hk4x8AkJ2MxUvBIFXUeApifb+xv
 tg3hUlKL3pXJHD8gbGZj4k+I=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 628353227a7281f4;
	Thu, 17 Dec 2026 01:25:11 +0000
X-Mizu-Trace-ID: 628353227a7281f4
X-Migadu-Flow: FLOW_OUT
Message-ID: <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>
Date: Wed, 16 Dec 2026 17:25:05 -0800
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
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, ljs@kernel.org, jannh@google.com
Cc: eddyz87@gmail.com, memxor@gmail.com, mhiramat@kernel.org,
 jolsa@kernel.org, akpm@linux-foundation.org, liam@infradead.org,
 surenb@google.com, david@kernel.org, vbabka@kernel.org, hughd@google.com,
 kees@kernel.org, mingo@redhat.com, tglx@kernel.org, x86@kernel.org,
 gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
> On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
>> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
>> I can rebase onto another tree if preferred.
> 
> Once you respin the patches 1-3 should probably go via tip tree.
> Later selftest/bpf can be applied via bpf-next.

Ack. Will do.
