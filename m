Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404779;
	b=pt4eakPt0l4+vzKktfO5Tw+uFggNiGKnQ9VMUtqpL5hpT6nJC02GaaCzCQC7LoTPz89S
	 Xb0xXRcZgfe57BZxF+UPlJ9rZzDiYFoEi+niKwSHUuwCojpok0V+73VUnQE3HD4SGJWvr
	 32xAOLTq2XiFOK6Sd6R+Z+KBd6IPJVM8azr1K24QDb4aQ7g9/ovYKKlSd3EOZ8zGRi0gK
	 0E75MDGRXyntNk1xxHs5PfTW57jsBsr2/rUJfvsnNja2alEyI5Y3rKVitZ8uZY9zf4noj
	 q1UrchPxDpAhIfqgu8lGmwtDCqIAFe+yxe+ICq1ocbDJGmbwS/J/tGsAQuXiH+wJQgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404779;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=jKZpH3n+vTa3eim3V6roj/tMe2Tnu02vv+/drsM/LTI=;
	b=a35aTcbhjv4cQxV/x6eevjLHs2MZxD457TjONpPI/kChfoKw91Jiw2Q1OvNRpQ++eUhc
	 OwxN2Gt6JgJVQlaRPie0uK/ljCnlGmT8ei/1HZbPbuOTJh5KjkY/hvCCIgfBl98PU526V
	 q6qhLgBYQWa2X9+2EhhpfQgM+hGUYqn0o2QlkIua+XrUMzV1kzWPoADBIBIGxCBk2RZMs
	 qH7aR18ywtSy4E0r9V9Ny63RUulWPRxB+sDbKg0j0ULDmPT/xNINizG6enwifIDCs+Vxv
	 QKmCFTzHpW3QnaIV5vmMs5/VWCTFeFS851Y6uiurSoGt1pBfthh81bKrLpT2ev6JUjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgj8Q8zN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7CF606A338;
	Fri,  4 Dec 2026 17:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgj8Q8zN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E0481F00A10;
	Fri,  4 Dec 2026 17:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404779;
	bh=jKZpH3n+vTa3eim3V6roj/tMe2Tnu02vv+/drsM/LTI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kgj8Q8zNKQPx0qraGLqjyUP0EAu5T8Z84Q2L/XeOTh9UNTS+MaoWRaC+1lYXsrlJT
	 Ce1s0RJgY9syiR+yhbfW32D6lgp2KOfM/GuN/i0UuBIAd1+454Z2qCyT6M4DnyjY3+
	 vA2ds3E/8nhTtSpL7Ord2329rPyuFTEV2oiP2v2u6QzVAlE2uGCmczFPTaZnQ9aOlv
	 JZPQ1Pj2v+VQwITuaWkFOi8l22AWDo5H3tEYVPYtb29azmvn1jDlXRKoSRjGbWrIhC
	 2XwcUWCoOpKwof3lpqAksX/sF9zD14Uz4Tzq5W74OXeNQN62LiUWdUOTbZL08yn0YS
	 rW1LwNKpsi4Jg==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130220437.4099852-1-irogers@google.com>
References: <20261130220437.4099852-1-irogers@google.com>
Subject: Re: [PATCH v11 0/5] perf symbol: Fix alias end fixup and optimize
 sorted array
Message-Id: <179640477863.2874206.18102771548224197910.b4-ty@b4>
Date: Fri, 04 Dec 2026 09:19:38 -0800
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

On Mon, 30 Nov 2026 14:04:31 -0800, Ian Rogers wrote:
> This v11 series rebases onto perf-tools-next (4a7008f739a3, including
> Alireza's lazy symbol loading series) and splits out the 5 standalone
> struct symbols sorted-array bug fix, cleanup, and optimization patches
> from v10 so they can land cleanly on their own. The memory-shrinking
> patches (v10 patches 6-12) will follow in a separate series alongside
> their unlocked call sites and locking documentation, addressing
> Alireza's review feedback on v10.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


