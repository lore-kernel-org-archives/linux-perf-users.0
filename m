Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797751018;
	b=Sc0+1ulBkx/WKdNPM1cOuFtcz9K+R1zp+zuoAaEs9TFMHmMRCmfYXnzOTL80xYA0yo0M
	 durtEvFoxO1cc9hVK4tpaJ2oFjW9JeTnBUbQHF8rFxG2sGt98ZZacDz4IaEQhkgHQwCSg
	 g1oR50FWmuxnarxAh3Wp/24izOR9qiAACnjm285yQPHWF29e6wCpW0ddelZOUW53xfVaR
	 VPNwV8OE0Az7LPhkpjbW2+VQYsjMGqMGLUjtRmgiJMB+3gMP8Z7Qwz1zGIXHcJu3TytoG
	 VTS+oNfOhEaMmpAGr3eEjkP1GZCQrUZkDBWfNTJtxQncmjYHJFVYNVrF4MoJUqz+K+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751018;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=O4/ScnB8HqK5BnadhLzeICZUhN9TF89bkO83acrZUdQ=;
	b=Z7Raixs4VX+epuDkjPk1yfOZYrendGdVY+EXNaWeWRyzpCW5kuPOXljKLkzUfmVZMnZh
	 MgsBaqCfzhBpbjOb1WIbObtZcBKtsIYiLEdEdswupNnU1/5qvciNuHpfBqASCx4kS1+MS
	 VUDcvAa/Qzh02yKfpTlzYB8JeVimUZsOX7jP2JTnqBb5oNZK4U441rZq7SyNJ8oCc6RPa
	 m1DI9ZiZgwi18cOUBUl6EFIt+11c8veOShZXrScYXXjZDWh7rv5Nzmy/7Byf94FFaMcaw
	 fQpKg6GjwnN1BN/pJJcqq/VgdLd8UgNPQBGapNS/5Vi6P92YiaRl6a490DYwQM5jpuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCvclEnm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B96606A31A;
	Sun, 20 Dec 2026 07:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCvclEnm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F25C1F000D9;
	Sun, 20 Dec 2026 07:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797751017;
	bh=O4/ScnB8HqK5BnadhLzeICZUhN9TF89bkO83acrZUdQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kCvclEnmbBvnP9ICeCGP8IKQ6kP+vbqitJRz8IlvAB3397+fLB4BvhF68mb+5N8OC
	 nikkutp+aRSYlJjypRl38nhxc1W7vgRgBkXExn47vKhCGyp4sgNTP/ZB/d7L09lrfx
	 0+PGha+Aag1fcY/yE+loNgUemAdZvGmQhRLRZ1/j0CWGBTOvAfhIUN9Cmo6Al/X0pc
	 GpQiyheCW4zi4XrFIdG7iYrBpMDHVUedwcqloXvPm4ZjVW0az2vjblFF2bwWyFB+4H
	 tp+ZmSdLiqky6ePe9D8KJunEpO5RZhA369cV5Yggm0DWHPUEe8+BZUroPqRv5p82nh
	 jvwT1NsaLjXag==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Zijie Zhao <zzjas98@gmail.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 James Clark <james.clark@linaro.org>, Andi Kleen <ak@linux.intel.com>, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261215-kbug-l2919-v1-1-c63aca5a7614@gmail.com>
References: <20261215-kbug-l2919-v1-1-c63aca5a7614@gmail.com>
Subject: Re: [PATCH] perf intel-pt: Fix off-by-one in AUX output hardware
 ID check
Message-Id: <179775101562.2118514.8306944218666047574.b4-ty@b4>
Date: Sat, 19 Dec 2026 23:16:55 -0800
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

On Tue, 15 Dec 2026 16:03:15 -0600, Zijie Zhao wrote:
> intel_pt_process_aux_output_hw_id() rejects only hw_id values greater
> than INTEL_PT_MAX_PEBS, but ptq->pebs[] has INTEL_PT_MAX_PEBS entries.
> A PERF_RECORD_AUX_OUTPUT_HW_ID record with hw_id equal to
> INTEL_PT_MAX_PEBS writes past the end of the heap-allocated
> intel_pt_queue. Reject it too.
> 
> Found by a static analysis tool.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


