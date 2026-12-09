Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798655;
	b=WoodaPfw/qilS5QZb7+m4vAUpN6OLnJUB1dqyVfhk7VGvgEvk5YGYTN5rE1fXuwSVAfu
	 fHNa88kPW8GPwg7AdfqG8yimHsjYZqR90bm2oepw0HsktLFaDQNBzXPljK4sN3fQP1EPa
	 VpVaPFNwd9ImhxjBTSqcOqoWKqINahrpWi7//YeAEOzvAvFWJ5NRCc7riSu9kfn6DZTOZ
	 JeQICvgHMUggX5BY0EB60ZN9cL0arpbzgqxHrsZm83kZYzN7yIAXbkfz0aKq5LQ9B1uKN
	 bW/7v34gaaEN3//zf3qYUcxwkks3yQ57GvGUOnQiU79askQKhjdd2ZkYGtKNNfTDtRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798655;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=zSUyrte4hwICE05mLW+WcihJhgkXi6+TwWx6VMXeV5k=;
	b=fRL+HTAW9ZEnZvLeJ8dC0Dg4/43NjFsekkkHBwd/1zfHyD+XKwqDDMe2gWbDHmQhDcay
	 bqriTHFqpNr+uJyarZ4LoG5kSxe4voq3tc/LuiVLbC0gr5JQMtyHM+D9+BCYYW9sLLsmt
	 N2nMk8+nrdjpAVsl4OvHEbfD1+wDS74gNsa2xXcEJwckoHOb9AbL1xtXqvPmy+K/69OaJ
	 Wtr4nAcTeuoWUmRWIsYjvnMWjdPGZF6M/Xb0aiadq5RZ718fMIUUfRtcZPS0NJpnWgHTL
	 Xdmzy64Mv/vF2VRMewCTPgqpoj+gpnAvIuN67XvuBfSNPzM0ncwtkLvjRyKPk2C9QYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MasA18hQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA27606A31D;
	Wed,  9 Dec 2026 06:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MasA18hQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 224321F00936;
	Wed,  9 Dec 2026 06:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798654;
	bh=zSUyrte4hwICE05mLW+WcihJhgkXi6+TwWx6VMXeV5k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MasA18hQgP22Tx/N3x6WVeebWPmRsIsFrvTHgprbHlgxshnl0dGD9aj9cGU7sr3+s
	 IFvLmZh2qioHCNXAtJr7k0idqsKZj38yzQ2CvRFPJ5WHKCj6kmno3ULLsGIx3VyJUv
	 uD0saQqMeTL9tag+WO+yTUxXhg/P25SwO8n1PZ/FlOFgUzla+AxghSOJVIV0ZK5Ocf
	 zrE7DaNV46WQR6rDkFE4pSoSiFgQl/eV5o4lkZ+E5YYHm5dTdr5oyIcuGn2Ownsr3e
	 KE2VxuF1kiJ1kIgL40AokiCavgqM9N8s04EkR3AV49yGYpod8DD3yvBSL2nP9tHOG/
	 DIux66bnEPsZg==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Ian Rogers <irogers@google.com>
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
 Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
 Lalit Maganti <lalitmaganti@gmail.com>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <cover.1796231664.git.irogers@google.com>
References: <cover.1796231664.git.irogers@google.com>
Subject: Re: [PATCH v2 00/36] perf pmu-events: Intel event/metric fixes and
 TMA 5.32 updates
Message-Id: <179679865408.3930209.3756075251995486473.b4-ty@b4>
Date: Tue, 08 Dec 2026 22:44:14 -0800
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

On Wed, 02 Dec 2026 10:40:05 -0800, Ian Rogers wrote:
> This series updates jevents.py, metric.py, and the Intel x86 vendor
> event/metric JSON tables across 33 models.
> 
> Changes in v2 (v1: https://lore.kernel.org/linux-perf-users/cover.1796199085.git.irogers@google.com/):
> - Add Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com> to patch 1.
> - Fix Fixes: tags on broadwellx (patch 9), haswellx (patch 18),
>   ivytown (patch 22), and jaketown (patch 23) per Sashiko AI review to
>   cite the commits that stripped ExtSel and QPI_*_BANDWIDTH_TX rather
>   than the earlier commits that added them.
> - Add matching Fixes: tags on cascadelakex (patch 10) and skylakex
>   (patch 34) for the commits that dropped UPI_DATA_BANDWIDTH_TX.
> - No code or JSON changes from v1.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


