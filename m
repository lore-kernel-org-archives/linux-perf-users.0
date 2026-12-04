Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356923;
	b=eDHIVavtW6HTNapin6kIDodh458MV4zuB3ooY48XKt9wxNgG4qAs/Mp/7MQNI7oHdWRM
	 P2OZD15IgbBTzMAPlut3pZFnrd9B0EwSv5TYqiLmFM6J/Jtthr/X11ubZEaroJygYKih3
	 7ur829NXmu1epZmvrrDeLsUNvEruobUK28fQ+eThscU9SePIRL4NRKvJzSJjnltincApU
	 ohQ/cHwud5+3mT5mICwTUZQlk2lFNZQKGUahATbfu5xGwCnIMl5DZFkjTjUgrc5NQlIom
	 Vtmca4iNm8IvUuPN+FrOsS+65ATZUkmApl2sYg7tei3TV/fTAjYfAtq1wyhybr68zuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
	b=aixCCJ3l1HUXNhZvivqQiZfiwPBXFVDzavMs04FMdSIaag1GZY9oe3QYluYThZ9hrqrs
	 JgXfirHBFjUOMENRDj6UCOe9gEngePHm+fekC+dEp9UQUru18xZerE6inJz1j1d4CyPWB
	 S73MXYZkhm8zLT50+2m99xpjRU/GMY+/ug39IoRf5umF6T0ALbXvL+LIVn/NnrAyTE4NR
	 0JlN7ocmEoOzGYGwPOy6F7+hPC6238TXfTkqqvamMM4kf1H+JjIcamEhD1mW9pbqqZ/aS
	 Hwq7ecZenqRi8QP0hqewAvoiaoxxWW/Qjr7y6imimVCuJG6wvVPb3GHtSv5k4nG82WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q5dp3bj;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A52606A32F
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 04:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A52606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q5dp3bj
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso364642a91.2
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 20:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356922; x=1796961722; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
        b=0q5dp3bj7kFe60IqDIeRDNGon7prEL+XSEAc0fF2QHY/1rGmKCtWtySS8km+1JHJ71
         HHuKWq2e/rHBFPfrEX4h8MaVscPrEtZXna8qzbFF5lCdjEo9kh2gGufE4mVzr+XWAW+1
         VaOb1PyFDArFQD5bEJU0nUdEeZr+h887KkaCLiVyUs8sXIwIVMH15Ojid4SPjSvQOQk1
         AYv2TokZGw7hrbjCTMYKrnBaGt3JX5tpB2MFCayxi6+JAY9BE/ABWx5pxUB2o4lCl6Ti
         Fgco3E8YBVIK6OtqcMH/5Tq+HkAd085sNr+UZtNA3HfO6x/rJB7tWyOaI64c85cvJJWm
         X1qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356922; x=1796961722;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IkYzfrDO8c1R7Fo+da9vM4kkVNBIZnIAb2/tK8KrV8=;
        b=f75+Osj/ECLCVJs8XsuG5ePAG4xd69cnh8y3XtgMLdgrm+ea+VQyar0U6fzLh3HYpH
         nUCCHhFwfcAwLPk+xCNDsoCjpKgLwWBJr7Rst1SjUet1r918bWmzX7f0W9sA9P7koeNV
         MmcZ29KYlukRpGZ8mjYJcmQVn+N7s1o775JyTBNHqJQaTt2iCqbIv86WGlwLWgZ1IZtG
         s5e3cHSNNnEjh4GWo92SPg451/S1wgvz9WKp5wL3gdcg5QJA7TweulzdoUn2MWemv8hd
         54qo2JKLjVb7muiIHmU2+GVmwGeRgyHwDQeaSJkEs0LMN6J+BQiJnN02HkiZl72ugOM4
         YDlw==
