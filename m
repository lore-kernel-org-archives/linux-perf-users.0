Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616461;
	b=Yo0kaUDuEyQEe7Eil9yWSooF7oZiD3EG4L4aV5dm/9Nf4JsB3h0FL6yP9llp2T9nuG+W
	 fcAQRNTHHPSyQof0wF1sGCwp5gg1sP0XvbGLwXZ2qMp71D2QGMZguEg5ny4fWjfYhDEDe
	 lP8DTrqLwiPFr6w7iGxCqluteLRxF+Fxl6+p9eZeWAhLokJPIfO5E0KQM7Qf7OSnsSWyW
	 9telPgAqxbOgRcOKdpBb+E1nFhlcaORFsrOQe+/pek0THx1mQUglpkENl2CSS/m8KygwK
	 u/oZmeVptpOVinyz8HXCv15gySECB35bkK/z73nUTkt899bZZ1iGzbzBg5Q+ahJotCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616461;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nBiPN0Uuro4f3APbklTL9ewoqKeOHd3L87oxbeclRQw=;
	b=5DXIE1AVvvd8PbKJTkcM/OWFyCvf1CENLGtC/B//9zS+4XYAVLTE8oAFdaEJmZAgCuvM
	 pXuss1mziZf0yIsMkh7XpjrvUXU7xJZnImYRBP2AsYcEJVyNRxOPw0wg5QVi0CUpv2sGy
	 /NaROCCgd++NrsNl0YnRgWSdnUn4GED4xXpVo5tAEWZ0mH4k3J+UxN+Jb4xRkUUMuVPfp
	 YHq228DqmgFPs2hnSjePBQyMaq6RCw/psIQusRZfDzvpgMKcM7ksZ34R+ngoIMG6lil0m
	 Egomr6DrF7G53PjEGCgZK3TYlod6p67Nv1/f1fdK7Y26MzEXH7wUjWTH3UROJg7ebrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dqLRFsqa;
	arc=none smtp.remote-ip=91.218.175.4
Received: from mta0.migadu.com (out-4.mta0.migadu.com [91.218.175.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59D9606A32E
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 17:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A59D9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dqLRFsqa
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4GONGmC8lmQkmXfY0mA5PdRnODbf5pz0gMQ0BUf2gxU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797616452; v=1; x=1798221252;
 b=dqLRFsqa2MkpVQOxdTJ5LWfvLobKRvCmP2nzwTeJSfzRw/X5v9ovwNtijqbyEGKBIvEdlo5U
 03ER0l9EhnZvX82HFBLPhyUji9WSj+CwgIGWfnVMk/IARqt+3sRoaRvgwXbThu/LFj3vbVaJhBk
 qDO3cPNPQCIXqC3XV7piFl5Q=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 75f585b77447cb05;
	Fri, 18 Dec 2026 17:54:12 +0000
X-Mizu-Trace-ID: 75f585b77447cb05
X-Migadu-Flow: FLOW_OUT
Message-ID: <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev>
Date: Fri, 18 Dec 2026 09:54:06 -0800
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
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, jannh@google.com, eddyz87@gmail.com, memxor@gmail.com,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org,
 hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org,
 x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
 <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev> <ayVQdeotgdsx7ZI9@gremlin>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <ayVQdeotgdsx7ZI9@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 7:26 AM, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 16, 2026 at 05:25:05PM -0800, JP Kobryn (CrowdStrike) wrote:
>> On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
>>> On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
>>>> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
>>>> I can rebase onto another tree if preferred.
>>>
>>> Once you respin the patches 1-3 should probably go via tip tree.
>>> Later selftest/bpf can be applied via bpf-next.
>>
>> Ack. Will do.
> 
> Is this targeting 7.5 or 7.6? I'd like to have a glance over before it goes
> forwards.

I would say 7.5 as long as timing permits. Also, once we agree on a solution
and it eventually lands I think it could be a backport candidate. Thoughts?
I realize I should've probably added a fixes tag.

Take a look at the overall approach though and let me know if it's going
in the right direction. Aside from fixing the bot comments, the main change
is that fork() will no longer allocate fixups. I'm going to try and use
SRCU to keep unregistered uprobes needing fixup around until they get
resolved.
