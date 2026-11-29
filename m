Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995732;
	b=Z/wfSva8W0jZfM25ZBvtDn+TVqtwb6kFg9qnKPmL2AqFl00+6aK4cCb5NrH1VESy8/1I
	 5X5IevacMfl7JCxUO8THdfP2PnD+WU8eQZvKwKKDxrg8X2TdcpacQMRfrHwCVgyOoW7tI
	 4xxf5ARl/G5RVupQyaE3wrFxbX9fXi93rUjFG7QJDVNq0I8snRMbxux+ycq6lTlqpy7fr
	 NBC92sN/+ipalyasetzw/OIRVNyuiiYbpro39PYpmFdZpNLF2MmKoY2+9v4W5R+0b2fiZ
	 LyrGALOOfSIC9h5V4XoKtibKrbbbKOMt4xrxk7MNGahXsrK+r3nF7Jz/ltOaqGQTHpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995732;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=+/794Wf0qXGtuGheTDYzsRi7/DsK2cxJGCXW7ZWAJAA=;
	b=y+zknRANqhH8+HEh08yP+AlnlQNeVAgxe6TzSNXn6tviv2tYuyDulMn43Q84FG1oHToH
	 PYBcnjp4gKtMmiB1juzfWxRKlFqZyL86IhQaCLir4h7ClA66HlUkoiz0ytD6oUEpSRipe
	 kGgI3zCtlSF0TOY+6jtyvpjZ3uIlm425yzYaD6Jz/sYHPyeomP15L9ZN3Gp0+G3GguYOC
	 ooZDKAQi6M2OO5358i04mQX8aBzeBEomnsJ7rlLa0EMhPzWmgqPhNf8H0CU4lmn1dSceX
	 Mw+/0Fcg87u/CDFMJLGriqylZNnKihjrnm8hnDPGVusbMXhTPDCc2vxO6xVJzgxrhUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LY/TTbRz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C410606A33C;
	Sun, 29 Nov 2026 23:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LY/TTbRz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4631F008A0;
	Sun, 29 Nov 2026 23:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795995732;
	bh=+/794Wf0qXGtuGheTDYzsRi7/DsK2cxJGCXW7ZWAJAA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=LY/TTbRz/72mocJxitJSqrbjUx/dYjKwwtC1AVAz6QjtQMqnuFW76+tZ/FP5+CWky
	 N4QFAuq2PtQD2aJQLb8Ns3f/RU6cl59OgdTrbFtfYxHDeyVxy2qu/6dCCCcmZERWBn
	 dsDaer5gJIsanh7oxlx0OdR+Okrjj/9HfJYi0UsPrMfZs7/hpR29tfRBpoV2JkFKRN
	 It6WuorZkxFFGNqb+6w4AyqK87lqqWiRMHwHKPKQbd8fn7hyhk4k3wndskryMf5+iW
	 7Qa8Vf4xpqGGDR7kLMKmqfjramq2GDJd2C7gevzAU52r7X/9G3DAKy3NIC864HYH5g
	 rBYBI+4dt6ajA==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Francesco Nigro <nigro.fra@gmail.com>, James Clark <james.clark@linaro.org>
Cc: Arnaldo Carvalho de Melo <acme@redhat.com>, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261123-james-perf-event_refresh-v1-1-571efa5395ab@linaro.org>
References: <20261123-james-perf-event_refresh-v1-1-571efa5395ab@linaro.org>
Subject: Re: [PATCH] perf test: Fix race in "Event re-armed with
 PERF_EVENT_IOC_REFRESH"
Message-Id: <179599572947.1941110.5301868183941255421.b4-ty@b4>
Date: Sun, 29 Nov 2026 15:42:09 -0800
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

On Mon, 23 Nov 2026 15:34:29 +0000, James Clark wrote:
> trigger() is invoked without blocking, but the test expects N events to
> always be received for N triggers. After each trigger, the event is
> disabled and only re-enabled by the signal handler. If the next trigger
> happens before the event is re-enabled, then an event count will be
> dropped. This is possible because signals are delivered asynchronously.
> Fix it by blocking signals then unblocking while waiting for the event
> after each call to trigger().
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


