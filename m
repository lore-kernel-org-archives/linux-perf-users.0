Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193023;
	b=xllmWiafnSbi6O4i8BMkdn1bVMNLGud5juM/K0Am0caxCHfJkwqJhCv9uRuJdKJo0WMx
	 9Xjo8N/dhdHWRJnZjGg5rJzJb/Ok5OGoNidBHTv6b/iQng3xmWyKTgQ2LXGY3bFnBOz8k
	 JX9b0wnYkMnzXWd/LuwBxRiUe2iielbTTjijan38b/OMdp1EusSbZzKJZJJ+ae9RxAAOJ
	 x1ZeJ1/UhUSq66uuFcuwszSIIY1AwlzhIDIW7Y3CZOwdSX+E5+lkG+EESU6BYp++vHXqs
	 W07SV22dDYSmglal5QViTM9YnQ04NOccbNt6ostkPdw4K4YviS0Gq00qOeo112sR2jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LvKfQurQgP5FYvvHOX2NOJ9fHXXq/u6x+HKFNXs6TKg=;
	b=fcMp9FNJzcGjxB7qncoF1RtZ0mPZsG5tRfhcv3MJ3sPKT+IyqK5p2gO/UX/2XVpUckeg
	 f/iZMfkwm3IK2iiIxa5dRElky1tHqvHwWzZCDOaByYhg4aGQ5jB9KRmEwd0Ud5L1x6sNr
	 gg0pgwZto9ISYm0HQ5DOKI9CFdyE15Q9VxWX3LvAssq/FpC3v4LJfNFsilHO+s2ME0E2v
	 Wyg5WcblGsItsTdVhWbvjdkq8E2hfN4Iz7L6/cDTS2sE8Qcwg24XJCiOzkvU+aM+B3FqR
	 rFXuemvwh2TJxxnu4w1dOZzGz5J6AMLhAxSKvbQlgMi5VhHNjhMp5HpXTS2EwTDX4/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emTGrnak;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19005606A32F;
	Sun, 13 Dec 2026 20:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emTGrnak
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1951F00936;
	Sun, 13 Dec 2026 20:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193022;
	bh=LvKfQurQgP5FYvvHOX2NOJ9fHXXq/u6x+HKFNXs6TKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=emTGrnakeov47RFBIOuQNKjwWOKRRpYyN9gb8ddMlVHGuuHx/+DwUjJpJG/vvLFLS
	 vtx/pTlocOqimwcl2eFx6iEWaEUTeONs7LMIQLE76k/lW/frj7SkuhpGTyC+iZeW6u
	 oD8tbX2azOTAeCipRqDd3WGLPc/dyrvZPkv7CX58Ed3IuNI4f4LhtGqeQNmDriihwc
	 UjGUuZ+pvpJlDiXmqZG8vmSHI1vZwlh32WnnSJOMiPJHjgdEgQzcunWDBMpfOmNi0v
	 nguoEQaoAQWGtZFStTFWeNYH+nGRtJEAvH/n2E+BUsXVkQRQowiohCh5n4LEmRw7V7
	 CDj4wZm6NiMfg==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Sylvain Chouleur <schouleur@snap.com>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] perf/arm-cmn: Use at least 2 bits per XP coordinate in node IDs
Date: Sun, 13 Dec 2026 20:15:48 +0000
Message-ID: <179717921109.1328869.9841995026293743913.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261125-arm-cmn-xyidbits-v1-1-6f7bee891859@snap.com>
References: <20261125-arm-cmn-xyidbits-v1-1-6f7bee891859@snap.com>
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

On Wed, 25 Nov 2026 17:15:53 +0100, Sylvain Chouleur wrote:
> The X and Y coordinates in a CMN/CI-700 node ID are encoded in 2 bits
> each for any mesh up to 4x4 (7-bit node IDs), and in 3 bits each for
> larger meshes (9-bit node IDs). The width does not shrink for smaller
> meshes: a 2x2 mesh still uses 2 bits per coordinate.
> 
> arm_cmn_xyidbits() derives the width from the actual mesh dimensions,
> which yields 1 bit for a mesh with both dimensions <= 2. On such a
> mesh arm_cmn_node_to_xp() then decodes every device on the X=1 column
> into the wrong XP: X=1,Y=0 devices are attributed to XP (0,1), and
> X=1,Y=1 devices to an index past the end of the XP array. Their PMU
> events end up programmed into another XP's DTM, with the port/device
> select of the intended XP, so the counters silently read zero while
> the rest of the mesh works.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf/arm-cmn: Use at least 2 bits per XP coordinate in node IDs
      https://git.kernel.org/arm64/c/241e25cd5c1e

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
