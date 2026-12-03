Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325611;
	b=gwqKlLu38EL3QZE1on51aIEQ9TupC7g3Qu7o9I4gU7hS/4e3MqF8cwt1dCXCEXTSE771
	 hxM2kQKG/GMCQx4uBu5qUDRTS7ouTLIsDkFvhy9TuQEr4vYjVfoKoLaM9FUEGbziivzIs
	 mVWvT4xmCxHJWL3CWGJ7c3ijTD3Kalz38yQxhWBelwIA2GXOV12TI04O9FUN4vvs0tcny
	 /mkZrce3mHf7t8mFebroHZPp4Ev7pmpv8pY7dfinEeeg1DLsbEbWJ3pJe53lZ7JjKKgVY
	 5jRfzet2/fJigWs+AQHQQReUDmFdVOA/P/YLD8ygii1365bXZkITFYcl3PhgbGBpW9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325611;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=pRcqEhTVccOfDWpHOrr1lKdXW9sQsVKOHIe39WHMGSQ=;
	b=u4IHb2xBVcrDTc/jl89eGtSX8qe6Vf2jYgAxugF+/H3IBT3fqu58s9daVyDgDHmh5ImD
	 1QtMd4l1owKrk0g26Jdu2LnJjJJhvkUr/dndnX3pMumFit6vqK0aS9b6KpafMEyYYSBJ8
	 99eI6bI7IUOV8TfSER3O/FLzr3IXyrGv6B7Xk053QwgQq9E1mHtd+E70+m0Pk4WuSUT32
	 z3lRhSvDoeXdYt9Kzgfwr0qHpPc6X6LcDF6M3DjPyx6ESeYrEq3q37jdqQYHpix8Rm2tM
	 Wh4wsEB71ayf4fvRzaTTy2mF949q0o2d7RMUdzYX9NUNbTss8ktPB1PYj0jYci2p7aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDPUWjQI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BE4606A69D;
	Thu,  3 Dec 2026 19:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDPUWjQI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E480D1F000C2;
	Thu,  3 Dec 2026 19:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325610;
	bh=pRcqEhTVccOfDWpHOrr1lKdXW9sQsVKOHIe39WHMGSQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fDPUWjQIj/OX8nWtvB7RWM8ICsA2+m8F/R7E1Aj74tDEe0sYnfiKq6j6Fad5i9DyZ
	 bAPpXLblLCeqI4W6GcFmUDaEBh8Bw+mW+DkkGLJfEKWV1ccvMcvrdJYlmFkPPKw5eP
	 1fMunXQErLsLlZaWKNE9UyZNMzzlu7Na39jDuUyK77BoUTAPFe0gk4OxNKQiM/LN9V
	 11fag1fOnbl2XowVu+hyvx1OuLLlGUdZR18y/Vb+SKqjd60qm2aysftGXlVbrwhiuN
	 pIpC09iwAPEXT0ru9XzZenu3IvpM33xN2NrKha3+Znt6eeVDS+GCHWveyO0Q2l0yBL
	 YfQyl8kdpNV+A==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Athira Rajeev <atrajeev@linux.ibm.com>, Ian Rogers <irogers@google.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130222008.4189072-1-irogers@google.com>
References: <20261130222008.4189072-1-irogers@google.com>
Subject: Re: [PATCH v3 00/11] perf jevents: Block-indexed string
 compression and default JEVENTS_ARCH=all
Message-Id: <179632560989.2632290.10635131155741992253.b4-ty@b4>
Date: Thu, 03 Dec 2026 11:20:09 -0800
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

On Mon, 30 Nov 2026 14:19:57 -0800, Ian Rogers wrote:
> Compiled-in PMU event and metric tables (pmu-events-in.o) currently
> store ~6.9 MiB of uncompressed string data in .rodata on x86 alone,
> causing JEVENTS_ARCH to default to $(SRCARCH) rather than all and
> preventing out-of-the-box cross-architecture perf.data event/metric
> resolution unless explicitly built with JEVENTS_ARCH=all.
> 
> Compressing big_c_string as a single whole-table stream would force perf
> to allocate and decompress megabytes of unused CPU models' strings on
> startup just to resolve a single event, whereas compressing individual
> short strings suffers from poor compression ratios and per-string
> framing overhead.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


