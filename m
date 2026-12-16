Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458898;
	b=k6RHvGa5gjTqDJYd2AUY0rykxnbM1RfE0aCcTQEKV7Y3Sn4nWKSKAAWrShEe0TDl+XfD
	 s/0XliocHvRpHwrTc0iZaVgRAVJEz03EvT5ZwSO9bK83NAnefz1+C+qREEuEGXA1M4J9C
	 NYgOw9MuPWEfjMIwSyTjD+aFVABgWznxhuvZ9LJUCgy39jiZKw3gAtEwocn0mSJAtdfVS
	 eHV7adingq1HtyonpleaBvwIFU9nlwX1dCk3lhdgz2so+5oJ5laL/+IPPDKQPgYfo7kvd
	 pImNsywgwBt7YNiNBVaERiVnqwOceIikFLWlF3TdhV3Mt9Za75rjYIyv0DL9qozo4vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
	b=k+o0lkAF4F/BayppMdJZe9YpVO4nMsio1cT7n/dCvm5851WtiWggfC890794M0BnKTxL
	 wK//W7qtgqpx/6LzECxmsKGULBJRGpkooWt3jkaNBdXYmNkKKHESKhLS3CuF+Bbl3WnAN
	 FSoVH3eBPQcM160s8u8GddbSCd1EHTd3Su58tycsrmHIEGiIE1SGHjj7TegG6EY961IVp
	 gURPWf3bBIRrSW6NWDR50OcU4pTist7FjmyJ3HYgDChMsfLN9/IBvKU0nawqMzP82CmpI
	 AyiaI+g7eVapKqPTaJTvtMFs+Ojn8QtPQ1bd9fIQdQ1XglRwVzpYllbBHin7ltRZe6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCNKsD7K;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D779606A320
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 22:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D779606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCNKsD7K
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f01145a64bso10735e0c.2
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 14:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458897; x=1798063697; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
        b=rCNKsD7KkOPdNGHeoFoNF7Ruv+KkcfiJoVDINGw2odplNW6wwsFCd+eb253rsxS+Bk
         XyzQ5dY+AhpAS+NKrgC2VlJ2phveTDiO4L7R4/JZj8YOEN8KGumTg7yLSEW1FCsvuxOG
         kb8a1petCytJR21AzALMQ5eh21gSeJt053NKyyBKequIioc+vzLJRAM0AbH5WRvyKdpw
         XEXIxFqxNVLNi+FTQ4oeEY9V4h9Ju1BD+nDhFYStHhRmUy06sN3ZglUGA7BPp+COXhdV
         sg8v2aMKbjCcgW7odQxqaUCItqaMsJxzLxrsAw9h0/dQyPMvZHa9qGO2gz5GNsMcFJ2Y
         4t4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458897; x=1798063697;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
        b=ezPYZIsyC+gcJjmrKkmLVbFCV3W79hVtb8Eia9E/ZtkmqIAFyT7VkU4bxbieGqVnvh
         QPSc1PIS7t0LDW8F/zhms6naSxtdwavkSsiVhXmcQstDCQA++oHe4y9BGevuRWj1pSN+
         Sg4b6i64HxFr77uWrJS7n5Y7X8NUKpTms1b5GmXscgz78VxlYWj5AFhxCPMK0v/JYYd4
         NG7toqzVNu+gjlkKcZGUPY7LMgyEWYWDeLPfrp2XJHlrT20c5epGRS6hOXxePXjZOI7o
         Bp1gV3KroUr7nC8JhX6ysg2QPo1l4ZiKvtChFYYm12msHs1HGERkqwZwjRBrnQKQxzcs
         tIFA==
X-Forwarded-Encrypted: i=1; AL+hErFWHgISfdTVRhN5cdYtCkKGLWK+cX0GPTtcQQJJ65dup0MFOocchnJjNmn9XKALTlvlDZUcylc4k2QFLZulzlzK@vger.kernel.org
X-Gm-Message-State: AB4q+uG6YQ/wAfu698AVVWM1uMrxnYV+cD8DRJtsCVXMWMLLfmg+Hp3n
	dSvjwN1E15MIvC+0ZKK2hhEOY7rcgcVxOMyYhCD8zWXGEBLerjmgsGzW
X-Gm-Gg: AZFdTZfHuS4hi9jdJtv+QDg0pFNMQ359FCRMbECuKfYGGCBmBXTYPdHfCHGYlHWdzQb
	5FHFAOpfYXzTYsp8gAnVH5xyAXAOn7o63Zz8jEmzKkiJiBrHFejJHScqhnwlCN0nYRglvya5W6p
	Kd/mQh7vMJvZtfbZGL3mUm2y50lKpTObgeJZgASG/uZNjM6fRehAeDERoPF3d5p0adEf1K3BbW/
	WYqABmjxu8Wbztl1lOEecCMqMv8LfeYpoTTZRmE/dAWpzVEwH1S1tProRPs7qJLxuMthkQPU4b5
	+hbezVwEd7x+033JtNf7zOsh4lzdYGfHIHRxyNw3QlcsT9MDxPRWsdhD5DzReiEogY6iliZzUEB
	t95IvADaJsbgnhFJxCN0Cr3i84ZT5wrhYneBVvMxEd+jUcmEELEKg73YhtQzSVTwx5p6PI4ug2Y
	dodbYpj+4es/KGKz9wZ2APIS+8EFXLvfer/XFZp76msvOHWqmCg5jy9pJ3IwiCJvlSVx0iJC71m
	vEThK7v3Css4updHa4h1+kTQgph3dD2ALOU5FNzNPlOxK6xDjiSc7/+uwwKsjdFn0+7oBCTj7Jf
	dWB3RVhDQtqJ7XttJvWWLGY05DCdsZgfQ010hCrkuCGqHP2vvI0y6+VojfQiO82ZwVe40NQ+JiL
	idf6vrY9TwPyBxNRS/cr7/2iE1K48qFgGpeXZFON0aPMx5Q3I5GWQkLXbm5d5qr9hvyI0gzm5HN
	Mx
X-Received: by 2002:a05:6122:1c84:b0:5f0:4b92:93ff with SMTP id 71dfb90a1353d-5f1ab6d506bmr2248340e0c.20.1797458896949;
        Wed, 16 Dec 2026 14:08:16 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b013fbsm1766006e0c.8.2026.12.16.14.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:08:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 14:08:13 -0800
Message-Id: <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
To: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>, <bpf@vger.kernel.org>,
 <daniel@iogearbox.net>, <andrii@kernel.org>, <oleg@redhat.com>,
 <peterz@infradead.org>, <ljs@kernel.org>, <jannh@google.com>
Cc: <eddyz87@gmail.com>, <memxor@gmail.com>, <mhiramat@kernel.org>,
 <jolsa@kernel.org>, <akpm@linux-foundation.org>, <liam@infradead.org>,
 <surenb@google.com>, <david@kernel.org>, <vbabka@kernel.org>,
 <hughd@google.com>, <kees@kernel.org>, <mingo@redhat.com>,
 <tglx@kernel.org>, <x86@kernel.org>, <gourry@gourry.net>,
 <martin.kelly@crowdstrike.com>, <andrey.grodzovsky@crowdstrike.com>,
 <linux-open-source@crowdstrike.com>, <linux-trace-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261216034126.786115-1-jp.kobryn@linux.dev>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
> I can rebase onto another tree if preferred.

Once you respin the patches 1-3 should probably go via tip tree.
Later selftest/bpf can be applied via bpf-next.
