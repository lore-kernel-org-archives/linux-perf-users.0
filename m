Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797751019;
	b=ZlYwu30QO1FtMvoLRXLqD6HaiA1f4q2V3CrxeZPA4iVGEey4BAJb6C7ms1MYvmKRaCcI
	 x8KwOYhV4Ny31kte3bLM0FPgnpehktAe+MRqSjQB5KwtUnXJP2bDJeHtLQXFu6zkT7Bqq
	 aLl20y8cVCOcJLyB6EwCtvbXZDRragER2LzADoAY/cOUByPnCF4xqeUz53ji09Y7oBjEH
	 81k8ec1/rJ1xROY+fpPB8HiyQVqqYAVm+uSbqUeioXtnxPJvYHCop0iZGR/hD8DKernCF
	 etkSeV2LhZ4wUiwNJ+1BS7VTfWesBoNVoJUntvZWJGRt82CFzyfxG6PG2hsfZR46Nyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751019;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=XtvW1YrDtzOKSbWf7R+LQPS8hVAlw1Vmwx2oULzyecQ=;
	b=pOlcRDQBQFsR5y4SaXILZQmtnB6R3iV3yjjPmPzcLnqdBbo/ld8PoG3gDXOe1ugxVn1J
	 TGdGcEkjm+63T3BpYhLhKn89CW26cYSqRi2nGwb0WxPKMvNg/youoSgDL93VobHiWNunQ
	 K8iRitLTT57Vq/s8bClwJFPLUiYMVtBfv+uOZrBUNDuLVFDSPsttFNbSj76f3V9EFnnyB
	 fb5LOEtSVXI8/WK6xLLDkkUXeWOnydAOJh9WTYaCTTkq8qOp0CHXU/8hq9aGYfmFfz+vp
	 dUAedR3WPWCthWOrLx6WI6+J4pNjRq7JjEHPxPbhKbEYCsIIDDHNUd5uzl27x1xSm+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P9vbx/pY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D04C606A339;
	Sun, 20 Dec 2026 07:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9vbx/pY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DDF81F000DC;
	Sun, 20 Dec 2026 07:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797751018;
	bh=XtvW1YrDtzOKSbWf7R+LQPS8hVAlw1Vmwx2oULzyecQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=P9vbx/pYdyfrdcBUiH7hAD178r3vwCQYbUTONDF25CLnEJVI36WuhNU/XqVts0L9G
	 kwp+0BvjfzsgxL91OAMLvUejtNv2KNCXI9Km+/Bf7wZOLln6rDUQqVD8f6Szf8MPxd
	 jgeSuC0BfAVFEX9yuMD2R3GV2yYurFk3UMbdtaX090GhFqrvA4lmfVQPq8Hf32qQu7
	 9OLqiof5kDlq7qMzTbREGpvW3zDFmL7i/suC5FpZs7Apj033LMjUTVrTbg0BfXiXQs
	 6gr5tEZBuRHPDvxwPEdUghI1K2FPm3D9YKZ/qW4BnAk/zSYN9reCBN89hztHIZ2aTg
	 vCdFs8IaEVH6w==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Alexandre Truong <alexandre.truong@arm.com>, 
 German Gomez <german.gomez@arm.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: Arnaldo Carvalho de Melo <acme@redhat.com>, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-perf-arm64-max-stack-v1-1-3fb0b5854075@uber.com>
References: <20261218-perf-arm64-max-stack-v1-1-3fb0b5854075@uber.com>
Subject: Re: [PATCH] perf machine: Account for arm64 leaf_frame_caller in
 max_stack limit
Message-Id: <179775101654.2118514.1474053887087791525.b4-ty@b4>
Date: Sat, 19 Dec 2026 23:16:56 -0800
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

On Fri, 18 Dec 2026 15:25:56 -0800, Alireza Haghdoost wrote:
> Prevent arm64 frame pointer callchains from exceeding max_stack when
> the missing leaf caller is injected.
> 
> thread__resolve_callchain_sample() caps sampled callchain IPs using
> nr_entries < max_stack, counting non-context IPs (ip <
> PERF_CONTEXT_MAX). On arm64, perf record --call-graph fp records
> PERF_REG_ARM64_LR, and thread__resolve_callchain_sample() injects the
> missing leaf caller via get_leaf_frame_caller() and add_callchain_ip()
> without counting it or checking max_stack.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


