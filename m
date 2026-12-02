Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183371;
	b=qhwvQWgOme+yhw7eA1ax5XtzlvUDNaRX5pRA84n03QExzbjszCPadXIXU81KbrzR0Jr6
	 a3TVhfca9D3X9kKvxSeul3GW+c/l4EBH0ozs+mrNoREkw7VtCniEGW+kUeDXYvWDMq/Uf
	 1EmEkaVif7OV20sXbDfvrAlt0+gCOYzw2/lkIcoXqB5ZYvr7wVsLgtWGz6FBOsTtaY3Iq
	 otsnsqesy9x3wm66QbmJSZ3F0RLqfynXXBk2VHcNNh7bDanL4JOxBc/Nt1vv+cwT2/o37
	 errpXEPTe7eaGxr77c6NpKtxrhVyW+cPoNAffwRPA2cnUtKoThKtISVraFJHsJKyC7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
	b=iaGgOSZICE7PXikCOmgoQkSvvWIJ5iU+BDR+3h+DQtlbHUVErYMrGLyiz2/v8OF65pGR
	 l+qyjRUIjcR8C775Bgrm5LLYgHusv3vbABaVetn2ATBnrPVKn43DUA3Gz8I41tXYjwEJE
	 73r7VFRQGpTAgLGM/hi9dPhGD3KnU42ED09qhCcUuhvhtkunZrgcfFWYjb3cMaPNppD4N
	 /v7WQ8UqTqpFubZ0SmaU4JDAjnrImVo/E7lepA0Mtr8RfbeOdkX9bsVtI7DhTWZhD3TmS
	 nyCvOtS+41U0lmoGCNLgOW3Dv32HK0MsVlsZmDEckafz+HowqMp9p0nWJOZYar4zyEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8855D606A327
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 03:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8855D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so5015597a91.1
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 19:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183370; cv=none;
        d=google.com; s=arc-20260327;
        b=WjvVWuMOQxRBGaoZ0YQcdqG0J6CbyT4PcAvFcOI8Tx+y8ILhO+gE2t/+VOSigcmx+M
         meAovpQNZypCJnZrUypi+Fpf53ej9I4otTowngBk8hiePS2rrS8nTAiujBsRPTe/jCss
         2J8WelwVJfJIlBezp/eUE0wuZLFjJS2PWvISY6lJFbpOmlF5NCNZaV3JSREi7rWCYPFl
         x/0xukxBdL2acJ8lzhgsm3bDkQBsM8DAlFbK+CF1EEm0pxJN+xzQKC4X8oI//F9vpRSx
         mMQPBZi64tKMTSdy2JJgFDm/t0GitCCHnL8Nkiys6+5WR1gorW5cHRThsKgr7Gktb3ED
         OE9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        fh=/aYUasCtc7xu0x007akSQwlirrJVilajRlJzaAUt5h0=;
        b=c4Uqlg8UrLWzWACn2MjU/yyPRCkb9cqGT9/h3JkdH2GrSPvBaoZxbcyqsMBASBPhtY
         8TwKFzfIjbV/GilV9RCC/ESiz9NkOPL3+UvZCXFfJHr6FuD7QGKKVIoEl9Q0DmbNaHbf
         /kGAoQZlDzWf1zfVYv6Aq+QEOOay0bl/DspWe1ekytrwmlEk7uBLZRtmXzQo7HOFKsmd
         42040XyAnyZy5GXT/O4tNI64CWM2heVosfn1HbY7+Gjn6UCTZU7te6FI4+JNQvSgwLgc
         bhwBTJ/TpUP0Tj2WIciJXnDlh9fgOkItzshL0sbv21BPjeY/YDker0mO9Znxw71cPn1G
         XApw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183370; x=1796788170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=Kbti9Ie1utI7+hkLwTmrtVdTNwjYnznrPdTe669C01pYyyvJwoZldN1C+1D+vn4dOo
         5TKl/DEAK7Z9Y8YRG3nDInD7ZJKhZhAaPy/5bN8tCSNW3gAHlL9NLbHfNykY2qbK1yiM
         kuOXo+VE7T3t1o+mkaGY3zyBKefP8/C6IixI8UsrF4UFE1+DOgKLIqGgugRI7RsRflHS
         XCcefFeTop80zuJ7K6nep3r8ek4APAY9QN8A2YUwQno/xWb9ggx6C0M4aXPJc9NLQORs
         PxY1JX24wJwblaGO42nSedFr8pH9ygd0rmvBqat86A0gtW4RLfpzOsyvhM4UaD1q+K6P
         Ob+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183370; x=1796788170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=d+CQKhKNHpxHZpGUMIIgMu+gHdsNvj20O1ygtwwRplfEDQDNIdu0oduylwkGLKqZeW
         MrbCkSg8KhEuwrGrpQVKZeWP9tRyd0xjkRy/duSnbcd4bDdHvZJkYUE6Ayp7YDbYedO1
         OJfCzHf2CL8VIJ9JKbG4Y5y9aLbr6HClis16EIkZZTiG1W6CuUGJzkJHhWlbi8Ie3FdV
         T/6pid/SbiE88uytiPDm4thQQ3nuk7ndMZun1MWxITkzWBnzl7C9wtTq3EzM4PtITahU
         FQX2doqiP65QX+AOBOIxKVSpVgKUe1rulSZf18/vKqPAvAPgYrE+t5lMvcSl402CnaQq
         VGBw==
