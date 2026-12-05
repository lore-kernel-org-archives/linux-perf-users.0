Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442829;
	b=DmurNlscFFdFjKwjPtCPESkoCRbhmUikhCAzWVdrWBUZnGk/c8c2VWP+Zo5keJtnMixp
	 hUhsLh6hqC/T7eurIxHHmJoo5jNfYo4hL1OekpDuUQqlOlQMrlUMIeI2C2O3syhvIxDYn
	 tWTY9EGqBVPCdluUJJ581darvLlL4OlVHrQwCaO5Mj8jSkYjaYJheM+iwJFUs3H1FevJj
	 ADaW6u4gi+/jM+blaURafR23OtfRHdaNuihxuC4TUqp7x5fcxKb5Lp9HjhwsM180sBnn7
	 I4Q2pK3FCFDZRrKjET9uja0yyZ99xVFp7wG820gTA5KVC/twIx8Yh84scJw75uIuEsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442829;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9Us8Ci5W3E09CRPPrSqifGb1+CW3qkYaI13wWGhfYGE=;
	b=whJ+hyDbcl6ZamUusq6T+1dTG3aoByEELibEVaE6An54klMhIhKfEevCdGkAOAO+bmcJ
	 Bgz8iZ7kD0EjIm7kpzwfOTOaFS99jBGUPmt0QrMFzOSoF4qaTFT8txSFEihsl+MIp68Wm
	 PinBLz+bGHOlxov/mGqJtELx27KvqYPSqAu6IhaHY4YGYmRB4TqD9lmXYq1xchttN+i2H
	 nJR26crnArDsgCzyiYTKxIExbpE8Zx5YAMfVWPV13uPdjtlOM9lKAgW9QrFL1R3eS5fWt
	 lLd7Uu2EWqnBiEVfFyydLxXO/PvAV2Mp0s/CVHbmT4lzguTi5f5wBfu3weJWFiGv2sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjrrCoNZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424B6606A322
	for <linux-perf-users@vger.kernel.org>; Sat,  5 Dec 2026 03:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjrrCoNZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EE781F00A07;
	Sat,  5 Dec 2026 03:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796442829;
	bh=9Us8Ci5W3E09CRPPrSqifGb1+CW3qkYaI13wWGhfYGE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OjrrCoNZlN9kmAn2u3gjW6kfjHj5VCjmpBnCBftbzKz/daGTFEjGU3AYalyYGLX80
	 Pb/VUA86Bnf2cLKmLkbhBZG7E6FmfcqCpVLQKI1XgphslxVSU2UyyIp2DyvkK6qFXc
	 RmirDwTMTcs4booRiYAP90SV0af5oCqkE52CDNiJwSgyCWSE/Ae5ovihcITcrvuEG2
	 BW5m4YCttYlbD7woNQdiMjMZNeI5Kk2A7Zz3ulcxgsqOGw6XhpqIzzb+k+CWhJ7SzL
	 PnaO8f7FWOgYt8MIgtGHQsw2/7IX9qiiSxPxBbbZ5jJVzdK9eZ0I5W5RK4W++1nzKo
	 Nfgu5ICM7FJZg==
Message-ID: <sashiko-outbox-251015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/12] perf/x86/intel/uncore: Consolidate SKX, SNR and
 ICX PCI uncore ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zide Chen" <zide.chen@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261205032253.258646-12-zide.chen@intel.com>
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-12-zide.chen@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:53:48 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/x86/intel/uncore: inaccurate prerequisite in commit message
  rationale
--

commit 61c1c6333811b4a38a88e98d376bc02052ac4e9e
Author: Zide Chen <zide.chen@intel.com>

perf/x86/intel/uncore: Consolidate SKX, SNR and ICX PCI uncore ops

This commit switches the SKX UPI/M2M, SNR M2M and ICX UPI/M2M uncore
types to ivbep_uncore_pci_ops and drops their custom init_box callbacks
and ops structs.

> Now that snbep_uncore_pci_enable_event() programs the upper dword and
> ivbep_uncore_pci_init_box() uses uncore_pci_box_ctl(), customized PCI
> ops for SKX, SNR and ICX become redundant with ivbep_uncore_pci_ops.

[Severity: Low]
Is the reference to snbep_uncore_pci_enable_event() accurate here?

All three removed ops structs (skx_upi_uncore_pci_ops,
skx_m2m_uncore_pci_ops, and snr_m2m_uncore_pci_ops) already used
snbep_uncore_pci_enable_event() before this change.

What eliminated the remaining difference with ivbep_uncore_pci_ops was
moving the ctl_offs8 flag into struct intel_uncore_type in commit
"perf/x86/intel/uncore: Replace CTL_OFFS8 box flag with type flag",
together with ivbep_uncore_pci_init_box() using uncore_pci_box_ctl().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032253.2586=
46-1-zide.chen@intel.com?part=3D11
