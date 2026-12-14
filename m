Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280692;
	b=gm+c2tHyRXfAUrpALHKY5AWvaZ/UpJ9D+hh8YvVzroJ3YzrFYkdm8QIsbQyNbfuLKrRH
	 iwK9jwvR5qHyDFU6hCg/MiLpVPt1ii4ID6PeE0EfRIF1l3k1rhF+5yGbF/BiUtY4XpNe5
	 cp3PSguCxER7v8h9c4zaay3QDHol2n1TkJlABaG8QfPIJepOnIhagzHt04KDIRBBocXB+
	 TDFjPgEdUykGJ+WS4gpkcg0RM8rvVtBjQ2BzmPdaCrsP/KHI8ekpdFrXorDkFl9OmE1Yh
	 qH8KQRWJo45AMNi6EpNUgSCbXHMaXX8b9RQKVD91AruBnrGlM7oRnjBgK1j9CjIqWZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280692;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Eh902PcL8E5Y6aRmSmNCDxCd6IiCz+rIYZx/uDaDMFs=;
	b=5mwDN2B0joVCqmXRe97m9jmyFfbb2AiL9YfMCVStROEaDZkv+lJDsV3qEhSvnHli3ai4
	 tHdrugfAUXsvHLGL/wUbI7Gh4JGOls0jiYlV2sLL9hmWZ4chlEBCWjIeMWdqYZ80wL742
	 Gf7BzbRa4S6CiLpHZAkgdM4o9SmBu/AeBxsrDrTj/gGWF17im3mYi7O8PojZo5NPpVnVO
	 /4PibMeKAfJWYyeybccPXl24LK3xe7GNSDeJQDvBBASz1dedFwv44Bn+cGxLFgYFyu2gH
	 xf1rviuURlbf7f4OI9n1aHVbsgpGtXSDrmqQMbgMHus7k8MYhYls/Dfmjrkfqnxpkpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNVo7MhG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A925F606A327;
	Mon, 14 Dec 2026 20:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNVo7MhG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDEBD1F01566;
	Mon, 14 Dec 2026 20:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280692;
	bh=Eh902PcL8E5Y6aRmSmNCDxCd6IiCz+rIYZx/uDaDMFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bNVo7MhG7F5SEqP6kxsXXHK6/aajJesryAsXrq2aqDI0aM9CO0udXBfjui38Bd019
	 DpsYcYG5OYKh9suA8ixrDicg24gOQ2VSZxVAsrYzC22LWS9VPM5xo3U0us6TWEjwj7
	 uIvuvKRv0LVxqwMIHPPQviDG5JMfreUjoHPMmBzF2yGpWCmOSc3Lo4jXuUytJXLf4C
	 NnuJt3srnrlOpWLf8Jo/rTVhK21JhCersSraxCeQDCHYykxUo5CHrVZy5JPO8cDqaR
	 bfBSGrqsfQpU2nawdkpVzktOUU1B+TzkavutOwxvivMeuR8ymySm9c/m64N3+LFhYC
	 iNn9R8zlvhOBA==
From: Will Deacon <will@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] perf: arm-ccn: validate the comparison mask index of a watchpoint
Date: Mon, 14 Dec 2026 20:37:32 +0000
Message-ID: <179727195019.4178681.15507993167884986237.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214082235.52808-1-zhugl3@xiaopeng.com>
References: <20261211101653.1859825-1-zhugl3@xiaopeng.com> <20261214082235.52808-1-zhugl3@xiaopeng.com>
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

On Mon, 14 Dec 2026 16:22:35 +0800, Guanglei Zhu wrote:
> A watchpoint event carries the index of the comparison mask that the DT
> should apply in bits 30 to 33 of attr.config:
> 
>     u64 mask_l = ccn->dt.cmp_mask[CCN_CONFIG_MASK(event->attr.config)].l;
>     u64 mask_h = ccn->dt.cmp_mask[CCN_CONFIG_MASK(event->attr.config)].h;
> 
> cmp_mask[] holds one entry per event counter plus the four predefined
> masks, and the field is four bits wide, so a value of 12 or more makes the
> watchpoint read the two masks from outside of the array.  The masks are
> then programmed into the watchpoint, and their contents are whatever
> follows in the allocation.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf: arm-ccn: validate the comparison mask index of a watchpoint
      https://git.kernel.org/arm64/c/bc1144c66640

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
