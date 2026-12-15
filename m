Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371263;
	b=NhjK2zDXyL0bF2HS4FlKkrVqFOzwkoYYn6oeHnhbI2HLBgZqG5eI/HG8KUSQFnwATH46
	 ZVv1Cs14BMT/nAZrqfTnB7oXGt3yBkViJ4ZM2tBN6bHkbCpxc2mAytwKU6gJoI+eYKch/
	 uTPw5zcxsdUWbUKwo7kN5lavw5q2km6F7tQJDNV00j2r+jKUuuTrx3plsnAEdrVZDh+Yv
	 MmI9YW6XUKkgoTWD2XzzHSNZhqEnpyjnvbkBrGSLe3oWsU3Wqn4+6nzz6vpduZZFY+/FT
	 i96C4ziUnUtmwM0hkc+0SUco4ZuSnqMTR6k8+rkiaSncrdJ5ZUTFmH64X0vLmvfidDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371263;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M3QDkpyi2MAB4cQTFfMnCW1AE0WfpQhhiC89lXhA2Vs=;
	b=uMjNj1VD5PJghRDL36hnd6zL74DEwEN2l1yqmvi6/ugl9+vQbrD3NJOUJ381o4uvMXIP
	 pH1cPzBXmQRYDrMLAfXHQ6QMvkewrxsVs2nJO8YRqQgWN3Ek4hfwLhmHP1NwoFZdT5nEM
	 xaD4mUJU7JdCJm7iUObY8FxUV4RZGAIoo9pcQnGmq6YgDf2Pmt/QNg8W6L3E6lkKem0rP
	 GLeRk5+VIzlqAgmK+PM9Tl6hI/JZ2VoPYTrOLCnZdW/gseNJMm+Nv3rW90ukjI+IkJSqi
	 guaGvVzSXfc9zcqOUaRTlqXaa6svexHDZBaHInVtaNytAodjj8s2TEta/Cl7UEQ4nzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwAeVk1t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BD2606A698
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwAeVk1t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9981F01573;
	Tue, 15 Dec 2026 21:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797371263;
	bh=M3QDkpyi2MAB4cQTFfMnCW1AE0WfpQhhiC89lXhA2Vs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jwAeVk1tVZroMBcS9EW0AY8JPUjP+GphYdmkbrDqOw3NezKN9mzrBiK8zPhx9WA0z
	 DZqQtkbn1TX7QZdoRz3YuzJmQVCZKK/RZt3Bk7DcyVNuGgdZqmWqtQWOeCu7C/H7WC
	 E/vOPlnEGRMT3FGHKZP/nFHiTQ9RmboWwDkvMl2VvB0T0bYkUBSbDfUresvh3hInaP
	 tgP/ZWohyw0Em0iWU08SSW+0bN+SWvKaRr9CAkCYDdjDhRoKqMqqdVmt4qSv7+LeEm
	 6zxPuLmul12QZiHh1e+8ffcZ3TPGbkq2bboxQdhCk2hN/gRAaU2UNyt00oaSJjiASL
	 26Tkh7CQT95uQ==
Message-ID: <sashiko-outbox-271495@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] perf/x86/intel/uncore: Enable extended umask for
 DMR sNCU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215213530.1762076-1-irogers@google.com>
References: <20261215213530.1762076-1-irogers@google.com>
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
Date: Tue, 15 Dec 2026 21:47:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] perf/x86/intel/uncore: dmr_uncore_sncu drops extended umask
  bits 32-63
--

commit 39e15cca826203050bba6fa0d5d983f41932d4a8
Author: Ian Rogers <irogers@google.com>

perf/x86/intel/uncore: Enable extended umask for DMR sNCU

This commit sets event_mask_ext and format_group on dmr_uncore_sncu so
that perf accepts extended umask bits (32-63) for Diamond Rapids sNCU
events.

> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel=
/uncore_snbep.c
> index 1b460cf27a10f..2e9f66ea2e4fe 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -6743,6 +6743,8 @@ static struct intel_uncore_type dmr_uncore_cncu =3D=
 {
> =20
>  static struct intel_uncore_type dmr_uncore_sncu =3D {
>  	.name			=3D "sncu",
> +	.event_mask_ext		=3D DMR_HAMVF_EVENT_MASK_EXT,
> +	.format_group		=3D &dmr_sca_uncore_format_group,
>  	.attr_update		=3D uncore_alias_groups,
>  };

[Severity: High]
Does dmr_uncore_sncu still drop bits 32-63 of hwc->config when .ops is
left unset?

dmr_uncore_init only registers PCI and MMIO uncore PMUs, so
dmr_uncore_sncu inherits generic_uncore_mmio_ops or
generic_uncore_pci_ops.  Both enable_event callbacks (writel() for MMIO
and pci_write_config_dword() for PCI) truncate hwc->config to 32 bits.

For MMIO boxes, intel_generic_uncore_mmio_init_box() also never sets
UNCORE_BOX_FLAG_CTL_OFFS8, so uncore_pci_event_ctl() spaces control
registers by 4 bytes instead of 8.

As a result, perf now accepts UNC_SNCU_MSG_RCV.VCR_WR (umask=3D0x100),
drops bit 32, and silently counts the wrong event.  dmr_uncore_sncu
needs 64-bit control register ops (matching spr_uncore_pci_enable_event()
for PCI, or 64-bit MMIO writes with UNCORE_BOX_FLAG_CTL_OFFS8).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215213530.1762=
076-1-irogers@google.com?part=3D1
