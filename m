Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168216;
	b=oGHfcs54TWRi7ojVZgU23EzUxqFm7mHoLi/OL5baWO37pHa53YxgGSAqmzCPa5Wfo05v
	 ZOcRUnKtSnNNFe6h+crCBs6/wqWVMHEFO6AcA4EsticI1MSRP0yYGXCUGgcD8/SovZoOb
	 6dgnR55H+GvCBg0LkOD4PjTzLeKGa9FgSabD/wxeCuqJn9SFYZ488rQJGM9BttltdgfBf
	 m1mj6ghKgWcuAxUZP2K5KIPGj7XFRRnvQawex6hu6IcmfOTInI7bwX+SeocYQWg0f6Fzq
	 MUFS3WnQ79ci4+V0rJa/dkeI5xTSHFFNGMRVUyK8+ASBvqTIs/oMuydxodGpxwRfFuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dEoSQHu4f2mJKO4WTidDy11gBzL9Z18dFSsZ+90TpL4=;
	b=2cl/To8OzyP0wazFoFxYviiBh42RFLKbg9X3wiMeIHcsq3QqxvfcmBD1wQtNtQ41NOMJ
	 DRIipyIfkoMaW/bVlvhaJCvPGocm3z+iT37CvF3n847oT/5yNKpfbm1VKHabfmRbO6SI2
	 SMItpQByitQpV/1zXlcp2YZRLci0TGeTcihU754P5P+T6fGH7AtJijLJiQLNM6jkCH+mx
	 aHiYxMeSsYNDQJQXgmWVCwW0ZqzHdQr74FAtZIpt38D9PjhuFKyygjyLk/CFk0koN4IS2
	 u3FKYBb3/jjHFfSPL/MyDk1XgsyWB5sopHUP7CxS/dnIrRXooPX1pdlKA79faLkEDDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojfE9nPf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED6F606A680;
	Sun, 13 Dec 2026 13:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojfE9nPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDE471F0156D;
	Sun, 13 Dec 2026 13:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168215;
	bh=dEoSQHu4f2mJKO4WTidDy11gBzL9Z18dFSsZ+90TpL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ojfE9nPfJRagwzPb4P7TLFCknM5UiO8YQI+IRWClxZC+gXTL2yVDMyniNdfVMdJ+S
	 CWyUGcN5FVIOFs0tlODZrYIKyqNZIDTqfWiFTdxqRRqdTbyxLNz2GbzKnjmZUMETe1
	 GAdDw1EPZNGw/O/ZgdMf6g09SiEpdD7eiMYzZ8vSexZpbPp7gKWWnt4BGIcI08Lwro
	 pIx9mA6ZEGxrCdeA9DmM6lt4I1wWRpieF8FrOO+wpVX2WIO3+scAAHx3Be6Q9JoKOu
	 sR4nXJjFl69ZrUHcFgcRV8/3TfXbbIo+u0Z11Cqzpjl5agKz/r0WJvBXhTOSsdzu+d
	 j3yMCMzFE0lzQ==
From: Will Deacon <will@kernel.org>
To: Ji Sheng Teoh <jisheng.teoh@starfivetech.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] perf: starfive: Fix potential per-CPU memory leak on probe failure
Date: Sun, 13 Dec 2026 13:22:44 +0000
Message-ID: <179711016910.3130200.9292157172352121501.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261111-e5624093d6-perf-starfive@mail.sdu.edu.cn>
References: <20261111-e5624093d6-perf-starfive@mail.sdu.edu.cn>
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

On Wed, 11 Nov 2026 20:23:16 +0800, Guangshuo Li wrote:
> The per-CPU hardware events remain allocated when a later probe step
> fails, although the device-managed PMU structure is released.
> 
> Allocate the events with devm_alloc_percpu() so failed probing releases
> them after the interrupt handlers have been removed.
> 
> This issue was found by our static analysis tool under development.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf: starfive: Fix potential per-CPU memory leak on probe failure
      https://git.kernel.org/arm64/c/243776f9c143

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
