Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193035;
	b=mxMi3IqT4mcPXLuAuj8E7rmRR9b8x86X4C601TTwH2sg05NRlEvYHUlLL4w1hb4r8mg+
	 LXek2OIvaDnPqySAp+/QG4+Pg4IFID8qz5zImLo2kHzB+j3+SCXUcR1j8x36Vb+HALbGw
	 9uH254u+6zmVdCnMIFzhLOWKUBiTN/u5+BukHzStwDvCNMDzUIo/hxGlBsc+Pz+ly3XUr
	 XMjS0OWVWnhTu35n5kU5wE8XKTwILNWxp8a4BW0vcJUkMwuzWUa456fMMW08lVWok2qJr
	 78q16+iu0x6LQtY7Ht5/lBkX8lpNW6YyQ51NNS2NtxMZRZUon6ziZREPt2qTxG6EhvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TabfWEwbUh1DuGZUtNHgRFqVS43AjDuftbxJWB8Vk2U=;
	b=sIjUC4zJJM6YOwF4CMnnsoP2F2yhI6VVT3IO9OgLFHZ5ZJ/Iri03qECqA0cZ7peq59Zw
	 1XOF8J/3aocCLsun+9Dp7yxC7PDhs3iJOsowYYF6sledUjk4OzU59QDvWB9PXvs+ThKvy
	 2pMdBGJh8CBC9UTO1PYjD3SbgjgC77QC+9Rxdc8zOKzN/fjNspNX+3CosgY+nZPs+cSza
	 v3nXGMDkGwWk1AqHfs7dBy1NLP5Tu7mc/iucLdoIGmQRkIFY5LMEUjznBW9SCj5zEtpAG
	 0JQ8HE2yNdFcwsmAkggRVYTvqSPtgVP+BTZsxYpXCyRfuEuUohF21trZFJYO78boyCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHotqles;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC42606A32F;
	Sun, 13 Dec 2026 20:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHotqles
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C4251F0156A;
	Sun, 13 Dec 2026 20:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193034;
	bh=TabfWEwbUh1DuGZUtNHgRFqVS43AjDuftbxJWB8Vk2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gHotqlesoeABpWZFcI4UrdT1NYVa0h1O1QSJcn3GjSrqX5Xa045zHUhJbVbqdJ8O7
	 6xTpkXi7DkukeFQjs1nq509H4xbQ2PsUH5Hlsrp1dqRCX45IO54xYQjp+g6stwSwLX
	 lgGEe3QCDQLuTXV2zu35NgdOzDDL7xlfp8CcFhp7DxcP76sINj6pjvkVvO8EfhGcJZ
	 gGR55vX7toOyKJY6Z2stL7rp61uthTsu1nNoEglWBr/kUiFjUr8NBLa+qAxXzamn1F
	 1Q0LILvT/nhVuwXx6SGkZQMz+ED3ctWynaoWEgsZpbWRzxKm/dxOwhmTsYEuqlMgPo
	 uEnl4pbo/qjOw==
From: Will Deacon <will@kernel.org>
To: Frank.li@nxp.com,
	mark.rutland@arm.com,
	Xu Yang <xu.yang_2@oss.nxp.com>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	imx@lists.linux.dev
Subject: Re: [PATCH v2] perf: imx9_perf: correct event IDs for counters 9 and 10
Date: Sun, 13 Dec 2026 20:15:53 +0000
Message-ID: <179717514201.1239793.13277101280933010077.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101309.3362388-1-xu.yang_2@oss.nxp.com>
References: <20261202101309.3362388-1-xu.yang_2@oss.nxp.com>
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

On Wed, 02 Dec 2026 18:13:09 +0800, Xu Yang wrote:
> The event IDs of several events for counters 9 and 10 were derived from
> an earlier RM revision that contained incorrect values.
> 
> Update the driver to use the corrected event IDs from the latest i.MX93
> and i.MX95 RM Rev 7.0.
> 
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf: imx9_perf: correct event IDs for counters 9 and 10
      https://git.kernel.org/arm64/c/e8914949c062

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
