Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414507;
	b=N2vbKSrl132432wgOmz+U/wyuZ7M3hed2w5BzGV/fsqtmOiTbB4uC6RHhcmv5PWhWtSu
	 WIIyhylbkb4rsD732GT09PFJtGPcsr0f/H6f7WSJszC+PnRSrSI2DhwMMrRSa01zj7b0V
	 suPRvYRqs1ZB1yAScswTDugDMN9agUwkv6o/veQwOcDpo6Hgoa0nEPLdk5pYjdVr47TQN
	 OKJ8gXbaTbB4z9Ow7j882L0Cq6xhvNjeDhINpeHDbkVRa8pyVIAkx1nhvwUZ1TKGAtS7X
	 f4WoFSR6ekcJRrN2zfgjVJfkkiaUoc8X9Dh74YHTGkrBEdRMH9Tlc0r5K1gRekRQMYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F0hleKgpNfShl4iIJkv6RSYtRW0xCYrQscA8RgmIycU=;
	b=l0Us+X5t2VFPCsgILp37c6x5PeFBEagS6ShDZSeE/xCdAGusQNs6EZlUWkfqQUTvs2yn
	 leofaEudt1PlIY9xkSgThFxBxQKVzQGw+D9TYX6HhcW4jTbWgaYlsV4ZEqY+qH2W1I/Dh
	 3izyn+Z/fWiRsjTNhitn0bWzq8GlVPpnjq0KLmPMQc33yq23Fxl8WvMmewrQuwy9NXCwT
	 A2nawl07QW6S3hsnvYXxUFW3bfNoR1q2KTvSz66AtBSC6dq/I1srRktrX9bzq9KvDiBrd
	 I59SJaRBvaKgA/9zqg2/ehyz1DZmzvHE49PWdF0C3eXNRf0/eWWZQO2MvsftwqvWCRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARvIlrG8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBA0606A322
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 09:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARvIlrG8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57B6B1F01562;
	Wed, 16 Dec 2026 09:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414507;
	bh=F0hleKgpNfShl4iIJkv6RSYtRW0xCYrQscA8RgmIycU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ARvIlrG8zu9FJ420r5IzvFehswGqGLVjJAg98FMRrK6COje2WYCPrDSVkAvV/K53T
	 vfmzHLiPDWPLlOMkqcXiOsWaduDgi53pPbvk/q4AfpuX4IWpX1hhm+u6EJ8SCpTDYk
	 57OjLtY0zdw5RqEl8GJ+XA8VpJWNhpKZPmUKyxckQHhBB5zTTQGdVVp+EMxa/5wO6t
	 jrv+qW/vKLMysfsNAteHFhOBDeMpHR5KYKQnOX5+qPbqZxbox31XIJt4y8Ws65y+dF
	 qbqNZkeBg1EpvkXZl/wUgAYWDNcf/vaDjPKEB+q+WcP+HdkviCRPi8QP+r3evbFObO
	 0OwwPZW9Yk28w==
Message-ID: <sashiko-outbox-272667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] perf: Unmap rotated output files after build-ID
 scanning
Reply-To: sashiko-reviews@lists.linux.dev
To: dong.hd <sakamotopika@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216092527.2578238-1-sakamotopika@gmail.com>
References: <20261216092527.2578238-1-sakamotopika@gmail.com>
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
Date: Wed, 16 Dec 2026 09:48:26 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("perf session: Unmap remaining file mappings on reade..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216092527.2578=
238-1-sakamotopika@gmail.com
