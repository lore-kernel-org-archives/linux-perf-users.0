Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419085;
	b=TN1Xnyigh/cMeb9KdMtFBS3PkooXtCnt+1YCbS3J19w8SXgGYuDBXG6WH18gafmNeKM1
	 /qtcsNkQXTEp4qU1WlM/wZ1+3TYZnS2OkWipFSkIS/iBKqluWGcj9ytcZgG+PLV5jRtKF
	 +68LD/ezqeUHnie0BjNs0an2u81T+Rs/oyFGLtVh5G6atYfjYXGh2JGas2diM/YRMLNb4
	 p9ULidpG5Of33oaFfXa8tXdF2nw9GCwJYrWulKEXkhKSBKNkTIvOF8Spu+1UeNhY41fP0
	 +J7MOSvnRnxxaYcqg1f47MJowwJBby0GYJ/o61PdRVqBsJMTuSOU9WnvHpDBeQ/I2VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
	b=yXoyxYbgCYvV3TBfT89crKsf8NkZGYLQxiVIMsoYKGKXdHHqNARcnniodiboknWlrtle
	 /1UV8pBOgAZ3cSzYaK9F7lfLYBRGD/Ouiqa8ytYAIlZOaZPtrN4VL2JC87gBf/89Dt38o
	 OWFikdHHLHUKXA5LHkUJtO+MxsAD8gXOG1HDwsOYd8yBgk+0lfGBd/70V39sAYw1r6RVf
	 GGzBhLOYxN8Mgn+rDiCCwvS7dAa1CJoU6U/9mbKxsM4TZAPK/jN31f7HWU47/8fsOrtrm
	 D+R/TiRmk3weROg3cvenzdoKaUk49iEqkh9S9SLQ4jKeJTLtaH2STIsTK17d2aTO64A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipWNtmR4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30BB606A322
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 21:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30BB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipWNtmR4
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so13763345e9.2
        for <linux-perf-users@vger.kernel.org>; Fri, 04 Dec 2026 13:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796419083; cv=none;
        d=google.com; s=arc-20260327;
        b=YY/daRoLNMIM85Gibz8VV7trps90xDwVlCcsA27hT83T010NE3kwgMHIPuy7RXeL/c
         8h+pndc6yOrkR210erj+FDHVCyWcF0InPqMpMbFvEcnPIT5U8QkygMAT6Acg2/rdjO9i
         s88wwT6L11ncZ2eGqy39WHr1aaFqhfzn/H5dIfPSsI4sSHLYynfK4F1iBBKDVgCuaacM
         ZWUIP1YGYxafjMEbHXFvEwrfFA/ka0pUYCbtiY8MQRZRVkjwnFV4sK4myUYS2Tm3qhfp
         iMKqoGe8XwegYIxq8i/ieWDmB3Beh0Mmw9rK7ityJK3HwV5TwC4et+2Y0CtwVI0DaszA
         ycow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        fh=iBF7noGcqyPmKC/D80XzjVgtJEEHNVDBxgtF1/pav+I=;
        b=JslUlxrzta7lP7vPwDL+yzdctpNpY69siLO583rko53EJ5AzdOg7IjUqqiDMOv9P0F
         ssadn+ByPYZc3lHENAUljZWZHs+IXg6dr4Fk6p1MuqHd/A2cJaKxZhnr4tgqR7yCFqWv
         PrG+nNvqu3CZh7ZhJLocZk2Ca/Ny/o0jz9EQcE2cI1OIdFMSu+85o8vb78GD5m3TIKwl
         RudeAg9OUSYIioIUZ/eIITEFlujjnEPEl/r2IbDRi9I3y9dfqcUcUtBm5oYClqEiqJ53
         /1Y9fChss4DTMUFjA24lf5NP032WvGbhhzQQUIl5goLww+3P7iSGFgfXvfFqJm7iIFx5
         p+ZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419083; x=1797023883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        b=ipWNtmR4jn3TAoKqwo2W+5fef+roJB/KNYwxMx4/mDRrzLKVMy1b7lhnTbLY9jO9E5
         xWUavQ56CNcIg6bOx2ji36OdaDuy2nseelJu0PgaszN+P01foWH1rhLg7PyeGMfnvser
         fjaxk1i4VOVpmd0BX2gzMZ4KiQ+niMcstMeBuqISToPfvSl6YYyaOltT+mL4jVXqUexC
         omXFn2Q7VFnpb+YbO06E5jFLWNu+PzxdkXhmra0jNJcy6o34JWTc/0ZOkgd8iTHlEPs/
         0jvoz6loGH9+Rpd7OCoCacxYGg+OfolV27Hckmm4wN+z/7IoL8TzDOh01x63tV9gkdZJ
         FV5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419083; x=1797023883;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        b=MBghVNkIGhvHAwqmH6t15h65wW1JNb8s5oTVf1t1+9+cER6znWOggdyJ4f1a9lzHo/
         nPUTAJjQEXRyx6ZspsaUrk0YgLs9R4pwn/m1cmZKssfLtROEaTL6JfmXlpQms9gN/pQ4
         9iwp+vdZKd9Bj0J+5jiAxXr8CcynGG/w45xLL3SVjLOGbK58MzdvkkZ6bpt/QV9sCr2I
         wRIb0V/oGA2J+8I1X+6W7mu6IMaa1tj86VsCn/hZ8jMbduKgJG9tQBi3QyD35hUEhj8j
         LPY78RlqLsn23hCKOZ8w96NIqIFs+GnbWh6oXhULcaKB5bwuLeGy9kJxfqMg5MIGPcun
         qTfQ==