X-Forwarded-Encrypted: i=1; AL+hErH23VOWOi1cqJmajtGJQg8gYt+iYnYfbmE8qQ2VdFsoxXOk75fJti43qN1eMrptq7SPexjRNTLihWAIm9wN2jp4@vger.kernel.org
X-Gm-Message-State: APuU4Z86cJby56Pq9Lkrns7CmrjielM3J45RsOZiUOm9DE/W9W2USwMr
	uQX2QOfmagXBS/HzgFnA5BmW7lK/7gPoa52vsFq14liOOKlSv0Q3QyMIhsi4vCatmfQGMAEjMjo
	sZOLEsaGyGnGY+2MYFr1tfcqjhrjvtVfgDivY8Nsd
X-Gm-Gg: AZFdTZdHK1aZV7bWbe7my1tJYrjrmhGztQkUdkuiGP/93bsAqFWBm4XdmybCWiK6R19
	fka+lsGQXwlMnK0CXO0DiLxtuzMm2IqQ3f6qrldHXZ6yQH3pJx/6UzSHeUABeJ//p/KC4ax1Uac
	DR02UUB/zKa1LBsnFmOvkFF/VorxB5F4vat5uoY8AtpLqradRfyyO+9NYE0TjNT/nr799ZhnsiB
	n1Jm3ZWmsbtlCUY9I2nLqeMb8iiBIJvlNedVIo5oHtBeZ7q0MNbQ95NtzNLSQvFeIPfohDjNl5F
	CTXGsEP1cLs8BDifNvjLPZhqnB3HrosA+bS3qi8ceioUs/fSHGvr9OrWCoWSLJEk0e+N5wrjhhj
	/AE+3BwUL74htejAx93V6kLKc+E3h2yg6etKPAyXlnAZFZlxzNEmi7vJ9TYM77Zw2M7aM
X-Received: by 2002:a17:90b:1801:b0:3b0:9984:18c9 with SMTP id
 98e67ed59e1d1-3b41c8e16efmr37426913a91.11.1796183369704; Tue, 01 Dec 2026
 19:49:29 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:49:16 -0500
X-Gm-Features: Aa3M54rT2qnYy7emnbXES_ZTDWJYVOtMkgXZQVmc4-TDaeotIlxuH4o_hlxcR7w
Message-ID: <CAHC9VhRdwy2jBUMhBirO9PocVdD2Xm0d7fwUphxn1be4k5ESkw@mail.gmail.com>
Subject: Re: [PATCH v2 08/11] selinux: convert VMA flag tests to use vma_flags_t
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, 
	SJ Park <sj@kernel.org>, Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, John Johansen <john.johansen@canonical.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, damon@lists.linux.dev, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:11=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
> SELinux mmap backing file and mprotect LSM hooks.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  security/selinux/hooks.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

As it doesn't appear this has been picked up yet (?), I've gone ahead
and merged this patch into selinux/dev.  If you would prefer this to
go up via some other means let me know so I can drop it.

--=20
paul-moore.com
