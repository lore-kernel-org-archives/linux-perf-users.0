Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541517;
	b=XRSqdgii5vtleoX4qFDZbJ0aKl2QRyptbQv7ZtaRcq6MRGGPOQaanHaqkGQdOQHk3fOA
	 svGzMH2q+329DEd9q3x7nSWSmPkFO7lKD/Kng5LNYI2+mrpCQMXyJlLyAV4T+souGF/c0
	 8fCa1QuwtyePAsIn/ycDCQZDr7xR7Cj7m5EoneyyM8DzLvonNNNPZ9TQ7OxZ1kzJtUuTy
	 wAU0/Zz6EEC4jVADT478FTIgfjQyQIgWdU9UFp3QIRrg2FS7nLismrlvXlMJTqQpWQlUS
	 9gRZzEFsg7DFfzGSL2nB1M/rqe92HVcV2lbYHoSv84M0FzKJj3J9l6Pl7cgKBxcRGlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541517;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=jCpMUkDElUpwKQ8OKLrQqOcQL/wX7L1L2E7DEFjdT98=;
	b=2TDcpQ43svW1nAU5w/hnsFUguU8QpJNINtczxeE+2YJntVwSA7oHZ9m3q3tQrwz9swpU
	 qOoorZPoawzZ5k87ozcmF/I8RkFdokKZTYvckxTHnMUKi02F0Ef1qjyAK5rk+n8DN08LU
	 G+PIqJIOL+7CaiUKxKf2XIUFDocR3j2BQ9dQLQsDTV8p3AujMd7jaZvFr8ciB1G4IYImy
	 fMH52HIthDSI2CxaFzjYFEnIfYRbAH3N8vAeL/QKCLC9EUvBnctb+FXZiuPHoYQAYFJDh
	 ZEl577B9HspUuNpkFu6hmYweoGgHe04zyPufJF2Q1uHARprihkstOHLsK63ba4zTIww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWsUbQoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD034606A31F;
	Sun,  6 Dec 2026 07:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWsUbQoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67EB1F0092B;
	Sun,  6 Dec 2026 07:18:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796541517;
	bh=jCpMUkDElUpwKQ8OKLrQqOcQL/wX7L1L2E7DEFjdT98=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HWsUbQohT+EMc1H31NdHIP7NyX2DOHEUOsgtkLwD/XQMSgYC9vRWpuOEShz9gAApQ
	 KCAGWk1c5kn4aFjUDN5HcT08a/C9Qzi9hHv+mwBo4267Ts2XYFwdvaiGz4OYRJ7CmD
	 3pIHKwAF6BSnJOJg0UA1lWFPhSjlusOV2bXfVxYgCNzxJ3RYfYGq9GXBeUErH7QWGV
	 /Z+7nO6pDQs5LZKOltbaonKrbIwJz6UqJnECuJIkassSughNhbDLZVvEDS1F5ihcHo
	 xO29rU+ukKT6I8Ext+La35pmXB8eg/sLbMMTDCE+slKnh0Q5vX1rZGlI91w+AAvNjs
	 roChgmEFAIcew==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Ian Rogers <irogers@google.com>, Sasha Levin <sashal@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev
In-Reply-To: <20261204164752.853673-1-sashal@kernel.org>
References: <20261204164752.853673-1-sashal@kernel.org>
Subject: Re: [PATCH] perf build: Do not use the mypy cache
Message-Id: <179654151587.3099664.17751006330912880418.b4-ty@b4>
Date: Sat, 05 Dec 2026 23:18:35 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Fri, 04 Dec 2026 11:47:52 -0500, Sasha Levin wrote:
> The build runs one mypy process per Python file, in parallel, and since
> commit b3e9c396d0ac ("perf build: Make mypy build test opt-out
> (NO_MYPY=1)") it does so whenever mypy is installed. All of them use
> the default cache, .mypy_cache in tools/perf of the source tree.
> 
> Since mypy 1.20 that cache is an SQLite database by default. mypy 2.4.1
> sets the journal mode of the database every time it opens it, and that
> fails if another process has the database locked at that moment:
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


