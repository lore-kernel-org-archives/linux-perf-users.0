Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168205;
	b=JflB+rapS7YsfwcYwrPptgPVlCfPcEYimB5DoPbPgHjobls/Fqocx9IahwM2Of5+IPFq
	 3d7tf5HMWa9mmW6kH+4I/uP/ntjFmysZzfTR7RgWtZuw3EZKevwxZRG5c0qqvHZXcR9W0
	 SkFQQbIuEKDxYUyR+dIECJerOufNJ5gOuoeiaf+Vxv9QLzHRwJ977qVSAb/VxIatHLzLw
	 oee1Ay75wgHlZcjy57ZZu8gpKViArpKpU4s6HZUbnHx0NpD4+oQSp2cdrX7/4K5ra+qfF
	 d5z6mKBC8DIPzaWgbsMgA2TW7U+UPxjzRUvE3aiIJ125Mb1OJ93lRfeeFGna/6awYZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WMRhRnP7MxTnnsdqYyh0RjCkAcydxczk+6pNl9ausWs=;
	b=1pycphFghN5xJKLvyewIUJdKCQ7Jrhal4PMUYenQ68JjAquLCWuBCoF6GxTNI+y0V+7I
	 X72jVqwlCG1TavN6CpuWzucvU367gE+zuZyHwAtdijgvX8rza/5KBmCWC1AjuAKFjSZj5
	 brQ2ig06XqkLItzxkvNA1nIDqVO4NO4xaIKCPtI1xjdmcm75ot4sfo/8j5NFhf5Tbr8zj
	 Pj2zptDUxeQBzVgAp8cf5owBpwLaYXJV5mMUpn6OKWNi0YOR1YF6Lg0IxkA/OCwgpGD8l
	 UN4X8cp05ZifZaiaDcrfZTLjmNWho2hqb7Do0DIWskzW5Pc7YGpwcamTPfbtQrd250w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=if7hbdFm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CBE606A31D;
	Sun, 13 Dec 2026 13:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=if7hbdFm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 732501F00936;
	Sun, 13 Dec 2026 13:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168204;
	bh=WMRhRnP7MxTnnsdqYyh0RjCkAcydxczk+6pNl9ausWs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=if7hbdFmuK6LxqtEQd0zm1uNMfxI+/6ql5OcQEN87amrwnVZ2alD28BM9olJcgWYH
	 jJ4G79aCSiNOEJSNZuO8QcbNNO8eMeLV02vzVy/8LjXL0MdgOSl5/4gZKve/rVC05h
	 YGC0Ywg6Q3rOWaeJC+PWZH2cFaf5u50O36MxeqkIfuIEQdFDKut5Lc0oltyDv+HMWY
	 6DVbZL1nfok7be8hHJtwIAjr9AOYNB2FnHu1CSAfON2GO4GqANnsFfsyvzXjNOs1/7
	 J3YQrlubfEzIU3fU8FNxNJUBggjuQeIBmBC02NGLVIbqqPsq/rlT241Aq/T3fXgT66
	 AvG0IJIsTeKmg==
From: Will Deacon <will@kernel.org>
To: mark.rutland@arm.com,
	hu.shengming@zte.com.cn
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	pawel.moll@arm.com,
	arnd@arndb.de,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhang.run@zte.com.cn,
	he.qifeng1@zte.com.cn
Subject: Re: [PATCH] perf/arm-ccn: Set up the DT base before requesting the IRQ
Date: Sun, 13 Dec 2026 13:22:40 +0000
Message-ID: <179711104667.3139529.9158589590717962036.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261113163430071vxN-ZVM94Ib9cZ18HMyHa@zte.com.cn>
References: <20261113163430071vxN-ZVM94Ib9cZ18HMyHa@zte.com.cn>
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

On Fri, 13 Nov 2026 16:34:30 +0800, hu.shengming@zte.com.cn wrote:
> arm_ccn_probe() requests the CCN interrupt before arm_ccn_pmu_init()
> has initialised ccn->dt.base.  The interrupt is level-triggered, so a
> pending overflow (for example one left behind by a previous kernel
> across kexec) is delivered as soon as devm_request_irq() unmasks it.
> arm_ccn_pmu_overflow_handler() then dereferences the NULL dt->base:
> 
>   NULL pointer dereference at virtual address 0x198
>   pc : arm_ccn_pmu_overflow_handler+0x20
>   lr : arm_ccn_irq_handler+0x13c
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf/arm-ccn: Set up the DT base before requesting the IRQ
      https://git.kernel.org/arm64/c/54f966e1f481

I dropped the changes to the comments, as I don't think they're really
necessary. Sashiko points out that the irq handler can still generate a
WARN_ON_ONCE() if it fires prematurely, but that's better than a NULL
deref...

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
