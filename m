Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841489;
	b=v7Fu7x2Ib/jMFMKR6OD+gA8nrYQoSSMtU57C6JENmJYfY50vy6TPkzxTAfyF9F2sY5Ve
	 IGXBmCLHL+MREKcOD3ArFkeSg/Lx26q13xLKoSnNC6NEmECKe1ePveaHxn5pQzQXhutkL
	 j2YY0KEecFpAw87Mp064PjpsKvh1IL19Kz2kvy7b3VdrkuxTapJ0C3/ErpqfIqKxj9wAm
	 +EaJcyA6zkYMUfsagHA0dE5qh6tpdUWs+Kv2kkaSvm1pPz/MUB2jtp1riZh55gzuxo2lF
	 urOqN0e6gKf+p4SsXxj7wwv+Bkg12UiXBZDP7lYK2xINYB88CyALE0DDNDdsptTBF+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841489;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kcwFmx5vgUAvyaFWONk4Eupqdoz/LzQnn6emXVtKFZ0=;
	b=jFJkgmzffEzxyQS1TaOVvN1D760GC7X0FLVsSo5r8R3uUqXx0zLF7br4EDqZcT3kWsN4
	 xsnLNRjVOTX8p7MEpKk2WJUih7ktcu8XAfvsDfqiQyo9Z/EfPNaloZuy0uKZiGyMre/l8
	 Cln6jsje6LijCHaZtbnY3NQLvquYKV1wqAOH+SxVBG8fi17DhbCTFq5Nq9CrRdx3m6xiZ
	 CruvBYe+gI4nH13SGL3GHOHTTwhI9tbr48o6k/ssrGRj7sc9tyXPUhhyIChupM5QP08h5
	 JE0Zej3bG6rGSLs0s2M9XYuUFOk0wt7K7jV5JRHOMRSQR8xMr4osiQfO6TFkEkO/NnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgT8yPde;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F52606A31A;
	Wed,  9 Dec 2026 18:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgT8yPde
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC6791F00936;
	Wed,  9 Dec 2026 18:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841489;
	bh=kcwFmx5vgUAvyaFWONk4Eupqdoz/LzQnn6emXVtKFZ0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MgT8yPde9brE4XIA/AA+aXWqztxcNpuousv5NTjab7mOyvUaQq0d0+NrpMet2yW6Y
	 6+coPHgBScBJK44o6PmvsI2bm2/r33YNWiu4Xm9jSMXEXQHZ9C2aSle3n90WyzTEu9
	 nOoWkerUyCAZ0B5KuGrc0KtooqSj+D/mQGe5Mn0NEUOmNnzAfJyDzWwtbi19uu+1ye
	 xZ6NezEAKpfPIZTUnkblv3WmfYDsXJpABGLnG2gfgMvWA/ZouGVSUXHAgcQbb1c2ln
	 fNokNjiZxCHiLQDrzQwXRSwxiSEx4doDBJRVbDJZBzQ4p1Dcy5d5pYeTY1yN+1ww+K
	 fK2NESSEClYzg==
From: Namhyung Kim <namhyung@kernel.org>
To: irogers@google.com, acme@kernel.org, 
 Lalit Maganti <lalitmaganti@gmail.com>
Cc: james.clark@linaro.org, adrian.hunter@intel.com, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261018074528.974953-1-lalitmaganti@gmail.com>
References: <20261018074528.974953-1-lalitmaganti@gmail.com>
Subject: Re: [PATCH] perf python: Accept events larger than union
 perf_event
Message-Id: <179684148772.3979962.16345501975218350464.b4-ty@b4>
Date: Wed, 09 Dec 2026 10:38:07 -0800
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

On Sun, 18 Oct 2026 08:45:28 +0100, Lalit Maganti wrote:
> Samples recorded with --call-graph dwarf carry a copy of the user stack
> and are larger than union perf_event, so session.process_events()
> fails on the first one:
> 
>   $ perf record --call-graph dwarf -- ./workload
>   $ python3 tools/perf/python/stackcollapse.py
>   ...
>   TypeError: Unexpected event size: 4168 < 8424
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