X-Forwarded-Encrypted: i=1; AL+hErFcb6PWWuMyZcINJrZ6+TTc+igZmAVw5lwSRdZbFR0oG5V6HyBVy5O4etjLaBzGoqs0ujXodK2a5z5GdN1vF5OY@vger.kernel.org
X-Gm-Message-State: APuU4Z+DNcgKinIFF1AhAEjd+xk8ecy5esEqDQ7HApAm03vKveEh1lSd
	uT0U1E/wHFvjhJ0FeB1qUaEQfCDaRgKpVniXBssyXFslffXKg3FkicMkL6PQMRQqdOFeYBXVvRe
	rGbMGj5/SrzIVRYd+b2LCP2L0e9JfcFg=
X-Gm-Gg: AZFdTZdWcWiXtkIEQ/hCKR9R21zhtqAJjm+7F13W+898RnDtHQ3hbYO8ab7amaNq8nw
	ARRATQkaqR9LEFWA1xpWXqnwjNDP9tqkeWgqfXNd6UAQpBSXfg2lIHjDa9u22qB3XCrc9EXJNHG
	E/WutFsb7o4uk+LihaxKxJoefo9b6d6cv4MDQuIyyWv6oFqHeTXmDya1onW0YRU0haSin6Ly10r
	LZYO7XcVAZveZ0nuuJhFen+o/UzafFL+9vZFAnOevlQ6oQNklbI5mQYF1FArcihRsyyUGCfr2BW
	pd4yc5zJl/W1adqCC4YXJVwU5pcDTD70IWoY4F1PZQ1amzK/P9fW0IK6i+ItYrvNd2ODyuvY7X+
	H/tcItuXcVCD1EmKg3lKpOYbmBvUwF/InLTqfcLncc1E/srlTpjAJGwLXPviWeCA/xjn+FSHwzU
	0yE7YeJPhyPM9sEgExuaC//ikwHb+20Sbn6Q==
X-Received: by 2002:a05:600c:4714:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bbeb850fa7mr63649945e9.6.1796419082793; Fri, 04 Dec 2026
 13:18:02 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org> <axF0VqUwSjUTIZWY@redhat.com>
In-Reply-To: <axF0VqUwSjUTIZWY@redhat.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 4 Dec 2026 14:17:51 -0700
X-Gm-Features: Aa3M54rfpDkN5MguQo_Jn-79sdCW5JjxaNu2id8WU7YZc3IHQaPUyay8GSci_sc
Message-ID: <CAEf4BzaV--9sZ5S8PsV21xX4SPf=CBktr7yimY1b4CD3LcGhWQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
To: Oleg Nesterov <oleg@redhat.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Jan Kara <jack@suse.cz>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-mm@kvack.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:53=E2=80=AFAM Oleg Nesterov <oleg@redhat.com> wrot=
e:
>
> On 12/03, David Hildenbrand (Arm) wrote:
> >
> > Further, since commit 83e3dc9a5d4d ("uprobes: simplify
> > find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer che=
ck
> > the VMA flags, assuming that a trap instruction in a VMA implies that w=
e
> > installed a breakpoint there. But we never install breakpoints into
> > some VMAs, such as MAP_SHARED mappings. If the file itself contains a
> > trap instruction at the offset of a uprobe, executing it in such a VMA
> > will find the uprobe, and instead of delivering SIGTRAP, > we let the t=
ask
> > loop on that trap instruction forever.
>
> OK, I guess this can really happen if prepare_uprobe() wasn't called...
>
> LGTM,
>
> Acked-by: Oleg Nesterov <oleg@redhat.com>
>

LGTM as well

Acked-by: Andrii Nakryiko <andrii@kernel.org>
