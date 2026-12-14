Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280777;
	b=1qISIm8gWbAmQ+38UBguuZiwEFYOIoEbtGrp+A7o5Tk9AKgWJ3d9RDpHPYHusaqsdU34
	 YYQBJ03+uYn5MugKG0yvRv0/BvDVEa1j1lLjILWKbMnrWFXdLrRFOMysVLOXByP0m6dYh
	 CGsF5z9DWNgPiyMGxwZdUZTidcoenUFJuerLrJIlK79GbeFh+7U3KtowBxgR1/ZKl2uVA
	 OOVb9nnihiHiBUhZ8blxEA3id13id406YE6NmFqvP3H627X8kxbX9CEdT6yOT0ZSlP1P2
	 Zt9wmtt9zxRNwsIvF9dwsp5rVghNvPeWQI6bnNkzwgPd6anAwxaDqkTOjU/mHRqFIHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=v1vdWXOcvHFAbLlVhNly/jXu1X41WxV9XjkRT9ddUso=;
	b=fCmk0zSbcrNp6vZMrvO5Y0tegVRNa3T2hGkcrmLMJBFVnusCHcVSRfCzkrymB6Sa8tDH
	 bW3wSqStgp00jo8Tdz5bvFad6krONwUDBXhIRxRiyMCV9ExBmZh4vMriSvt+Pwr2A/AEp
	 5niIxIPavcWKhwEaHZUZoP/N80gVt0zkXYnLRSA7TCm4b7tHcizQn+04K8wRTzyXIT7lc
	 kD6xgwZny4H6uXGeliY/R1CTM9ZeCvpoR8I63+OW2Oj7vBchD+GGEdq7O85LBTyOLPn9B
	 IRW4wYMGrbO98Ifc+bgRe2kS59TZlzQIBAjw2IIdetQL6T/sQHvhKMpN+jUS9OJkpjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glBiJ44f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A39F606A324;
	Mon, 14 Dec 2026 20:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glBiJ44f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97C771F01568;
	Mon, 14 Dec 2026 20:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280777;
	bh=v1vdWXOcvHFAbLlVhNly/jXu1X41WxV9XjkRT9ddUso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=glBiJ44fnRCYhbsiGrMcdfcE/mQbjmGbvVkjySTMXch6B/uF5uR1rlLPKzGO7UAjH
	 8fkAD1t9McWNQRizBBH+I7Z4E1cSiMsc73VMDFRXQSybq6GQnK7PZLzBKXcQ+V6F0S
	 8wYXEcWhnOAoPY66Czd1MCYTzxTgqYaGxVBu3oBJl678T18d/pvb7SYuX3Z7B4ulYl
	 vJJWg2P1kbGfAAFzAygkpHsuD53xkJUFUl448LBUTgL5bnxpfUgARxqN7Bt84FHuzc
	 izfG+pVkuKarR8WFOQA3T/8uhSwsOaHn7tGJQKXmAtt1I+yKe3nPD1zjIQTXfSxRtK
	 /xNbuxf+fUJNw==
From: Sasha Levin <sashal@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] perf build: Do not use the mypy cache
Date: Mon, 14 Dec 2026 15:39:34 -0500
Message-ID: <20261214203934.2469454-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179654151587.3099664.17751006330912880418.b4-ty@b4>
References: <20261204164752.853673-1-sashal@kernel.org> <179654151587.3099664.17751006330912880418.b4-ty@b4>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Dec 05, 2026 at 11:18:35PM -0800, Namhyung Kim wrote:
> Applied to perf-tools-next, thanks!

Thanks! Could it go in through perf-tools for 7.4 instead?

b3e9c396d0ac ("perf build: Make mypy build test opt-out (NO_MYPY=1)")
is new in 7.4-rc1, so without this 7.4 ships with a perf build that
fails at random where a recent mypy is installed (2.4.1 in KernelCI).
Their arm64 perf build of mainline has failed this way in 21 of 29
builds since December 5, the last one on Sunday:

https://files.kernelci.org/kbuild-gcc-14-arm64-perf-6b1ed5201849c4b8720d6d9e/build.log.gz

-- 
Thanks,
Sasha
