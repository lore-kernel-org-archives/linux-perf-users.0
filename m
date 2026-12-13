Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193005;
	b=CzRCznsDy7BqgzAftc82mNLMqZuVpTiw8RoYfCxgN6hQZvkb395vfjSipLYVxg+eSGXn
	 wNwRcbHaTUbwxNMawf5wGia5l8NNwzFTjm8qzyqLlGM7iM4G1rX5uPlEX3tXhG7i3sT2s
	 0H8kjv+v7qR5QkwOUKu7ov1/VZ4nLaLa13GM6EEnAwPvAPykQuXmFq8w+Uta5TMpHZm3X
	 Nfd+uKCukONFzk4YlCdW7/uxDjVDYr3jHqpt1i8l4UrqRxkw+TL+y764owwwWWGa5cRZf
	 Ac20Na7yiJ+vAkeOsHWoJ8nld4hYo0jDlSfHNMcPp/NeX6OlBg5UwU7VN28R+kLyF9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=b5zjLyVIUW54qvrHyLPpXlafF/YEaCWopQ1i7rG0l2w=;
	b=G9BYhhH3NJwxf6ZED3ydhBqSAMNP96qHIRfWdGcDA2Aa4NXcURLDprd+mGDqv7wxpKRr
	 1Pl59Xbl7TWm6FCmCOT6HHxD34hLfwckwgneB1OJ1wk149xaumSdgDaM0McCEEgrGAYlN
	 5YuD26LLjGNtaejLZSdcukAoMyL4PQQ5p5BcheiyL7IH1orJE66POwfha6Ry8HLfmecdB
	 gzesrBjaOwzNQri+pt4gaDVjV+Sa1MM7E+yXG3fCzB+TuZjmZ/iyRwJJcAPSVbPb+iQku
	 1lsrp4VzHIImhRIRJN2WJNuQb2zA4SAYwdgIZXthuDm/Mqysf/ykCuhZGOHEp7YKa2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajrO6BiB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80230606A32C;
	Sun, 13 Dec 2026 20:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajrO6BiB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F2C1F01568;
	Sun, 13 Dec 2026 20:16:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193005;
	bh=b5zjLyVIUW54qvrHyLPpXlafF/YEaCWopQ1i7rG0l2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ajrO6BiB2dWoH527PHmHCNmzGf7t7ViDEliEj58litWbS82XJnJgCLHkvl6rkhbae
	 mFDrr2RyFQAJzLKTXFIYvfJ/qhsDiasyRoaoqa+89otN9H5j84lca3lYul5LXIdHaz
	 +sps/xlTnyVXcCG3opHmyHNIkz1Cg9NJ3o6r34EF0TCyPHZk1Z9gdrPpaOenlEV3p/
	 5BNP4OO+9WxB+koreMs8FYfBCum8fRzkrK7KLeVIbHIdtgYmriL28LhrhprI7pRcFT
	 3DYqsiFdEqM2ZmvA7Tr2R4Gz7k9fapDIKrLAsQl4WbMIQnvBjhj+4vCWWSOfZLB1wj
	 3yJqC0u7BmBMA==
From: Will Deacon <will@kernel.org>
To: mark.rutland@arm.com,
	agustinv@codeaurora.org,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH] perf: qcom_l3_pmu: Remove CPU hotplug instances on probe failure
Date: Sun, 13 Dec 2026 20:15:41 +0000
Message-ID: <179717290416.1217405.3912579053536192823.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-a35bb25eb5-u21-0@mail.sdu.edu.cn>
References: <20261126-a35bb25eb5-u21-0@mail.sdu.edu.cn>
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

On Thu, 26 Nov 2026 16:29:25 +0800, Guangshuo Li wrote:
> If perf PMU registration fails after CPU hotplug setup, the hotplug
> callbacks retain a pointer to freed device data. A completed probe also
> lacks a corresponding removal path.
> 
> Remove the hotplug instance on failure and detach it before
> unregistering the PMU on removal.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf: qcom_l3_pmu: Remove CPU hotplug instances on probe failure
      https://git.kernel.org/arm64/c/23a1ed0a30f8

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
