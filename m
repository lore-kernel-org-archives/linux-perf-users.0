Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168218;
	b=mqgXJW33RCfbjUCY78l8h+KjTOt4sChjo9fKzu2YnBGBiC9NZ72MDsXwAGcOfsUCJJqg
	 yPGOdlAjAdV9CA/nIYOtseA0VT4zbkVlQfiPd+fKWeYq57Z0GrIzg1ycv2oTielagivdw
	 JpNYJeg3X8B/hyK9vaV8nWekNJxa+VrGUVHYR6oPbgexCDMbPAoE63tmWvGou3mlpsE3L
	 vXUbQJdI2cB6FNj9Tcj0JndX5t6HfcNkqKGYbKxZTvoBJLVg4MGdDH8QMs0IpQVUdzPgB
	 V3pXZd/GFzQ+jCGuwuMZ8H1zGwHROtylpD2WXjaV1TN6Ldg7CyQLgsHyt1ujZdhFfWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=79olbyLIdtGReBZ+uVCF0/m42lKFLwjsr1mj3k7qYwE=;
	b=BvCk5ELCEoBQDtXBzFSY9xqnaPjkvm0af57lvh3vUQ1M7ivIiHEKLNGTzItUNXjIqV/x
	 7xfXIhIpmQvr21bepMr1IX0TfI8A05iq0Pu8LE58ZQCQhhJj3pwb2wfbXlv69WWOb8VuR
	 fINiTu81/A9iPtw9GbInxC+wSY7stkef5Jf5BVzHIW+CG6a3rPH3qdAKAmgvMI402hmMm
	 Q2RkBTcN/gPo38xfqBfJD9JXWneG2PnuliQMWqKfIYJ1/ufRvDQ8aCgHU6edF0cskBH/O
	 Myoh4mwpgZFzNX6uAK7TXho1/iVqxXTgQEbCjtoKM/h+anp/llP+AvA329ILiUMdy5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DA5mJQql;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4EB606A689
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 13:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DA5mJQql
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 663EB1F01563;
	Sun, 13 Dec 2026 13:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168217;
	bh=79olbyLIdtGReBZ+uVCF0/m42lKFLwjsr1mj3k7qYwE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DA5mJQql7B5GkqUcmc5P9RJ4lF9UTmbTxNTAnk1yvctrWv47ImAwNoTVsrogKdCDG
	 e/nRHihyhOT44PPRlhJxlZhgKwYNE5Is7cmACMk7yiv8UFODBhiZKZOThkRSMLnuEl
	 uElVquea2yuIxfN6Xabl80LgjrFVzkCD/BVBNleXZssHOatiZY2mMHlRVEGlqxJaQK
	 cZbIVw1e5N0BAqcnGVGKXEnNNtY9qPJ9x/yRCnbTCqSpMUMOGbh+S4NZ3+EwWqZs5P
	 QBTnV2LZ/OJrugL+u0wASZkfoSiv7B/I+0gaWT/W+6Mbvx7scpJAFG9RTM3zz/K5Ib
	 24aLstgizI4jw==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH] perf/arm-cmn: Sanity-check DTC discovery
Date: Sun, 13 Dec 2026 13:22:45 +0000
Message-ID: <179710232443.2966193.16442325975787321151.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <a1abc2ce99b91db64948cfc3b639c878f896858c.1794245895.git.robin.murphy@arm.com>
References: <a1abc2ce99b91db64948cfc3b639c878f896858c.1794245895.git.robin.murphy@arm.com>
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

On Mon, 09 Nov 2026 17:38:15 +0000, Robin Murphy wrote:
> With the device isolation feature, the control registers reset to
> the "all ports disabled" value and so require explicit programming
> by pre-boot firmware. Apparently if firmware forgets to do this,
> we can end up skipping all leaf nodes in the discovery walk due to
> the CMN_CHILD_NODE_ISOLATED flag, and thus dereferencing dtc[0]
> uninitialised in arm_cmn_set_state(). While this should only ever
> be an "early platform bringup" kind of issue, it's not too hard to
> fail a bit more politely in this case, so we may as well.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf/arm-cmn: Sanity-check DTC discovery
      https://git.kernel.org/arm64/c/010bee81ed07

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
