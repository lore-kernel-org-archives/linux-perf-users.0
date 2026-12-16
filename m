Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442732;
	b=not5MhLyb5E/X12Ucqio4XHRGTIDSIazOpJAeyaEZVSlo+Fc3ymWwUEyR4AjaRO3TMdI
	 TtGYOKqxqcGbs2Qn0HSQi7fLV5ahfMZJXFsCmpvloxWvU8cuUPCUrTRBbVFPThS2PpzEz
	 NNqUFpCBzzwjAhyxTJ72AehJBAhJ4HOqZ9qA9xq9rlWNky5622Wo1vlZk9KM5UH3qo8u/
	 A88pbSZKdCffgjSpWGHvqWODtPNMcQFej7Gq3NJZFGzMsVqdmTr7GTpfs4IEEhmovnTCF
	 mWC4Zxg/uVvq+tBTZOP+Ua7iEddXtK5ri3e8jEScMAUn3a7zt880DJx8BNuL0j0pawg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442732;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=1LvHMawEpDw7KFk8EYHJl3qUyaCFSluITeFW0a6pZIs=;
	b=qACZND/H142jOELtYH6K1hDSrI6DATarOQGTfDSMSmxr4TZteeDUgvy/l1Wy6Xk9eQ6X
	 E+4pwTjWL5/c5TH0XSJwhFmAuQ+AiT6lEfcj4Ldkc7esoaUwsdiS4yglYwI49k2VSNbXJ
	 ++57eNpE3dk+m5Fsqdid6zudaPmtUXV3nFY6EDC51K7tQkpWengSUsIWPbVq9tsrO5Wti
	 NtCGroMaclQ02oX5AbiX6Oi3z18Xd8M0/bUli/hfyYKMZR/10G0lUZf61uxA7XHEXcSpL
	 YKhWMpDRhhWpw+H+PTTH0rTQXf4RQaqwSb7JbUNzpv4Frj91tv1wZwdO3cOPUk3ipbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHLDcneG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0837606A32C;
	Wed, 16 Dec 2026 17:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHLDcneG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F37371F01565;
	Wed, 16 Dec 2026 17:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797442732;
	bh=1LvHMawEpDw7KFk8EYHJl3qUyaCFSluITeFW0a6pZIs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CHLDcneGZrq9aSf2uhloDjLkgZfde/tOkfoOhTaIlfS7f31dvIKt9Ng0PI1jYzNd8
	 kP+H8VwLnnV65DMwucZ/hPki+wO3lhXJOU01e31m26Vuka/gMlWD0g3irXj2ByAjgE
	 4U4EfOG2rdYFr8G8wN87NuqOksKHhs1kbGxweyfXtOGVBQa5i7dFZHE2OcKg1+2tSS
	 7ewXgxWiXTGtvAbgIpnosrc56pgj8otlrT0I55o2JNWtxt/hlqmu4q9yop9sCv6AHO
	 UlFIQ2ldYa4E3xpOO73yGj/CtVKKHCZCzWprCteYT8AHk/fjw0BVZinHHT1hN7VdmQ
	 rZNTkqWAD8cyQ==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Matt Turner <mattst88@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
 Magnus Lindholm <linmag7@gmail.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 linux-alpha@vger.kernel.org
In-Reply-To: <20261016-alpha-perf-tools-regs-v2-1-406c9628320a@gmail.com>
References: <20261016-alpha-perf-tools-regs-v2-1-406c9628320a@gmail.com>
Subject: Re: [PATCH v2] perf regs: Add alpha support
Message-Id: <179744273194.1161411.14588154128910314421.b4-ty@b4>
Date: Wed, 16 Dec 2026 09:38:51 -0800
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

On Fri, 16 Oct 2026 22:02:54 -0400, Matt Turner wrote:
> Add the alpha perf register tables so that -I/--user-regs and
> --call-graph dwarf work.
> 
> r9-r15 cannot be sampled and are left out of the mask. Perf register
> numbers 0-30 are the DWARF numbers. The pc is DWARF 64, the column GCC
> uses as the alternate return address column on alpha, so libdw's
> frame_nregs is 65.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


