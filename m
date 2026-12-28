Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798430592;
	b=mT3u//XnrOtVDKP55hfJvPxPKNTsFVbi2V22AYC/udDepbdhUNNkX1WIYdHGT9aJOFv4
	 f/G4Jp/RZ89IeuuYcIGPZG5l8ce0B1zZZktQ7bWRj4BFbJwMeW45/HrHDsga9uzKhh5GX
	 X0LsHuBc6ChR2e6831m7iFGplNgTDT073EV/wgJL+pwONgyrRdWo3+RIm91WHuz8ZNvm/
	 xDfdLZKCIkT/iMdCkD+MC663yYe4oxqo2mrRooykPIA2lLzu/VqzPL0AqtEqquqXyNi0Q
	 gy5pHJS76K0u1vh2Uq8v27bwJfFm/Nenrc8+8MXLxYnRXkicm3nYxAX/bqkH/1GyoNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798430592;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fDHqGjv/LBGrovv9V02esF9YGYzqB7Ltvbm5B7z2azw=;
	b=q2os69eEnHJSfwk9vr2xPwSkeJ9PbFJovikA6kNrIHoWc/aMo5ASvHd32h3Cr+jJAgS5
	 EV0YuHwDbaSGzTabbSy/WJd294gUnUe/quQohUz//4Pwoqn6y/6G9xUSmJtQtqc10Mpf8
	 dS20FbgG/Vtw3ISLSpBnQ/V+QzUIj3w2vZhQUUpATRbR7mUd5WNhfvcKT88NoCNfR671J
	 zfLXOa35GdRXJ0tTeeRI0xpqDTyzBLHP3ryarjCIkX8w1Mryi7Y6XUcMFXqitRs17OgkF
	 2EIzeThtX40JFS90fCc+7EO1EX1WxlxB5uL0Ziazhvgnp1WEH7PQCb9ADDQIQ0RN6bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LH2EBxmH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22123606A682
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 04:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LH2EBxmH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C91E61F000DA;
	Mon, 28 Dec 2026 04:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798430591;
	bh=fDHqGjv/LBGrovv9V02esF9YGYzqB7Ltvbm5B7z2azw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LH2EBxmHwoU2CGilwMxm0G2qEmKNgfIWH6HgRl35wOx6oPpV8FbSQL3+m1sNdcwHE
	 yh1AxKKoltD+w0/zNnhsd8FyzecF1iBTpbi16RExFprRNVJfan6RJG0wg25qkkClwr
	 mJGINxVWFvpAb3Lx+qNkeXBLNr1vTGJfam9u+ZN00ooKMDSdjwklJuEumC6L3g3X+A
	 C9mgFrhd91IwqCZ+Y5jHpOVRXRaz0doFiQP82681DJ5QNdh16w1kPdcMyseAspaWmL
	 qPpno0Wg+dK1zh0ne3oRkswJy3WkHDHOKiRuZDc9/qwax9+dMnMBIQJoH9SBM90ela
	 KTajjJNcoZELw==
Message-ID: <sashiko-outbox-289965@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 0/2] RISC-V IOMMU HPM support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Li" <zong.li@sifive.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261228034100.3734698-1-zong.li@sifive.com>
References: <20261228034100.3734698-1-zong.li@sifive.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:03:11 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("drivers/perf: riscv-iommu: add risc-v iommu pmu driver"): 4
  potential issues (2 Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228034100.3734=
698-1-zong.li@sifive.com