X-Forwarded-Encrypted: i=1; AL+hErFkjIlRnBq6eXKEcMgqMU6MhhMdsc7UX7m9B3oDG7efZv/3n/7aB74BBgfdwth6gmjWTVP+sIi1JO3mxJbc8Lst@vger.kernel.org
X-Gm-Message-State: APuU4Z/aYeKSxnZi4BmLgmoTOOxBZ0THxVRuTOUYtB3EIYR61+Gnwkgz
	9WqEpRp7y283yqpI++FzliLCq6PiANXJG68H1AgaVYnGycZBvyy7zdLw
X-Gm-Gg: AZFdTZdaEC8bKSjA6Uf+d8UmU7Cp1jslC3fXuUyZUSkAvsIioRva2duycwwoxkpmPji
	Hb9+mwhL0m3UikAFBQbSROgy8A+q13kpm2ifyOyBJ+lvqnpmw1fun0ydjk6B1XEFEu1peQbdx3+
	LbgpUJ3c2fttAtJQSqRMNaqPHS0BYvOcZkO8Hj74k+XJlL6R/7HLXU61tv54YtlOjs8CnKbYI0d
	4ld3uXLaS89EtiDAbSnW9PlNTtRe3FYz5stQUK+5a2yXTes7DPt9AOKUzdM1BljOHV57P7IETyE
	fYJJ/sc8G4hgw6QFMF2e1s1OcysoaeDID+3uyoQJ09f1rBUkp+vQU04Oje+Sy4mv7w+1uKmkJ2B
	WhNaoopbfi15bzpIkBXhzGahmlwPLJ7oHQGUl2k7lkicymbcHtuuZ8u6D3Pr5A9PjQMhTx0MZeY
	uf+Z6W41kV9I3Mx+BrVxsW7pQAG6jSlIBe245TZ1hWGfB9DmqdqLgtJsDaaVImJVUxCL8t7D7wZ
	hLZf5W84IBZL1yPj3wgZ+ZK6OFlc164/YRX+UQ4mR6CT58/3ijp8GRR3nHDFCDSgRyX43gWxtbb
	OJ10Lsj8C7/BBQPCVMLalfyiodG3XM0Viy8TOERlOc1QS8BNYo0JaDekSC97otDyqOLCl83qEv1
	j6QhNSDBtkBhW35Yi7W805wFWqfK1OtTRVw==
X-Received: by 2002:a17:90b:2241:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b5e067825dmr687212a91.34.1796356921571;
        Thu, 03 Dec 2026 20:02:01 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm6994057a91.14.2026.12.03.20.02.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:02:01 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 04:02:00 +0000
Message-Id: <DNBNDSJSGYHX.1AHY82UXTEESJ@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu"
 <mhiramat@kernel.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Peter Zijlstra" <peterz@infradead.org>,
 "Ingo Molnar" <mingo@redhat.com>, "Arnaldo Carvalho de Melo"
 <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark Rutland"
 <mark.rutland@arm.com>, "Alexander Shishkin"
 <alexander.shishkin@linux.intel.com>, "Ian Rogers" <irogers@google.com>,
 "Adrian Hunter" <adrian.hunter@intel.com>, "James Clark"
 <james.clark@linaro.org>, "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski"
 <matt@bobrowski.net>, "Shuah Khan" <shuah@kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-perf-users@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 1/4] bpf: Add log support for perf link_create
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Leon Hwang" <leon.hwang@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
References: <20261202153739.57959-1-leon.hwang@linux.dev> <20261202153739.57959-2-leon.hwang@linux.dev> <DNAPR9T09HR2.20H2H7CUY4ME0@gmail.com> <ff1ab41f-f6ec-49bb-90a1-5cfb9277f52b@linux.dev>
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

On Wed, Dec 02, 2026 at 10:20 PM Leon Hwang <leon.hwang@linux.dev> wrote:
> Perf has no equivalent of netlink extack. I'd like to pass a 'const char
> **errmsg' to the perf attach helper, so it can return a static error
> msg. On failure, BPF_LINK_CREATE can write the msg to the log buffer if
> errmsg was set.

It won't help.
