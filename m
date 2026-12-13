Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193003;
	b=zQb4F6aYf1SnS5eGfI/QEIWTa3+bUc4bPbuBHpztBYTlLr2YJ5CET21oz7GhqV8IE4nB
	 vHFjGEu/1punLGM77znPR22+MvrNbHetB+1zcGPqRH7zBMYsdkKfrv1XEDczKZLn6Ya64
	 wT3Ax99six1t9zBGSGlP/jmw36OWKraFQRFoc9Uk/q3K+WhY0ZTSYlZjwslw6PqR4Q/8E
	 MUGRiZfoA+64tV2gQtXw0MF6+hIdeenPXQ6LWR2ZJmfcSVMddllXEkgcjSHgV+VTisb9n
	 pfGpeYOMHGSwpP8l8t//m/zX2RRDXC8hjLWcvGfUN2sg8icL5g8NHZIIz81X/9e3G8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=81vyUf1RvqdYU+Xwqy0JzQW6oDF9p6ceNHxCSHgeAyE=;
	b=UhqeK4LaUQcZgHpAMhmQnfWhPA0mkiPpWDtdxvSPa/fZREBop+hYd2Mn0pDwADwo9oU4
	 TOAcONynuYFRRB6C3EpXBPHSDLJr1saTE3nApPeBVbVFOkozo57auEA4MfpdLu6nKuDJx
	 FtxnzM5XZ54WcWEGb3XghiFCBQrmbBVsnZ3fzZfZq9+S7EFUqSpaa353FawJfDj312x98
	 iDnSm11n39srWiqjnskmw87VZfD6JPcl1AFxMDYkWZ3m6JGwTTl+IB8hGupBdLngK17cD
	 08xGBSrNFTwY3+crJwaBmFwXWfDd9LY8e8chM8bqMp+1meZtvSK60+BHJwvgqbm72vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFVBy3Ms;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B89606A689
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 20:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFVBy3Ms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F7D11F00936;
	Sun, 13 Dec 2026 20:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193002;
	bh=81vyUf1RvqdYU+Xwqy0JzQW6oDF9p6ceNHxCSHgeAyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kFVBy3MsC0N8Vom8if9sNOTKFZwphjjlCaxKuRVXGdbGUFy0nQaU4mI5Jv57nZvXx
	 vjtTFpsGSVO7/5//DTJnhi3FTkkpqV2+Z3zxEkvLuBtGB5JOPvypoZyG++uJe7Is0k
	 IK+kMMBjWRh+wvAEvoFqcEy7LLSxmU+NRCN3MPQ/Y8XhMG3NkBdjhNXf97y4RPPsjr
	 HAmQ95ATh8yNm1nwaZ2BKOXqbKamRRPmLacXmrCaYsYXuiCmEXC6FPUUXH5AflvUD3
	 zE55phygNHXQQ7l3UcMhaRsZSgxJn2o8gulCPofcUvkh+gCFz0m3jE7QzV43jCC0WI
	 1lj9vrLzyxI2w==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Leo Yan <leo.yan@arm.com>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v2] perf/arm-cmn: Terminate the discovered node array
Date: Sun, 13 Dec 2026 20:15:40 +0000
Message-ID: <179717768832.1310991.18103888036243579605.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207-b4-arm_cmn_fix_node_sentinel-v2-1-a0214c47d880@arm.com>
References: <20261207-b4-arm_cmn_fix_node_sentinel-v2-1-a0214c47d880@arm.com>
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
Content-Transfer-Encoding: 8bit

On Mon, 07 Dec 2026 12:31:54 +0000, Leo Yan wrote:
> Discovery writes a child's type into the next free entry before deciding
> whether to keep it. If the last type written belongs to a skipped child,
> the entry retains a nonzero type, so node walks can run past the end of
> the array.
> 
> Clear cmn->dns[cmn->num_dns] after the resize attempt so that node walks
> encounter a zero type immediately after the last retained node.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf/arm-cmn: Terminate the discovered node array
      https://git.kernel.org/arm64/c/194677382222

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
