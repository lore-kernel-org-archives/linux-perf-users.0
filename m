Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192991;
	b=30UKpTg7lwbHlB80lpfs334HODXzNG/XnwvyVg2yrgdLJD/n86Yh+damOBXAC0M8itE5
	 1q/YLpbKzz8WXgr3d3iJHGOIj9eUFinKt3M6Xkzf2ysWNLo+a1l9acoBD5t0LZFa/MgPz
	 GKzfMJLYOrTwt0j2M4JiNoby5GPbfgFwhbgue+ulfMUA/Hsp7JFVGnPsPuZFh/NBV0Vd4
	 baqFU47Auri1t04iFqmRAKwHKAM0ZD3zK1X1564YF4aqzLMOa+8LTWelz5h45at5zWAco
	 1NpaBrppnozuso7VRuToSY42tQXPFgvjcjo8iGW4P892kmAuelkCwMCMKpcryrK+I7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jq4ATbglaavLAwa8pTiRlNjT432jnXs52QDYcduWGrg=;
	b=qtLuQEXf4T/zt4IHshzvIiwJapqykAWxINS4V2bWJ5f31HDkCHoKHd9mkQDbT/GIwGGC
	 G1Q0DT9BEpwInbBV8pLd0fdocI/cMKplb491dOJi9b6zPMcTRhaOhXAER2cmqm5hlaY51
	 0FEs0/1+cZe2ZBNorU1suXbKZXohM3RlW8zZl7W5aumPlYkbzJndqaEErsBtcukJC8t1W
	 w8OOLOapneiP/5b+ik/TEmyC4/RLf0HWj3FS3+p3/t9o2nVEjO3VUqJhVcw1nLQM5R71p
	 aBI9lKZieSABDGQjQXZxTqtK93kZXyc3LHQHni2y6VHxhr9N55+p4/HQCCNX8RzzOxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=le+9tOMJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AE8606A686;
	Sun, 13 Dec 2026 20:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=le+9tOMJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6100E1F01562;
	Sun, 13 Dec 2026 20:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192991;
	bh=jq4ATbglaavLAwa8pTiRlNjT432jnXs52QDYcduWGrg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=le+9tOMJLSuQHItg6QVYr3Dk5Zyk/RH6xMt0N/YDhaVJsA7PKLNYA4w/joL+E6teS
	 2YVXul8tN0fEkuRxCgPlxZamlWl4xsEiP9oD7BwgpJ+pUaGXUcpsRhlphqq/ayNF0b
	 H4OwSjrLb8EYPDpqRlzUMbjeOaRqI+1rubabUqzC7mkNIqMztsrVWFC8uSTBYsMPh4
	 VdlfbGLUutodU3oJ3XwoL/rSX7qQsIqc3TGpUV21bV+WB8CLm+cqwK0/uGn8R5mgWg
	 EnctsgqTDE8o3UjDdL7vl8bKsJSe7EcLXWK/ColGgbQpHQJRid5/15w+IaCY/l7EUC
	 McPWV369dSgfA==
From: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>,
	Besar Wicaksono <bwicaksono@nvidia.com>,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] perf/arm_cspmu: nvidia: Fix TGT address-filter handling
Date: Sun, 13 Dec 2026 20:15:36 +0000
Message-ID: <179717492473.1237815.8444471694670419709.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127071021.820833-1-jiangtianfeng@linux.alibaba.com>
References: <20261127071021.820833-1-jiangtianfeng@linux.alibaba.com>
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

On Fri, 27 Nov 2026 15:10:08 +0800, Jiangtian Feng wrote:
> The Tegra410 PCIE-TGT implementation has two independent issues in its
> address-filter handling.
> 
> First, an empty ACPI memory-resource list is accepted during probe,
> leaving addr_filter_reg as NULL and allowing a later filter event to
> perform an invalid MMIO access.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/2] perf/arm_cspmu: nvidia: Reject missing TGT address-filter resource
      https://git.kernel.org/arm64/c/83702fd23016
[2/2] perf/arm_cspmu: nvidia: Fix TGT address-filter slot lifecycle
      https://git.kernel.org/arm64/c/b8731c759b89

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
