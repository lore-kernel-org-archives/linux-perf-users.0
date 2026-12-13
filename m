Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168220;
	b=kVrPxHHxJYeb2dv5b3GTIE+B/M0xI3e5c0+5H6rF94cI90wSGHkt0X/uD5mbJR1KZa/o
	 ZPiSh2eJNdpA1OJ4UzmRUErVvNqf0qS6oXdpqDqlb4Wc9NsQkDSacAbbD2lMBjOr3ivcW
	 XkqzUGezsdie/kKCHewj5LNBW0frPxU6hKhY2/hQMyhOJdb/WGIsUl27vQbfMWwWXvIps
	 yf2OHwY6uxpYcrrdYEXU6t0wqN5v4f9Yw/g/9WK3g29u+Vhq11hqibXW0s6Li8cVS5PDr
	 dhZSe3yWZCEtayfpwu+puk4P9qnNs5E14zf7w0ICDcRGnYYTfAN7c0oq6eqIdkOcpog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168220;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pDP/T6MQRSvU0WZkgbHSa4rhRL+6/BA1tDZ3tr86Quk=;
	b=x/Uw52zQ7c3hMAkSh2ULWOqwtvGGS2ztzS59HaU25wcsBf8z6OyXmZwXcC41zqHGuhOy
	 /Ab9eyFKIsEsEUV3L5+6VIW2DX/bvUZ1YcF2/SdL2/3XgdME8kc85IYsRMDkg7x2FBltY
	 5AJrL32og+Z9WujiQeQFcl5WuB1UVCNhgHHWwGVfz7xOOYBTJv+9gdrzD5fpPXWE1IWd5
	 9cxGIIU1KVkecfTzpah+TbZ3ayUqLo2gXf89SanEK22hMk4DaDBl0Qgom/i2V/rs9Bnmi
	 uCOX3oraNU5y7Z7Fir2mc5uKti2Udo/S3OwRTcczE2FwBw+nYPc/42LAWKK2inKLD0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhNHxvxR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611A8606A334
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 13:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhNHxvxR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7754A1F01567;
	Sun, 13 Dec 2026 13:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168220;
	bh=pDP/T6MQRSvU0WZkgbHSa4rhRL+6/BA1tDZ3tr86Quk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JhNHxvxRdTVIJ5HaxK6i2OJc5Qd3LAA214CyrIoOLO5mDPJeZm7NQab4xUxIOSiuy
	 UvMUiVEkUGsDiKfSzrzZdZBQO5EsoosLi8J2Daf2LOZelg5ReVXQlxCyxdwuxVRrXT
	 59J2rWInDQOvQ2eHAJdMJxVmraae+bD9609d4DxwKSkwETG36o2Xh69l0ZVhu7fZ3G
	 Ps4uqKtsG1C1lm+qb3RqC2cAldewCwBjHP6O2z1VKwqj2iz/duJS3Br/RJmi8XwAKZ
	 iNwZMhxip2Otc3+h0d3UpOIeHNvRn2mqu5hzJKR/O0u5C2/PhTt6ZxAa9RSLLWGYn5
	 tJTRZCbkOSl+g==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-perf-users@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] perf: Process subdirectory Makefiles unconditionally
Date: Sun, 13 Dec 2026 13:22:46 +0000
Message-ID: <179710219865.2964618.989768676292930372.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <4b2e518499270b2a6cab3e04a1123458d82d2759.1793990977.git.robin.murphy@arm.com>
References: <4b2e518499270b2a6cab3e04a1123458d82d2759.1793990977.git.robin.murphy@arm.com>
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

On Fri, 06 Nov 2026 18:49:37 +0000, Robin Murphy wrote:
> Our subdirectories here are purely for file-level organisation rather
> than any particular build structure, and everything in the Makefiles
> is already conditional on the appropriate config options. Plus they're
> not exactly big and complex, so for simplicity let's just drop the
> top-level conditions.
> 
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf: Process subdirectory Makefiles unconditionally
      https://git.kernel.org/arm64/c/eb6892b96b30

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
