Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628695;
	b=413qvHbLkqJhJvwmBF86HZ6imw3GXJ57l5g5ZSDVXMiSxbuaWVuuHeS4X16wAbW+24Zu
	 U79YP6rhsgdBTRNJ17BmcE2RuNgq4g7lt90TBgkwBxICdGcZRonQIEIkL6TiyvmTFrgj5
	 S2OZTlTqJITmvY6eKoKc4J8yfW0KEhuE2HBB7wvBBvlJrxVjUHXvwCyAvvU6Mntp3oMmQ
	 NIU+21vdn6l7QeUTN7G/jF/zB3QuLS8IODbaaW4L/zktvGG6/5MlkA/hPsCQPbbswfv1Z
	 b3UG2Y9IN4CheZgJjS6kDiRYsD8Gwd3u8iHpfEOkYjKPzT8wFSasRsGlJ7r82srGc3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628695;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=YHJ8PL9+P1ILRodecdFhRRkDkAlxrlSBc8QrtaiDZFE=;
	b=IGz+736fPpUsKx6BrcRsNuHCfefl5waUHs7q6gdJ/+YFpGDcqJjGJ1DsU5uyL8dmL8sw
	 PC6BEOlsLH/Oo4HoLt0Wq4mnWPDR4TtxEtHOSmdMamHGMIXMJxbAgSBghb5rzdT5Hyr9C
	 ntW+yfw8QB/40VkebXZz85f60eCcz3eJS4NlKfYoYwHC/0ZcUnKiMq/CR6Mg+53ZcA09a
	 tYyZffHQ1IS94rPI7GDHUvnZccv1YHSPm9Ks1iD6Fd7uHHH0Wr9vWFSDySfLGfxVqtMTc
	 tjo6Gr3+YLdN1/gbulpnfcqnngrdFABT46gaWNr1rFtVkm8h1fUqMY20YkcG5v7W28w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpDbRcsx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495E8606A31D;
	Mon,  7 Dec 2026 07:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpDbRcsx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B2CE1F00936;
	Mon,  7 Dec 2026 07:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628695;
	bh=YHJ8PL9+P1ILRodecdFhRRkDkAlxrlSBc8QrtaiDZFE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=mpDbRcsxs8xQReBLjJizjCxQo34GF7gYEnVgEApEwSyNj9SaYHAyvQ2q4w5mmmu7L
	 46994HiGFlqbO6M09a4jhLX/pnHxlLj98rB4aYc6hxyDj5ZaDTz3sslRN8fpic5T9C
	 7mI0cLWKE3GHEJ/ky3NdzB1wGH7EUdsVIPL3peBRmRA1We3xCBZf3Xz5TUE5NvdJU6
	 jgEW5vaLBEvkWorabdKYIbaPn1VUzPs0rI4tyWnx3V6uNmfVLHY+iF820Phh1HFDLA
	 2rJKpvXhexqfCuehyBh0xl70spoFqUlniwkw6BL3GeLnRyQ/7rB6TWM+2gVnAznMdi
	 Oh295crJuCt6Q==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 9/9] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Harry Bit <idleassetsd@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 soc@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204005905.29740-10-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <20261204005905.29740-10-idleassetsd@gmail.com>
Date: Mon, 07 Dec 2026 08:31:31 +0100
Message-Id: <179662869160.586375.1656668015380410424.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 08:59 +0800, Harry Bit wrote:
> Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
> Device Tree binding and Device Tree sources.
> 
> Signed-off-by: Harry Bit <idleassetsd@gmail.com>
> ---
>  MAINTAINERS | 8 ++++++++
>  1 file changed, 8 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
