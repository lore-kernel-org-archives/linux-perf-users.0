Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804696;
	b=sRyDUcmNAHnJKzwIBL/MFBGqITxegtsIA0DsNpndylin0IDgqYxXj+0w4A6hbvK6rnSZ
	 jlXyiU5v3TnU3IUUl9cb45GeUy1t/Y3EWYZ20S8we2PnWH5i8jYph5KUJVA36FTcRf9xx
	 DGmZKx5TTGoYHUeWpOKOmFIa6PQCDKJbPELy0tMiy5Qxzodv0oneUcMhVN8xChDDxfwJh
	 WiaT6Fw4sycEwJ9vdEJSYKSlkGSijbdID2FiyufhJrunplPz0D30uPwJJfmh25txHA+P6
	 xwUhfjGS5IMWQhNg2LXjhkbg0VPTiUz4M+CufPVYOGD3jQ9ydON1iY0sRkc1xRQkkpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804696;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=ZACc6A9/so22X4kcIF3QiC03qnJPTJfVf/AwNFm1RIw=;
	b=shQgj1hbpaOhRVip3iOP9W3t7e3PFVSAjHu7Mzw8ftbb7Kt2fkr+3UyCJpQIYAspa6dx
	 8XqqidewYiFu+Nk+ItuZuWcAKX5Vc/yxC9Wz/JBKJgqnLNs3sL6xJ9qQY+JCNypPNN+Tr
	 ONVvvxBPt4SKGt+t/7x4R2i+/1c9cPWw0pUUo1TWW99bomzL021bbz088jHiOzP50RxMe
	 csjTY6fkV9GE0bq/pKsYKqW4UvNFTuFSPNMlz+O/r+D+aH0pBSNX22ZgI8Oowmodr8kKu
	 KlMeDXtRrj6jqfwNYsM65S6xrzlJVQ4SbIvmBUTn/BYeuqLExoj4eh0BrUYodupjmtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P6WxB8v/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE3B606A32D;
	Wed,  9 Dec 2026 08:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6WxB8v/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870B01F0092B;
	Wed,  9 Dec 2026 08:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804696;
	bh=ZACc6A9/so22X4kcIF3QiC03qnJPTJfVf/AwNFm1RIw=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=P6WxB8v/E3w5BOhTKRciduqA68XtRZC0vLOU1UL9KCv6P4Dy118ZOodgdkEhbVjaT
	 rvhSKLxpAFiOOTCFDMnA08AwDJB6hzX9j1KOCUayo2bDDy/GYaarknbb+9MzJ+lynL
	 TneP4xfLgQyk1kFmHIxsoTZyxpwkGedFh0WzrX4mavNf/mIRrpZ5Y42TlOy8kJH0+8
	 rSDYzsoeo+Gz07d3pYzJo1FeZuzZhV50pW2yQVcewQqBBL6L5t1kNDgcBP9aWKFADu
	 TwbMzcWYwpEmsSY+MC15J1zKXqb4Siu4MIThjo1tEsP5US8X9VuLqEA75zK3oYEtnm
	 tF6gKFroQ3SGA==
Date: Wed, 9 Dec 2026 01:24:53 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Atish Patra <atish.patra@linux.dev>
cc: Will Deacon <will@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
    Anup Patel <anup@brainfault.org>, Ian Rogers <irogers@google.com>, 
    Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
    Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, 
    Krzysztof Kozlowski <krzk+dt@kernel.org>, 
    James Clark <james.clark@linaro.org>, Namhyung Kim <namhyung@kernel.org>, 
    linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
    Conor Dooley <conor@kernel.org>, linux-kernel@vger.kernel.org, 
    linux-perf-users@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v9 20/20] tools/perf: Add RISC-V CounterIDMask event
 field
In-Reply-To: <20260807-counter_delegation-v9-20-58658104e487@meta.com>
Message-ID: <cf680484-e264-81a2-2b01-6ef73c3a574b@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-20-58658104e487@meta.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Fri, 7 Aug 2026, Atish Patra wrote:

> From: Atish Patra <atishp@rivosinc.com>
> 
> Counter delegation lets supervisor mode choose the hpmcounter for an event,
> but the hardware may only allow a given event on a subset of counters. Add
> a RISC-V specific "CounterIDMask" json event field, handled like the other
> arch-specific entries in event_fields[], that carries the allowed-counter
> bitmask through to the driver's existing counterid_mask (config2:0-31)
> format.
> 
> The value is the bitmask directly so no counter-list to bitmask
> conversion is needed, and because the field is RISC-V specific it is a
> no-op for every other architecture's events (unlike the shared "Counter"
> field).
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Ian Rogers <irogers@google.com>

Thanks, queued for v7.5.


- Paul
