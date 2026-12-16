Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442766;
	b=Z7lRM/1IIAjgwRA9S24Un6AuX8yZzazVEokSCSa7Apbl1SZpX1sHWkD5e7zJfWeoaD0t
	 nYnNbhwGQJguyb8R9uNHdIk5JuWPQZsOoUxNIGJIVtH/wOaetQycfVg8nhTQtkZAMyBza
	 o2u1A0CAaSUcXn7KpobT5A7TKMyjSq14Npvz+0YKX9LWWswbzL7q5OvoQ4ml9XIVHYgd6
	 IIP2YycKIl0arb/p3v6M/KZUxvyudVFVIxloOUIOuPa34Zb7+6siXRGLXJ2Kv0g2KfzI5
	 S3WG/NAm/Jtlw3GsU8Y9OQi/PEWFR5e3j5WwWVFwRm0hNBmBX2MObnmsSsuXuShyzOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442766;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PrLEbzbQdjqrYoGJGn81p21QfK1Igv8ZGaW5UL/fSBc=;
	b=rqyMHZVPWTTV+vSPGgY6iGiul6THBG+aNu3Co5MUtKgUCSMMYJlvkn1t4cce6mbHZF3i
	 BYEjP8OaPHrjOc++TUz32cMk6lhNbZVEAw2naN2puV8r3ZsVvteQZ9UE+cMooT9RxJ8yT
	 d63mv6RY+SglwT23klKurO9MsPpfqMPvKulbOoy/w5p4hBggLizo3woKsCrV/3nUmh0D1
	 iUoH8yQi3ZF+3wuz/3x1sH9eezkKxq/z5+VsCJOWUZfRyx1DI2kPyJQQnMcTGNsfp/Xd7
	 tnQQ7lbLNng3tE8Ms+2LtIER1YKBFSkehUDQafGN7cUhtDuyNFB7m4xjbODVg7+/8+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kGhyG/Lr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7FE606A321;
	Wed, 16 Dec 2026 17:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGhyG/Lr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A87BD1F01562;
	Wed, 16 Dec 2026 17:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797442766;
	bh=PrLEbzbQdjqrYoGJGn81p21QfK1Igv8ZGaW5UL/fSBc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kGhyG/LrgJ2h4N8gY/TS7UkviO2tjgMGp+0Z0k6HLWojxYmFppT//Haejib0OtCNY
	 cNh5gg0BcGX9yHQagn/jZnn95OMTgVm0WMVi6pptvDBmdo/xhD489Jy6eMMC8T0Wmm
	 q7DW73kGtA310u8m75QWkb+PWZCUWYCTV45KflOCPWAsVOXRpoZshzTHSrDtkJN30c
	 lPoRlt+WRvw/VMRG7YD/loF5gI6q4brawANrDeXtm2g/IXlBb2kx0Sos5DT1NBl72m
	 E3stiBL5Ux2iOcmT4lz0BwfrwE4r+iccq6lJbWLtGoj1kL81KhmfW7xrQ7N2EroFak
	 DCF2NjuC+pXfA==
Date: Wed, 16 Dec 2026 09:39:24 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.com>,
	Alireza Haghdoost <haghdoost@uber.com>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 00/24] perf symbol: Lazy-loading improvements and
 DSO/symbol shrinking
Message-ID: <ayLMzNf1Obnt5nwp@google.com>
References: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216055313.281856-1-irogers@google.com>

On Tue, Dec 15, 2026 at 09:52:49PM -0800, Ian Rogers wrote:
> This v14 series addresses the review feedback from Namhyung Kim, Alireza
> Haghdoost, and Sashiko on v13, reorders the standalone fixes and lazy
> symbol loading improvements ahead of the DSO/symbol shrinking work so
> Patches 1-11 can be picked up independently ahead of the DSO data cache
> series, drops v13 Patch 13's per-lookup O_PATH + /proc/self/fd symtab
> reopen caching in favor of Namhyung's DSO data cache series (retaining
> only the standalone is_regular_file() chroot fallback check in Patch 8),
> and decomposes the larger multi-purpose patches from v13 into 24 smaller,
> self-contained commits where each commit solves one independent problem
> cleanly.

[...]

Applied patch 1 to 11 to perf-tools-next, thanks!

Best regards
Namhyung

